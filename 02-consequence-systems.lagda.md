# Consequence systems

> Metalanguage remark. Role: defines logics, theories, theorems, and
> inconsistent and contradictory sets, and proves that inconsistent
> theories are decidable, that explosion makes contradictory theories
> inconsistent, and that finite theories are finitely axiomatizable
> (objectives 2, 5 and 6 of the [README](README.md#objective)). System A2:
> logic and language, Agda 2.6.3 with `--safe`; theory, the module
> `02-consequence-systems`, which imports [01](01-languages.lagda.md). A
> heading `A2 ⊢ p: s` states that the term `p` proves `s` in A2.

## Definition: consequence systems and theories

A logic `L` on a type `S` of sentences, the language of `L`, is a
consequence system: an extensive, monotone, idempotent operator `C L` on
sets of sentences. The elements of `C L X φ` are the proofs of `φ` from
`X`. A theory of `L` is a set closed under `C L`. `∅` is the empty set.

```agda
{-# OPTIONS --safe #-}
module 02-consequence-systems where
open import 01-languages public
record CS (S : Set) : Set₁ where
  field
    C    : Pred S → Pred S
    ext  : ∀ {X} → X ⊆ C X
    mono : ∀ {X Y} → X ⊆ Y → C X ⊆ C Y
    idem : ∀ {X} → C (C X) ⊆ C X
open CS public
∅ : {S : Set} → Pred S
∅ _ = ⊥
Theory : {S : Set} → CS S → Pred S → Set
Theory L T = C L T ⊆ T
```

## Definition: theorems

`Thm L X`: a theorem of the theory `C L X` of the logic `L` on the language
`S` is a sentence of `S` with a proof from the axioms `X` in `L`.

```agda
record Thm {S : Set} (L : CS S) (X : Pred S) : Set where
  constructor _by_
  field
    sentence : S
    proof    : C L X sentence
```

## Definition: inconsistent, contradictory, explosive

`N φ ψ` reads: `ψ` is a negation of `φ`. A set is inconsistent when it
contains every sentence, and contradictory when it contains a sentence and
a negation of it. A logic is explosive when every sentence follows from
each such pair.

```agda
Inconsistent : {S : Set} → Pred S → Set
Inconsistent T = ∀ φ → T φ
Contradictory : {S : Set} → (S → S → Set) → Pred S → Set
Contradictory N T = Σ _ λ φ → Σ _ λ ψ → N φ ψ × T φ × T ψ
Pair : {S : Set} → S → S → Pred S
Pair φ ψ χ = (χ ≡ φ) ⊎ (χ ≡ ψ)
Explosive : {S : Set} → CS S → (S → S → Set) → Set
Explosive L N = ∀ {φ ψ} → N φ ψ → ∀ χ → C L (Pair φ ψ) χ
```

## A2 ⊢ `decInc`: inconsistent theories are decidable

```agda
decInc : {S : Set} (L : CS S) (T : Pred S) → Theory L T
       → Inconsistent T → Decidable T
decInc L T th i φ = yes (i φ)
```

## A2 ⊢ `incContra`: given one negation, inconsistent sets are contradictory

```agda
incContra : {S : Set} (N : S → S → Set) (T : Pred S) {φ ψ : S}
          → N φ ψ → Inconsistent T → Contradictory N T
incContra N T {φ} {ψ} n i = φ , ψ , n , i φ , i ψ
```

## A2 ⊢ `explode`: explosion makes contradictory theories inconsistent

```agda
explode : {S : Set} (L : CS S) (N : S → S → Set) → Explosive L N
        → ∀ T → Theory L T → Contradictory N T → Inconsistent T
explode L N e T th (φ , ψ , n , x , y) χ =
  th (mono L (λ { (inl refl) → x ; (inr refl) → y }) (e n χ))
```

## A2 ⊢ `finAx`: finite theories are finitely axiomatizable

`FinAx L T`: `T` is the closure in `L` of the set of members of a list.

```agda
FinAx : {S : Set} → CS S → Pred S → Set
FinAx L T = Σ (List _) λ l → (T ⊆ C L (_∈ l)) × (C L (_∈ l) ⊆ T)
finAx : {S : Set} (L : CS S) (T : Pred S) → Theory L T → Listed T
      → FinAx L T
finAx L T th (l , i , o) =
  l , (λ x → ext L (i x)) , (λ c → th (mono L o c))
```
