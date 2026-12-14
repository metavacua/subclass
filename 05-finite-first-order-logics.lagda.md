# 05 Finite first-order logics

**System A5.** Logic and language: Agda 2.6.3, `--safe`. Theory: module
`05-finite-first-order-logics` (imports `03-finite-logics`,
`04-standard-formalization`). **D**: definition. **M**: theorem of A5, with
its proof term. **T**: theorem of an object system (D2.2).

**D5.1.** A finite first-order logic `F : FFOL σ` over a signature `σ`
consists of a number `size F`, a family `sent F` of that many sentences of
`Sent σ`, and a list `rules F` of rule instances (D3.1) over the indices. Its
language is `Fin (size F)`, its consequence system is `logic F`, and its
proofs are the proof terms of D3.1.

**M5.2** (proofs `finLang`, `decFFOL`). For every signature `σ`, the language
of every finite first-order logic over `σ` is finite, and `Sent σ` is not. In
every finite first-order logic, provability from a list of hypotheses is
decidable by proof search (M3.5).

```agda
{-# OPTIONS --safe #-}
module 05-finite-first-order-logics where
open import 03-finite-logics public
open import 04-standard-formalization public
record FFOL (σ : Sig) : Set where
  field size  : Nat
        sent  : Fin size → Sent σ
        rules : List (Rule (Fin size))
open FFOL public
logic : ∀ {σ} (F : FFOL σ) → CS (Fin (size F))
logic F = RL (rules F)
finLang : ∀ {σ} (F : FFOL σ)
        → Finite (Fin (size F)) × (Finite (Sent σ) → ⊥)
finLang {σ} F = finFin (size F) , infLang σ
decFFOL : ∀ {σ} (F : FFOL σ) Γ i → Dec (Pf (rules F) (_∈ Γ) i)
decFFOL F = dec eqFin (rules F)
```

**D5.3.** For a list `l` of sentences, of length `len l`, `idL l` is the
finite first-order logic with the sentences of `l` and no rule instance. For a
sentence `φ` and a list `l`, `ax0 φ l` has the sentences `φ ∷ l` and one rule
instance: the sentence at index `zero`, without premises.

**T5.4** (logic `logic (ax0 φ l)`; language `Fin (suc (len l))`; theory `∅`;
proof `app here []`). For every sentence `φ` and list `l` of sentences of
`Sent σ`, the sentence at index `zero`, which stands for `φ`, is a theorem:
`thm0 φ l`.

**M5.5** (proof `plural`). For such `φ` and `l`, the sentence at index `zero`
has no proof from `∅` in `idL (φ ∷ l)`. Hence, with T5.4, `idL (φ ∷ l)` and
`ax0 φ l` are two finite first-order logics with the same sentences and
different theorems.

```agda
len : {A : Set} → List A → Nat
len [] = zero ; len (_ ∷ l) = suc (len l)
look : {A : Set} (l : List A) → Fin (len l) → A
look (x ∷ l) zero = x ; look (x ∷ l) (suc i) = look l i
idL : ∀ {σ} → List (Sent σ) → FFOL σ
idL l = record { size = len l ; sent = look l ; rules = [] }
ax0 : ∀ {σ} → Sent σ → List (Sent σ) → FFOL σ
ax0 φ l = record { size = suc (len l) ; sent = look (φ ∷ l)
                 ; rules = ([] , zero) ∷ [] }
thm0 : ∀ {σ} (φ : Sent σ) l → Thm (logic (ax0 φ l)) ∅
thm0 φ l = zero by app here []
plural : ∀ {σ} (φ : Sent σ) l → Pf (rules (idL (φ ∷ l))) ∅ zero → ⊥
plural φ l (hyp ())
```

**M5.6** (proofs `notStd`, `finSet`, `finTh`). Let `X` be a finite set of
sentences of `Sent σ`, listed by `l`. Then `X` is not a theory in standard
formalization over `σ`. `X` is the set of sentences of `idL l`, and every set
of sentences of `idL l` is a theory of `idL l`.

```agda
inL : {A : Set} (l : List A) {x : A} → x ∈ l → Σ _ λ i → look l i ≡ x
inL (_ ∷ l) here = zero , refl
inL (_ ∷ l) (there j) = let (i , e) = inL l j in suc i , e
outL : {A : Set} (l : List A) → ∀ i → look l i ∈ l
outL (_ ∷ l) zero = here ; outL (_ ∷ l) (suc i) = there (outL l i)
notStd : ∀ {σ} (X : Pred (Sent σ)) → Listed X → Std σ X → ⊥
notStd {σ} X fin th = noFinFOL σ X th fin
finSet : ∀ {σ} (X : Pred (Sent σ)) (k : Listed X) φ
       → X φ ⇔ (Σ _ λ i → sent (idL (fst k)) i ≡ φ)
finSet X (l , i , o) φ =
  (λ x → inL l (i x)) , λ { (j , refl) → o (outL l j) }
finTh : ∀ {σ} (l : List (Sent σ)) (X : Pred (Fin (len l)))
      → Theory (logic (idL l)) X
finTh l X = idTh X
```
