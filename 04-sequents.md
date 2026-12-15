# Sequents, proof terms and proof search

> Metalanguage remark. Each `theorem t : A := p` below is a theorem of
> Lean 4.37.0-rc2 (logic and language) in the theory of Mathlib at
> commit `d13cbaa0e93b` with the imports below; its proof is the term `p`.
> Imported from `02-logics`: `Inconsistent`, `C.FinAx`; from
> `03-automata`: `C.sequents φ`, the antecedents of the derivable
> sequents `Γ ⊢ φ` of a logic `C`. The correspondence: a sequent
> `Γ ⊢ φ` is the type `Pf R Γ φ`, a proof is a term of that type, the
> reflexive axiom is `hyp`, a rule is `app`, cut is `bind`. A finite
> sequent calculus is the case where `S` is its type of sequents and
> `R` lists its rule instances. A logic is finitely presented when it
> is `ruleLogic R`.

## Proof terms

```lean
import «03-automata»

open Set

/-- A rule instance: premises and conclusion. -/
structure Rule (S : Type*) where
  prem : List S
  concl : S
deriving DecidableEq

variable {S : Type*}

/-- The cut-free proofs of `Γ ⊢ φ` from the rules `R`. -/
inductive Pf (R : List (Rule S)) (Γ : List S) : S → Type _
  | hyp {φ : S} : φ ∈ Γ → Pf R Γ φ
  | app (r : Rule S) : r ∈ R → (∀ ψ, ψ ∈ r.prem → Pf R Γ ψ) →
      Pf R Γ r.concl

namespace Pf
variable {R R' : List (Rule S)} {Γ Δ : List S}

/-- Cut is admissible: proofs compose by substitution. -/
def bind (σ : ∀ ψ, ψ ∈ Γ → Pf R Δ ψ) : ∀ {φ}, Pf R Γ φ → Pf R Δ φ
  | _, hyp h => σ _ h
  | _, app r hr ps => app r hr fun ψ hψ => bind σ (ps ψ hψ)

/-- A proof stays a proof when rules are added. -/
def mono (h : ∀ r, r ∈ R → r ∈ R') : ∀ {φ}, Pf R Γ φ → Pf R' Γ φ
  | _, hyp hφ => hyp hφ
  | _, app r hr ps => app r (h r hr) fun ψ hψ => mono h (ps ψ hψ)

end Pf
```

## Propositions as types

```lean
/-- The logic of the rules `R`: its theories are the sets closed under
the rules. -/
def ruleLogic (R : List (Rule S)) : ClosureOperator (Set S) :=
  .ofCompletePred (fun T => ∀ r ∈ R, (∀ ψ ∈ r.prem, ψ ∈ T) → r.concl ∈ T)
    fun _ h r hr hp => mem_sInter.2 fun T hT =>
      h T hT r hr fun ψ hψ => mem_sInter.1 (hp ψ hψ) T hT

/-- A sequent is derivable exactly when its type of proofs is
inhabited. -/
theorem nonempty_pf_iff (R : List (Rule S)) (Γ : List S) (φ : S) :
    Nonempty (Pf R Γ φ) ↔ Γ ∈ (ruleLogic R).sequents φ := by
  constructor
  · rintro ⟨p⟩
    induction p with
    | hyp h => exact (ruleLogic R).le_closure _ h
    | app r hr _ ih => exact (ruleLogic R).isClosed_closure _ r hr ih
  · intro h
    exact (ruleLogic R).closure_min (y := {φ | Nonempty (Pf R Γ φ)})
      (fun ψ hψ => ⟨.hyp hψ⟩)
      (fun r hr hp => ⟨.app r hr fun ψ hψ => (hp ψ hψ).some⟩) h
```

## Proof search

