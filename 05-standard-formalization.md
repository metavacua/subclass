# Theories in standard formalization

> Metalanguage remark. Each `theorem t : A := p` below is a theorem of
> Lean 4.37.0-rc2 (logic and language) in the theory of Mathlib at
> commit `d13cbaa0e93b` with the imports below; its proof is the term `p`.
> "Theory in standard formalization" is the term of Tarski, Mostowski
> and Robinson, *Undecidable Theories*. It is taken here as a theory of
> classical first-order predicate logic with equality: a set `T` of
> sentences of a signature `L` with `L.Cn.IsClosed T`. Of the constants
> the monograph says: "the set of constants is either finite or
> denumerable. The constants are divided into logical and non-logical
> ones." Imported: `FirstOrder.Language`, the signatures, of any
> cardinality; `L.Sentence`; `L.Theory`, the sets of sentences;
> `T ⊨ᵇ φ`, truth of `φ` in every model of `T`.

## Classical consequence

```lean
import «02-logics»
import Mathlib.ModelTheory.Satisfiability

open Set FirstOrder

namespace FirstOrder.Language
variable (L : FirstOrder.Language)

/-- Classical consequence on the sentences of `L`. -/
def Cn : ClosureOperator (Set L.Sentence) :=
  .mk₂ (fun T => {φ | T ⊨ᵇ φ})
    (fun _ _ h => Theory.models_sentence_of_mem h)
    (fun _ _ h _ hφ => Theory.models_of_models_theory h hφ)

theorem imp_self_injective :
    Function.Injective fun φ : L.Sentence => φ.imp φ := by
  intro φ ψ h
  injection h

/-- The sentences of every signature are infinitely many. -/
instance : Infinite L.Sentence :=
  not_finite_iff_infinite.1 fun _ => by
    obtain ⟨φ, h⟩ :=
      (Finite.injective_iff_surjective.1 L.imp_self_injective) .falsum
    cases h

/-- Every set of classical consequences is infinite. -/
theorem infinite_Cn (T : L.Theory) : (L.Cn T).Infinite :=
  (infinite_range_of_injective L.imp_self_injective).mono <| by
    rintro _ ⟨φ, rfl⟩
    exact Theory.models_sentence_iff.2 fun _ => (Sentence.realize_imp _).2 id
```

## Theories in standard formalization are infinite

```lean
variable {L} {T : L.Theory}

/-- No theory in standard formalization is finite. -/
theorem infinite_of_isClosed (hT : L.Cn.IsClosed T) : T.Infinite :=
  hT.closure_eq ▸ L.infinite_Cn T

/-- A finitely axiomatizable theory in standard formalization is
infinite. -/
theorem infinite_of_finAx (hT : L.Cn.FinAx T) : T.Infinite := by
  obtain ⟨X, -, rfl⟩ := hT
  exact L.infinite_Cn X

/-- Under every coding of sentences as words, the language of a theory
in standard formalization is infinite. -/
theorem infinite_image_encode {Γ : Type*}
    (e : Computability.Encoding L.Sentence Γ) (hT : L.Cn.IsClosed T) :
    (e.encode '' T).Infinite :=
  fun h => infinite_of_isClosed hT ((finite_image_encode e).1 h)

/-- A logic on the sentences of `L` that has a finite theory is not
classical consequence. -/
theorem ne_Cn_of_finite {C : ClosureOperator (Set L.Sentence)}
    (hT : C.IsClosed T) (h : T.Finite) : C ≠ L.Cn :=
  fun e => infinite_of_isClosed (e ▸ hT) h
```

## Contradictory and inconsistent theories coincide

```lean
/-- Classical consequence is explosive. -/
theorem explosive_Cn : L.Cn.Explosive fun φ ψ => ψ = φ.not := by
  rintro X φ _ rfl hφ hψ
  refine eq_univ_of_forall fun χ => Theory.models_sentence_iff.2 fun M => ?_
  exact absurd (Theory.models_sentence_iff.1 hφ M)
    ((Sentence.realize_not _).1 (Theory.models_sentence_iff.1 hψ M))

theorem contradictory_iff_inconsistent (hT : L.Cn.IsClosed T) :
    Contradictory (fun φ ψ : L.Sentence => ψ = φ.not) T ↔ Inconsistent T :=
  ⟨L.Cn.inconsistent_of_contradictory explosive_Cn hT,
    fun h => contradictory_of_inconsistent h ⟨⊥, _, rfl⟩⟩

end FirstOrder.Language
```
