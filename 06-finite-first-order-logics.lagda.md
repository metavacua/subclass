# Finite first-order logics

> Metalanguage remark. Role: defines the finite first-order logics, and
> proves that their sentences form finite theories, that none has every
> classical theorem, that two with the same sentences can differ in their
> theorems, and that in them a contradictory theory need not be
> inconsistent (objectives 3 and 5 of the [README](README.md#objective)).
> System A6: logic and language, Agda 2.6.3 with `--safe`; theory, the
> module `06-finite-first-order-logics`, which imports
> [03](03-finite-logics.lagda.md) and
> [05](05-standard-formalization.lagda.md). A heading `A6 ⊢ p: s` states
> that the term `p` proves `s` in A6. A heading "Theorem `t` of `L`" states
> a theorem `t` of the object logic `L`.

## Definition: finite first-order logics

A finite first-order logic `F` over a signature `σ` has `size F` sentences
`sent F i` of `Sent σ` and a list `rules F` of rule instances over their
indices. The rule instances are arbitrary: no rule of `FOL σ` is assumed.
The language of `F` is `Fin (size F)`, and its consequence system is
`logic F`. `IsNegF F i j`: the sentence at `j` is the negation of the
sentence at `i`.

```agda
{-# OPTIONS --safe #-}
module 06-finite-first-order-logics where
open import 03-finite-logics public
open import 05-standard-formalization public
record FFOL (σ : Sig) : Set where
  field
    size  : Nat
    sent  : Fin size → Sent σ
    rules : List (Rule (Fin size))
open FFOL public
logic : ∀ {σ} (F : FFOL σ) → CS (Fin (size F))
logic F = RL (rules F)
IsNegF : ∀ {σ} (F : FFOL σ) → Fin (size F) → Fin (size F) → Set
IsNegF F i j = IsNeg (sent F i) (sent F j)
```

## A6 ⊢ `whole`: the set of all sentences of `F` is a finite theory

For every finite first-order logic `F`. Containing every sentence of `F`,
this theory is the inconsistent theory of `F`.

```agda
whole : ∀ {σ} (F : FFOL σ)
      → Theory (logic F) (λ _ → ⊤) × Finite (Fin (size F))
whole F = (λ _ → tt) , finFin (size F)
```

## A6 ⊢ `nonCl`: no finite first-order logic has every theorem of `FOL σ`

For every finite first-order logic `F`: not every theorem `kf n` of `FOL σ`
is a sentence of `F`. In this sense `F` is not classical.

```agda
nonCl : ∀ {σ} (F : FFOL σ) → (∀ n → Σ _ λ i → sent F i ≡ kf n) → ⊥
nonCl {σ} F h =
  unlisted μ kf (μkf σ) (λ φ → Σ _ λ i → sent F i ≡ φ) h
    (mapL (sent F) (allFin (size F)))
    (λ { (i , refl) → ∈map (sent F) (inAll i) })
```

## Definition: the logic `idL l` without rule instances

Its sentences are the members of the list `l`, indexed by `look l`.

```agda
len : {A : Set} → List A → Nat
len [] = zero
len (_ ∷ l) = suc (len l)
look : {A : Set} (l : List A) → Fin (len l) → A
look (x ∷ l) zero = x
look (x ∷ l) (suc i) = look l i
idL : ∀ {σ} → List (Sent σ) → FFOL σ
idL l = record { size = len l ; sent = look l ; rules = [] }
```

## A6 ⊢ `finSet`: a set listed by `l` is the set of sentences of `idL l`

```agda
inL : {A : Set} (l : List A) {x : A} → x ∈ l → Σ _ λ i → look l i ≡ x
inL (_ ∷ l) here = zero , refl
inL (_ ∷ l) (there j) = let (i , e) = inL l j in suc i , e
outL : {A : Set} (l : List A) → ∀ i → look l i ∈ l
outL (_ ∷ l) zero = here
outL (_ ∷ l) (suc i) = there (outL l i)
finSet : ∀ {σ} (X : Pred (Sent σ)) (k : Listed X) φ
       → X φ ⇔ (Σ _ λ i → sent (idL (fst k)) i ≡ φ)
finSet X (l , i , o) φ =
  (λ x → inL l (i x)) , λ { (j , refl) → o (outL l j) }
```

## Definition: the logic `ax0 φ l` with one axiom

Its sentences are `φ ∷ l`, as in `idL (φ ∷ l)`. Its one rule instance
concludes the sentence at `zero`, which is `φ`, from no premises.

```agda
ax0 : ∀ {σ} → Sent σ → List (Sent σ) → FFOL σ
ax0 φ l = record
  { size  = suc (len l)
  ; sent  = look (φ ∷ l)
  ; rules = ([] , zero) ∷ [] }
```

## Theorem `thm0 φ l` of `logic (ax0 φ l)`

For every signature `σ`, sentence `φ` and list `l` of sentences of `Sent σ`:

- Logic: `logic (ax0 φ l)`.
- Language: `Fin (suc (len l))`.
- Theory: `C (logic (ax0 φ l)) ∅`.
- Sentence: `zero`, the index of `φ`.
- Proof: `app here []`.

```agda
thm0 : ∀ {σ} (φ : Sent σ) l → Thm (logic (ax0 φ l)) ∅
thm0 φ l = zero by app here []
```

## A6 ⊢ `plural`: `idL (φ ∷ l)` and `ax0 φ l` differ in their theorems

The two logics have the same sentences. The sentence at `zero` has the
proof of `thm0` in `ax0 φ l`, and no proof from `∅` in `idL (φ ∷ l)`.

```agda
unprov : ∀ {σ} (φ : Sent σ) l → Pf (rules (idL (φ ∷ l))) ∅ zero → ⊥
unprov φ l (hyp ())
plural : ∀ {σ} (φ : Sent σ) l
       → (∀ i → sent (idL (φ ∷ l)) i ≡ sent (ax0 φ l) i)
       × Pf (rules (ax0 φ l)) ∅ zero
       × (Pf (rules (idL (φ ∷ l))) ∅ zero → ⊥)
plural φ l = (λ i → refl) , Thm.proof (thm0 φ l) , unprov φ l
```

## A6 ⊢ `sepW`: a contradictory theory that is not inconsistent

For every sentence `θ`, `W θ` is the logic `idL` of `θ`, `¬′ θ` and `⊥′`,
and `TW` is its theory of the two sentences `θ` and `¬′ θ`.

```agda
W : ∀ {σ} → Sent σ → FFOL σ
W θ = idL (θ ∷ ¬′ θ ∷ ⊥′ ∷ [])
TW : Pred (Fin 3)
TW i = (i ≡ zero) ⊎ (i ≡ suc zero)
sepW : ∀ {σ} (θ : Sent σ) → Theory (logic (W θ)) TW
     × Contradictory (IsNegF (W θ)) TW × (Inconsistent TW → ⊥)
sepW θ = idTh TW
       , (zero , suc zero , refl , inl refl , inr refl)
       , λ i → either (λ ()) (λ ()) (i (suc (suc zero)))
```
