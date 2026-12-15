# Finite first-order logics

> Metalanguage remark. Each `theorem t : A := p` below is a theorem of
> Lean 4.37.0-rc2 (logic and language) in the theory of Mathlib at
> commit `d13cbaa` with the imports below; its proof is the term `p`.
> Imported from `04-standard-formalization`: `L.Cn`, classical
> consequence on the sentences of the signature `L`. A finite
> first-order logic is non-classical in this sense: some classical
> theorem is not among its sentences.

## Definition and two families

```lean
import «04-standard-formalization»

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

/-- Some finite first-order logic has a contradictory theory that is
not inconsistent. -/
theorem exists_contradictory_not_inconsistent (θ : L.Sentence) :
    ∃ (K : FinFOL L) (T : Set K.sent), K.C.IsClosed T ∧
      Contradictory (fun φ ψ => ψ.1 = φ.1.not) T ∧ ¬ Inconsistent T := by
  obtain ⟨K, T, hT, hn, e⟩ := exists_theory {θ, θ.not} (toFinite _)
  have h : ∀ φ ∈ ({θ, θ.not} : Set L.Sentence), ∃ x ∈ T, x.1 = φ :=
    fun φ hφ => (e ▸ hφ : φ ∈ Subtype.val '' T)
  obtain ⟨x, hx, ex⟩ := h θ (by simp)
  obtain ⟨y, hy, ey⟩ := h θ.not (by simp)
  exact ⟨K, T, hT, ⟨x, y, by simp [ex, ey], hx, hy⟩, hn⟩

end FinFOL
end FirstOrder.Language
```
