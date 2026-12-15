# Languages

> Metalanguage remark. Role: defines finite sets, decidable sets and
> languages, and proves that finite languages are decidable (objective 1 of
> the [README](README.md#objective)). System A1: logic and language, Agda
> 2.6.3 with `--safe`; theory, the module `01-languages`, which imports
> `Agda.Builtin` only. A heading `A1 ⊢ p: s` states that the term `p`
> proves `s` in A1.

## Definition: logical vocabulary

Empty type `⊥`, sums `⊎`, products `×`, equivalences `⇔`, decisions `Dec`.

```agda
{-# OPTIONS --safe #-}
module 01-languages where
open import Agda.Builtin.Equality public
open import Agda.Builtin.List public
open import Agda.Builtin.Nat public using (Nat; zero; suc; _+_)
open import Agda.Builtin.Sigma public
open import Agda.Builtin.Unit public
infixr 3 _×_
infixr 2 _⊎_
infix 1 _⇔_
data ⊥ : Set where
data _⊎_ (A B : Set) : Set where
  inl : A → A ⊎ B
  inr : B → A ⊎ B
either : {A B C : Set} → (A → C) → (B → C) → A ⊎ B → C
either g h (inl x) = g x
either g h (inr y) = h y
_×_ : Set → Set → Set
A × B = Σ A (λ _ → B)
_⇔_ : Set → Set → Set
A ⇔ B = (A → B) × (B → A)
data Dec (A : Set) : Set where
  yes : A → Dec A
  no  : (A → ⊥) → Dec A
dm : {A B : Set} → A ⇔ B → Dec B → Dec A
dm (g , h) (yes y) = yes (h y)
dm (g , h) (no n) = no λ x → n (g x)
```

## Definition: sets, finite and decidable sets, languages

`Fin n` has `n` elements. `x ∈ l`: `x` is a member of the list `l`. A set
of elements of a type `S` is a predicate on `S`, and `⊆` is inclusion.
`Decidable X` decides membership in the set `X`, and `DecEq A` decides
equality on `A`. `Listed X`: the members of `X` are the members of a list,
so `X` is finite. `Finite S`: the set of all elements of `S` is finite. A
language over an alphabet `A` is a set of words.

```agda
infix 4 _∈_
data Fin : Nat → Set where
  zero : ∀ {n} → Fin (suc n)
  suc  : ∀ {n} → Fin n → Fin (suc n)
data _∈_ {A : Set} (x : A) : List A → Set where
  here  : ∀ {xs} → x ∈ (x ∷ xs)
  there : ∀ {y xs} → x ∈ xs → x ∈ (y ∷ xs)
Pred : Set → Set₁
Pred S = S → Set
_⊆_ : {S : Set} → Pred S → Pred S → Set
X ⊆ Y = ∀ {φ} → X φ → Y φ
DecEq : Set → Set
DecEq A = (x y : A) → Dec (x ≡ y)
Decidable : {S : Set} → Pred S → Set
Decidable X = ∀ φ → Dec (X φ)
Listed : {S : Set} → Pred S → Set
Listed X = Σ (List _) λ l → (X ⊆ (_∈ l)) × ((_∈ l) ⊆ X)
Finite : Set → Set
Finite S = Listed {S} (λ _ → ⊤)
Lang : Set → Set₁
Lang A = Pred (List A)
```

## A1 ⊢ `decListed`: with decidable equality, finite sets are decidable

```agda
decFin : {A : Set} → DecEq A → (l : List A) → Decidable (_∈ l)
decFin eq [] w = no λ ()
decFin eq (x ∷ l) w with eq w x | decFin eq l w
... | yes refl | _ = yes here
... | no _ | yes p = yes (there p)
... | no n | no k = no λ { here → n refl ; (there p) → k p }
decListed : {S : Set} → DecEq S → (X : Pred S) → Listed X → Decidable X
decListed eq X (l , i , o) φ = dm (i , o) (decFin eq l φ)
```

## A1 ⊢ `decLangFin`: finite languages over finite alphabets are decidable

The alphabets are the types `Fin n`.

```agda
eqList : {A : Set} → DecEq A → DecEq (List A)
eqList eq [] [] = yes refl
eqList eq [] (_ ∷ _) = no λ ()
eqList eq (_ ∷ _) [] = no λ ()
eqList eq (x ∷ u) (y ∷ w) with eq x y | eqList eq u w
... | yes refl | yes refl = yes refl
... | no n | _ = no λ { refl → n refl }
... | yes _ | no n = no λ { refl → n refl }
eqFin : ∀ {n} → DecEq (Fin n)
eqFin zero zero = yes refl
eqFin zero (suc _) = no λ ()
eqFin (suc _) zero = no λ ()
eqFin (suc i) (suc j) with eqFin i j
... | yes refl = yes refl
... | no n = no λ { refl → n refl }
decLangFin : ∀ {n} (X : Lang (Fin n)) → Listed X → Decidable X
decLangFin = decListed (eqList eqFin)
```

## A1 ⊢ `finFin`: every type `Fin n` is finite

```agda
mapL : {A B : Set} → (A → B) → List A → List B
mapL g [] = []
mapL g (x ∷ l) = g x ∷ mapL g l
∈map : ∀ {A B : Set} (g : A → B) {x l} → x ∈ l → g x ∈ mapL g l
∈map g here = here
∈map g (there i) = there (∈map g i)
allFin : ∀ n → List (Fin n)
allFin zero = []
allFin (suc n) = zero ∷ mapL suc (allFin n)
inAll : ∀ {n} (i : Fin n) → i ∈ allFin n
inAll zero = here
inAll (suc i) = there (∈map suc (inAll i))
finFin : ∀ n → Finite (Fin n)
finFin n = allFin n , (λ {i} _ → inAll i) , (λ _ → tt)
```

## A1 ⊢ `unlisted`: no list contains a set with members of unbounded measure

`μ` assigns a number, its measure, to each element of `S`. Let `X` contain
`g n` for every `n`, with `μ (g n) = suc n`. Then no list `l` contains
every member of `X`, so `X` is not finite. `bd l` bounds the measures of
the members of `l`.

```agda
infix 4 _≤_
data _≤_ : Nat → Nat → Set where
  z≤ : ∀ {n} → zero ≤ n
  s≤ : ∀ {m n} → m ≤ n → suc m ≤ suc n
≤+ : ∀ m {k} → m ≤ (m + k)
≤+ zero = z≤
≤+ (suc m) = s≤ (≤+ m)
≤s : ∀ {m k} → m ≤ k → m ≤ suc k
≤s z≤ = z≤
≤s (s≤ h) = s≤ (≤s h)
+≤ : ∀ j {m k} → m ≤ k → m ≤ (j + k)
+≤ zero h = h
+≤ (suc j) h = ≤s (+≤ j h)
s≰ : ∀ {n} → suc n ≤ n → ⊥
s≰ (s≤ h) = s≰ h
module _ {S : Set} (μ : S → Nat) where
  bd : List S → Nat
  bd [] = zero
  bd (x ∷ l) = μ x + bd l
  ≤bd : ∀ {x} l → x ∈ l → μ x ≤ bd l
  ≤bd (_ ∷ l) here = ≤+ _
  ≤bd (y ∷ l) (there i) = +≤ (μ y) (≤bd l i)
  unlisted : (g : Nat → S) → (∀ n → μ (g n) ≡ suc n) → (X : Pred S)
           → (∀ n → X (g n)) → (l : List S) → X ⊆ (_∈ l) → ⊥
  unlisted g e X h l i
    with μ (g (bd l)) | e (bd l) | ≤bd l (i (h (bd l)))
  ... | _ | refl | z = s≰ z
```
