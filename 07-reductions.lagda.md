# Reductions to finite theories

> Metalanguage remark. Role: defines reductions to finite theories and
> proves that every inconsistent theory has a conservative one (objective 4
> of the [README](README.md#objective)). System A7: logic and language,
> Agda 2.6.3 with `--safe`; theory, the module `07-reductions`, which
> imports [06](06-finite-first-order-logics.lagda.md). A heading
> `A7 ⊢ p: s` states that the term `p` proves `s` in A7.

## Definition: reductions to finite theories

A reduction `r` of a set `T` of sentences of a language `S` to a finite
theory consists of a finite logic `RL (R r)` on the language `Fin (n r)`, a
finite theory `F r` of it, and a map `ρ r` with `T φ ⇔ F r (ρ r φ)` for
every sentence `φ` of `S`.

```agda
{-# OPTIONS --safe #-}
module 07-reductions where
open import 06-finite-first-order-logics public
record FinRed {S : Set} (T : Pred S) : Set₁ where
  field
    n   : Nat
    R   : List (Rule (Fin n))
    F   : Pred (Fin n)
    thF : Theory (RL R) F
    fin : Listed F
    ρ   : S → Fin n
    red : ∀ φ → T φ ⇔ F (ρ φ)
open FinRed public
```

## Definition: conservative reductions, inessentially infinite sets

A reduction `r` of `T` is conservative for a logic `L` when, for every set
`X` of further hypotheses, a sentence follows from `T ∪ X` in `L` iff its
image follows from `F r` and the image of `X`. `T` is at most
inessentially infinite in `L` when it has a conservative reduction, and
inessentially infinite, `InessInf L T`, when moreover it is not finite.

```agda
_∪_ : {S : Set} → Pred S → Pred S → Pred S
(X ∪ Y) φ = X φ ⊎ Y φ
Im : {S S′ : Set} → (S → S′) → Pred S → Pred S′
Im g X ψ = Σ _ λ φ → X φ × (g φ ≡ ψ)
Conservative : {S : Set} (L : CS S) (T : Pred S) → FinRed T → Set₁
Conservative L T r = ∀ X φ →
  C L (T ∪ X) φ ⇔ Pf (R r) (F r ∪ Im (ρ r) X) (ρ r φ)
InessInf : {S : Set} → CS S → Pred S → Set₁
InessInf L T = Σ (Listed T → ⊥) λ _ → Σ (FinRed T) (Conservative L T)
```

## A7 ⊢ `conj`: inconsistent theories reduce conservatively to finite ones

For every logic `L` and theory `T` of `L`: the reduction `one T i`, to the
theory of the one sentence of the logic `RL []` on `Fin 1`, is
conservative.

```agda
one : {S : Set} (T : Pred S) → Inconsistent T → FinRed T
one T i = record
  { n   = 1
  ; R   = []
  ; F   = λ _ → ⊤
  ; thF = λ _ → tt
  ; fin = finFin 1
  ; ρ   = λ _ → zero
  ; red = λ φ → (λ _ → tt) , (λ _ → i φ) }
conj : {S : Set} (L : CS S) (T : Pred S) → Theory L T
     → (i : Inconsistent T) → Conservative L T (one T i)
conj L T th i X φ = (λ _ → hyp (inl tt)) , (λ _ → ext L (inl (i φ)))
```

## A7 ⊢ `inessFOL`: inconsistent theories of `FOL σ` are inessentially infinite

```agda
inessFOL : ∀ {σ} (T : Pred (Sent σ)) → Std T → Inconsistent T
         → InessInf (FOL σ) T
inessFOL {σ} T th i = noFinFOL T th , one T i , conj (FOL σ) T th i
```
