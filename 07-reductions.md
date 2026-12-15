# Reductions to finite theories

> Metalanguage remark. Each `theorem t : A := p` below is a theorem of
> Lean 4.37.0-rc2 (logic and language) in the theory of Mathlib at
> commit `d13cbaa0e93b` with the imports below; its proof is the term `p`.
> Imported: `p ≤₀ q`, many-one reducibility, a computable `f` with
> `p a ↔ q (f a)`; `Nat.Partrec.Code`, the programs, with `c.eval 0` the
> run of `c` on the input 0; `ComputablePred.halting_problem`, the
> undecidability of halting.

## The conjecture

```lean
import «02-logics»
import Mathlib.Computability.Reduce

open Set

section
variable {S : Type*} [Primcodable S] {T : Set S}

/-- `T` is inessentially infinite: it is many-one reducible to a theory
of a finite logic. -/
def InessInf (T : Set S) : Prop :=
  ∃ (n : ℕ) (D : ClosureOperator (Set (Fin n))) (F : Set (Fin n)),
    D.IsClosed F ∧ (· ∈ T) ≤₀ (· ∈ F)

/-- Every inconsistent set of sentences is inessentially infinite. -/
theorem inessInf_of_inconsistent (h : Inconsistent T) : InessInf T :=
  ⟨1, .id _, univ, (ClosureOperator.id _).isClosed_iff.2 rfl,
    fun _ => 0, Computable.const 0, fun a => by
      simp [show T = univ from h]⟩
```

## Inessentially infinite means decidable

```lean
theorem inessInf_iff : InessInf T ↔ ComputablePred (· ∈ T) := by
  constructor
  · rintro ⟨n, D, F, -, h⟩
    exact ComputablePred.computable_of_manyOneReducible h
      (toFinite F).primrecPred.computablePred
  · intro h
    classical
    refine ⟨2, .id _, {1}, (ClosureOperator.id _).isClosed_iff.2 rfl,
      fun a => if a ∈ T then 1 else 0, ?_, fun a => ?_⟩
    · exact (Computable.cond h.decide (Computable.const 1)
        (Computable.const 0)).of_eq fun a => by by_cases a ∈ T <;> simp [*]
    · by_cases a ∈ T <;> simp [*]

end
```

## A contradictory theory that is essentially infinite

```lean
open Nat.Partrec in
/-- A logic with negation `Sum.swap` has a contradictory theory that is
neither inconsistent nor inessentially infinite: `.inl c` reads "`c`
halts on 0", and the theory holds the true ones and all negations. -/
theorem exists_contradictory_not_inessInf :
    ∃ (C : ClosureOperator (Set (Code ⊕ Code))) (T : Set (Code ⊕ Code)),
      C.IsClosed T ∧ Contradictory (fun φ ψ => ψ = φ.swap) T ∧
        ¬ Inconsistent T ∧ ¬ InessInf T := by
  let T : Set (Code ⊕ Code) := {x | ∀ c, x = .inl c → (c.eval 0).Dom}
  have hT : ¬ InessInf T := fun h =>
    ComputablePred.halting_problem 0
      (ComputablePred.computable_of_manyOneReducible
        ⟨Sum.inl, Computable.sumInl, fun c => by simp [T]⟩
        (inessInf_iff.1 h))
  exact ⟨.id _, T, (ClosureOperator.id _).isClosed_iff.2 rfl,
    ⟨.inl .zero, _, rfl, by simp [T, Code.eval, pure, PFun.pure],
      by simp [T]⟩,
    fun h => hT (inessInf_of_inconsistent h), hT⟩
```
