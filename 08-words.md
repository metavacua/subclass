# Words as models of finite theories

> Metalanguage remark. Each `theorem t : A := p` below is a theorem of
> Lean 4.37.0-rc2 (logic and language) in the theory of Mathlib at
> commit `d13cbaa0e93b` with the imports below; its proof is the term `p`.
> Imported: `Sentence.Realize`, truth of a sentence in a structure; from
> `01-languages`, `Language.IsStarFree`. `StarFreeCorrespondence α`
> below is a definition of type `Prop`, not a theorem: these notes do
> not prove it.

## Words as structures

```lean
import «01-languages»
import Mathlib.ModelTheory.Semantics

open Set FirstOrder FirstOrder.Language

/-- The relation symbols of words over `α`: one unary relation for each
letter, and the order of positions. -/
inductive WordRel (α : Type) : ℕ → Type
  | letter : α → WordRel α 1
  | lt : WordRel α 2

/-- The signature of words over `α`. -/
def wordSig (α : Type) : FirstOrder.Language := ⟨fun _ => Empty, WordRel α⟩

variable {α : Type}

/-- The word `w` as a structure on its positions. -/
@[instance_reducible]
def wordStr (w : List α) : (wordSig α).Structure (Fin w.length) where
  funMap := fun f => f.elim
  RelMap := fun r x => match r, x with
    | .letter a, x => w.get (x 0) = a
    | .lt, x => x 0 < x 1

/-- The words that satisfy the sentence `φ`. -/
def wordModels (φ : (wordSig α).Sentence) : _root_.Language α :=
  {w | @Sentence.Realize _ (Fin w.length) (wordStr w) φ}

/-- The words that satisfy every sentence of `T`. -/
def wordModelsOf (T : (wordSig α).Theory) : _root_.Language α :=
  {w | ∀ φ ∈ T, w ∈ wordModels φ}
```

## Finite theories and single sentences

```lean
theorem wordModels_not (φ : (wordSig α).Sentence) :
    wordModels φ.not = (wordModels φ)ᶜ := by
  ext w
  exact @Sentence.realize_not _ (Fin w.length) (wordStr w) φ

theorem wordModels_inf (φ ψ : (wordSig α).Sentence) :
    wordModels (φ ⊓ ψ) = wordModels φ ⊓ wordModels ψ := by
  ext w
  exact @Sentence.realize_inf _ (Fin w.length) (wordStr w) φ ψ

/-- A finite theory has the word models of a single sentence. -/
theorem exists_wordModels_eq {T : (wordSig α).Theory} (h : T.Finite) :
    ∃ φ, wordModels φ = wordModelsOf T := by
  induction T, h using Set.Finite.induction_on with
  | empty =>
    exact ⟨⊤, _root_.Language.ext fun w => ⟨fun _ _ h => h.elim,
      fun _ => @Sentence.realize_top _ (Fin w.length) (wordStr w)⟩⟩
  | @insert ψ T _ _ ih =>
    obtain ⟨φ, hφ⟩ := ih
    refine ⟨ψ ⊓ φ, _root_.Language.ext fun w => ?_⟩
    rw [wordModels_inf, hφ, _root_.Language.mem_inf]
    exact ⟨fun h χ hχ => hχ.elim (fun e => e ▸ h.1) (h.2 χ),
      fun h => ⟨h ψ (mem_insert _ _),
        fun χ hχ => h χ (mem_insert_of_mem _ hχ)⟩⟩
```

## The correspondence with star-free languages

```lean
/-- A language is first-order definable when it is the set of word
models of a finite theory. -/
def FODefinable (L : _root_.Language α) : Prop :=
  ∃ T : (wordSig α).Theory, T.Finite ∧ wordModelsOf T = L

/-- The proposition: star-free is the same as first-order definable. -/
def StarFreeCorrespondence (α : Type) : Prop :=
  ∀ L : _root_.Language α, L.IsStarFree ↔ FODefinable L
```