```lean
/-- A proof either avoids the rule `r`, or contains proofs of all
premises of `r` that avoid `r`. -/
theorem Pf.split [DecidableEq S] {R : List (Rule S)} {Γ : List S}
    (r : Rule S) : ∀ {φ}, Pf R Γ φ → Nonempty (Pf (R.erase r) Γ φ) ∨
      ∀ ψ ∈ r.prem, Nonempty (Pf (R.erase r) Γ ψ)
  | _, .hyp h => .inl ⟨.hyp h⟩
  | _, .app r' hr' ps => by
    by_cases hall : ∀ ψ, ∀ hψ : ψ ∈ r'.prem,
        Nonempty (Pf (R.erase r) Γ ψ)
    · by_cases e : r' = r
      · exact .inr fun ψ hψ => hall ψ (e ▸ hψ)
      · exact .inl ⟨.app r' ((List.mem_erase_of_ne e).2 hr')
          fun ψ hψ => (hall ψ hψ).some⟩
    · push Not at hall
      obtain ⟨ψ, hψ, hn⟩ := hall
      exact .inr ((Pf.split r (ps ψ hψ)).resolve_left
        (not_nonempty_iff.2 hn))

/-- `φ` is a hypothesis, or some rule concludes `φ` and its premises
are found without that rule. -/
def search [DecidableEq S] (R : List (Rule S)) (Γ : List S) (φ : S) :
    Bool :=
  decide (φ ∈ Γ) || R.attach.any fun r =>
    decide (r.1.concl = φ) &&
      r.1.prem.all fun ψ => search (R.erase r.1) Γ ψ
termination_by R.length
decreasing_by
  rw [List.length_erase_of_mem r.2]
  exact Nat.pred_lt (List.length_pos_of_mem r.2).ne'

/-- Proof search decides derivability. -/
theorem search_iff [DecidableEq S] (R : List (Rule S)) (Γ : List S)
    (φ : S) : search R Γ φ = true ↔ Nonempty (Pf R Γ φ) := by
  fun_induction search R Γ φ with
  | case1 R φ ih =>
    simp only [Bool.or_eq_true, decide_eq_true_eq, List.any_eq_true,
      List.mem_attach, true_and, Bool.and_eq_true, List.all_eq_true,
      Subtype.exists]
    constructor
    · rintro (h | ⟨r, hr, rfl, hp⟩)
      · exact ⟨.hyp h⟩
      · exact ⟨.app r hr fun ψ hψ =>
          (((ih ⟨r, hr⟩ ψ).1 (hp ψ hψ)).some).mono
            fun _ => List.mem_of_mem_erase⟩
    · rintro ⟨p⟩
      cases p with
      | hyp h => exact .inl h
      | app r hr ps =>
        refine .inr ⟨r, hr, rfl, fun ψ hψ => (ih ⟨r, hr⟩ ψ).2 ?_⟩
        rcases Pf.split r (ps ψ hψ) with h | h
        · exact h
        · exact h ψ hψ

instance [DecidableEq S] (R : List (Rule S)) (Γ : List S) (φ : S) :
    Decidable (Nonempty (Pf R Γ φ)) :=
  decidable_of_iff _ (search_iff R Γ φ)
```

## Finitely presented logics

```lean
/-- A logic with finitely many rule instances generates a finite theory
from every finite set of sentences. -/
theorem finite_ruleLogic (R : List (Rule S)) {X : Set S} (hX : X.Finite) :
    (ruleLogic R X).Finite :=
  (hX.union (R.map Rule.concl).finite_toSet).subset <|
    (ruleLogic R).closure_min subset_union_left
      fun _ hr _ => Or.inr (List.mem_map_of_mem hr)

/-- In a logic with finitely many rule instances on infinitely many
sentences, no finitely axiomatizable theory is inconsistent. -/
theorem not_inconsistent_of_finAx [Infinite S] (R : List (Rule S))
    {T : Set S} (h : (ruleLogic R).FinAx T) : ¬ Inconsistent T := by
  obtain ⟨X, hX, rfl⟩ := h
  exact fun e => infinite_univ (e ▸ finite_ruleLogic R hX)

/-- Every finite logic is the logic of a finite list of rule
instances. -/
theorem exists_ruleLogic_eq [Finite S] (C : ClosureOperator (Set S)) :
    ∃ R : List (Rule S), ruleLogic R = C := by
  classical
  have := Fintype.ofFinite S
  refine ⟨(Finset.univ.filter fun p : Finset S × S =>
    p.2 ∈ C (p.1 : Set S)).toList.map fun p => ⟨p.1.toList, p.2⟩,
    ClosureOperator.ext _ _ fun X => subset_antisymm ?_ fun φ hφ => ?_⟩
  · refine (ruleLogic _).closure_min (C.le_closure X) fun r hr hp => ?_
    obtain ⟨⟨Y, φ⟩, hY, rfl⟩ := List.mem_map.1 hr
    exact C.closure_min (fun ψ hψ => hp ψ (Finset.mem_toList.2 hψ))
      (C.isClosed_closure X) (Finset.mem_filter.1 (Finset.mem_toList.1 hY)).2
  · refine (ruleLogic _).isClosed_closure X ⟨X.toFinset.toList, φ⟩
      (List.mem_map.2 ⟨(X.toFinset, φ), ?_, rfl⟩) fun ψ hψ => ?_
    · exact Finset.mem_toList.2 (Finset.mem_filter.2
        ⟨Finset.mem_univ _, by simpa using hφ⟩)
    · exact (ruleLogic _).le_closure X (by simpa using hψ)

/-- Finite Curry–Howard correspondence: every finite logic has a finite
list of rule instances whose types of proofs are inhabited exactly at
its derivable sequents. -/
theorem exists_pf_iff [Finite S] (C : ClosureOperator (Set S)) :
    ∃ R : List (Rule S), ∀ Γ φ, Nonempty (Pf R Γ φ) ↔ Γ ∈ C.sequents φ := by
  obtain ⟨R, rfl⟩ := exists_ruleLogic_eq C
  exact ⟨R, nonempty_pf_iff R⟩
```
