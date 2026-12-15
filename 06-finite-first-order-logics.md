# Finite first-order logics

> Metalanguage remark. Each `theorem t : A := p` below is a theorem of
> Lean 4.37.0-rc2 (logic and language) in the theory of Mathlib at
> commit `d13cbaa0e93b` with the imports below; its proof is the term `p`.
> Imported from `05-standard-formalization`: `L.Cn`, classical
> consequence on the sentences of the signature `L`; from
> `04-sequents`: `Rule`, `Pf`, `ruleLogic`. Two kinds of finite
> first-order logic occur: a logic on finitely many sentences of `L`
> (`FinFOL`), and a logic on all sentences of `L` with finitely many
> rule instances (`ruleLogic R`). Each is non-classical: the first
> lacks a classical theorem among its sentences, the second differs
> from `L.Cn`.

## Definition and two families

```lean
import «04-sequents»
import «05-standard-formalization»

open Set FirstOrder

namespace FirstOrder.Language
variable {L : FirstOrder.Language}

/-- A finite first-order logic over `L`: finitely many `L`-sentences
with a consequence operator on them. -/
structure FinFOL (L : FirstOrder.Language) where
  sent : Set L.Sentence
  finite : sent.Finite
  C : ClosureOperator (Set sent)

namespace FinFOL

/-- Classical consequence restricted to the sentences in `F`. -/
def fragment (F : Set L.Sentence) (hF : F.Finite) : FinFOL L :=
  ⟨F, hF, L.Cn.restrict F⟩

/-- The logic on `F` in which every set of sentences is a theory. -/
def discrete (F : Set L.Sentence) (hF : F.Finite) : FinFOL L :=
  ⟨F, hF, .id _⟩
```

## Finite first-order logics are non-classical and several

```lean
/-- No finite first-order logic has every classical theorem. -/
theorem exists_valid_notMem (K : FinFOL L) : ∃ φ ∈ L.Cn ∅, φ ∉ K.sent := by
  by_contra h
  push Not at h
  exact L.infinite_Cn ∅ (K.finite.subset h)

/-- If `F` contains a classical theorem, the discrete logic and the
fragment logic on `F` have different theorems. -/
theorem exists_theorems_ne (F : Set L.Sentence) (hF : F.Finite)
    (h : ∃ φ ∈ L.Cn ∅, φ ∈ F) :
    (discrete F hF).C ∅ ≠ (fragment F hF).C ∅ := by
  obtain ⟨φ, hφ, hF'⟩ := h
  intro e
  have : (⟨φ, hF'⟩ : F) ∈ (fragment F hF).C ∅ :=
    L.Cn.monotone (empty_subset _) hφ
  rw [← e] at this
  exact this
```

## Finite theories

```lean
/-- Every finite set of sentences is a theory, not inconsistent, of a
finite first-order logic. -/
theorem exists_theory (U : Set L.Sentence) (hU : U.Finite) :
    ∃ (K : FinFOL L) (T : Set K.sent), K.C.IsClosed T ∧
      ¬ Inconsistent T ∧ Subtype.val '' T = U := by
  obtain ⟨χ, -, hχ⟩ := (discrete U hU).exists_valid_notMem
  refine ⟨discrete (insert χ U) (hU.insert χ), {x | x.1 ∈ U},
    (ClosureOperator.id _).isClosed_iff.2 rfl, fun h => ?_, ?_⟩
  · exact hχ (eq_univ_iff_forall.1 h ⟨χ, mem_insert χ U⟩)
  · ext φ
    exact ⟨fun ⟨x, hx, e⟩ => e ▸ hx,
      fun h => ⟨⟨φ, mem_insert_of_mem χ h⟩, h, rfl⟩⟩

end FinFOL
```

## Finite first-order logics by rules

```lean
/-- Finite Curry–Howard correspondence: every finite first-order logic
has a finite list of rule instances on its sentences whose types of
proofs are inhabited exactly at its derivable sequents. -/
theorem FinFOL.exists_pf_iff (K : FinFOL L) :
    ∃ R : List (Rule K.sent), ∀ Γ φ,
      Nonempty (Pf R Γ φ) ↔ Γ ∈ K.C.sequents φ :=
  have := K.finite.to_subtype
  _root_.exists_pf_iff K.C

/-- No finite list of rule instances presents classical consequence. -/
theorem ruleLogic_ne_Cn (R : List (Rule L.Sentence)) : ruleLogic R ≠ L.Cn :=
  ne_Cn_of_finite ((ruleLogic R).isClosed_closure ∅)
    (finite_ruleLogic R finite_empty)

/-- In a logic with finitely many rule instances on the sentences of
`L`, a sentence and its negation generate a theory that is
contradictory and not inconsistent. -/
theorem contradictory_not_inconsistent (R : List (Rule L.Sentence))
    (θ : L.Sentence) :
    Contradictory (fun φ ψ => ψ = φ.not) (ruleLogic R {θ, θ.not}) ∧
      ¬ Inconsistent (ruleLogic R {θ, θ.not}) :=
  ⟨⟨θ, θ.not, rfl, (ruleLogic R).le_closure _ (mem_insert _ _),
      (ruleLogic R).le_closure _ (mem_insert_of_mem _ rfl)⟩,
    not_inconsistent_of_finAx R ⟨_, toFinite _, rfl⟩⟩

end FirstOrder.Language
```
