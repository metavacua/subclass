# First-order languages

> Metalanguage remark. Role: defines the first-order languages `Sent σ` and
> proves that none is finite (objective 3 of the
> [README](README.md#objective)). System A4: logic and language, Agda 2.6.3
> with `--safe`; theory, the module `04-first-order-languages`, which
> imports [01](01-languages.lagda.md). A heading `A4 ⊢ p: s` states that
> the term `p` proves `s` in A4.

## Definition: signatures, terms, formulas, sentences

A signature `σ` has a type `Fn σ` of function symbols and a type `Pr σ` of
predicate symbols, each symbol with an arity. Terms `Tm σ n` and formulas
`Fm σ n` have their free variables among `n` variables. The language of `σ`
is `Sent σ`, the formulas without free variables. `IsNeg φ ψ`: the sentence
`ψ` is the negation `¬′ φ` of `φ`.

> Metalanguage remark. The symbols of `σ` are the non-logical constants.
> Tarski, Mostowski and Robinson, *Undecidable Theories*: "the set of
> constants is either finite or denumerable. The constants are divided into
> logical and non-logical ones." This file puts no condition on `Fn σ`
> and `Pr σ`.

```agda
{-# OPTIONS --safe #-}
module 04-first-order-languages where
open import 01-languages public
infixr 5 _∷_
infixr 6 _⇒_
infix 7 _≐_
record Sig : Set₁ where
  field
    Fn  : Set
    Pr  : Set
    arF : Fn → Nat
    arP : Pr → Nat
open Sig public
data Vec (A : Set) : Nat → Set where
  []  : Vec A zero
  _∷_ : ∀ {n} → A → Vec A n → Vec A (suc n)
data Tm (σ : Sig) (n : Nat) : Set where
  var : Fin n → Tm σ n
  fn  : (g : Fn σ) → Vec (Tm σ n) (arF σ g) → Tm σ n
data Fm (σ : Sig) (n : Nat) : Set where
  _≐_ : Tm σ n → Tm σ n → Fm σ n
  rel : (r : Pr σ) → Vec (Tm σ n) (arP σ r) → Fm σ n
  ⊥′  : Fm σ n
  _⇒_ : Fm σ n → Fm σ n → Fm σ n
  all : Fm σ (suc n) → Fm σ n
Sent : Sig → Set
Sent σ = Fm σ zero
¬′ : ∀ {σ n} → Fm σ n → Fm σ n
¬′ φ = φ ⇒ ⊥′
IsNeg : ∀ {σ} → Sent σ → Sent σ → Set
IsNeg φ ψ = ψ ≡ ¬′ φ
```

## Definition: substitution

`subF s φ` substitutes the terms `s i` for the variables `i` of `φ`.
`φ [ u ]` substitutes `u` for the variable `zero` and lowers the other
variables by one, and `shift φ` raises every variable by one.

```agda
sub  : ∀ {σ n m} → (Fin n → Tm σ m) → Tm σ n → Tm σ m
subs : ∀ {σ n m j} → (Fin n → Tm σ m) → Vec (Tm σ n) j → Vec (Tm σ m) j
sub s (var i) = s i
sub s (fn g us) = fn g (subs s us)
subs s [] = []
subs s (u ∷ us) = sub s u ∷ subs s us
up : ∀ {σ n m} → (Fin n → Tm σ m) → Fin (suc n) → Tm σ (suc m)
up s zero = var zero
up s (suc i) = sub (λ j → var (suc j)) (s i)
subF : ∀ {σ n m} → (Fin n → Tm σ m) → Fm σ n → Fm σ m
subF s (u ≐ w) = sub s u ≐ sub s w
subF s (rel r us) = rel r (subs s us)
subF s ⊥′ = ⊥′
subF s (φ ⇒ ψ) = subF s φ ⇒ subF s ψ
subF s (all φ) = all (subF (up s) φ)
_[_] : ∀ {σ n} → Fm σ (suc n) → Tm σ n → Fm σ n
φ [ u ] = subF (λ { zero → u ; (suc i) → var i }) φ
shift : ∀ {σ n} → Fm σ n → Fm σ (suc n)
shift = subF (λ i → var (suc i))
```

## Definition: the sentences `kf n` and the measure `μ`

`kf zero` is `⊥′ ⇒ ⊥′ ⇒ ⊥′`, and `kf (suc n)` is `kf n ⇒ ⊥′ ⇒ kf n`. `μ φ`
counts the implications along the left spine of `φ`.

```agda
kf : ∀ {σ} → Nat → Sent σ
kf zero = ⊥′ ⇒ ⊥′ ⇒ ⊥′
kf (suc n) = kf n ⇒ ⊥′ ⇒ kf n
μ : ∀ {σ} → Sent σ → Nat
μ (φ ⇒ _) = suc (μ φ)
μ _ = zero
```

## A4 ⊢ `infLang`: no first-order language is finite

By `μkf`, the sentence `kf n` has the measure `suc n`.

```agda
μkf : ∀ σ n → μ (kf {σ} n) ≡ suc n
μkf σ zero = refl
μkf σ (suc n) rewrite μkf σ n = refl
infLang : ∀ σ → Finite (Sent σ) → ⊥
infLang σ (l , i , _) = unlisted μ kf (μkf σ) (λ _ → ⊤) (λ _ → tt) l i
```
