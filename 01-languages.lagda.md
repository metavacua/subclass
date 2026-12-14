# 01 Languages

**System A1.** Logic and language: Agda 2.6.3, `--safe`. Theory: module
`01-languages` (imports `Agda.Builtin` only). **D**: definition. **M**:
theorem of A1, with its proof term.

**D1.1.** Vocabulary of A1: the builtin `≡`, `List`, `Nat`, `Σ`, `⊤`, and `⊥`,
`⊎`, `×`, `⇔`, `Dec`, `Fin`, list membership `∈`, predicates `Pred`, inclusion
`⊆`.

**D1.2.** `DecEq A`: equality on `A` is decidable. `Decidable X`: the
predicate `X` is decidable. `Listed X`: `X` is the set of members of a list,
that is, `X` is finite. `Finite S`: one list contains every element of `S`. A
language over an alphabet `A` is a predicate on the words over `A`: `Lang A`.

```agda
{-# OPTIONS --safe #-}
module 01-languages where
open import Agda.Builtin.Equality public
open import Agda.Builtin.List public
open import Agda.Builtin.Nat public using (Nat; zero; suc; _+_)
open import Agda.Builtin.Sigma public
open import Agda.Builtin.Unit public
infix 4 _∈_ _≤_ ; infixr 3 _×_ ; infixr 2 _⊎_ ; infix 1 _⇔_
data ⊥ : Set where
absurd : {A : Set} → ⊥ → A
absurd ()
data _⊎_ (A B : Set) : Set where inl : A → A ⊎ B ; inr : B → A ⊎ B
either : {A B C : Set} → (A → C) → (B → C) → A ⊎ B → C
either g h (inl x) = g x ; either g h (inr y) = h y
data Dec (A : Set) : Set where yes : A → Dec A ; no : (A → ⊥) → Dec A
_×_ _⇔_ : Set → Set → Set
A × B = Σ A (λ _ → B)
A ⇔ B = (A → B) × (B → A)
dm : {A B : Set} → A ⇔ B → Dec B → Dec A
dm (g , h) (yes y) = yes (h y)
dm (g , h) (no n) = no λ x → n (g x)
data Fin : Nat → Set where
  zero : ∀ {n} → Fin (suc n)
  suc  : ∀ {n} → Fin n → Fin (suc n)
_▸_ : {A : Set} {n : Nat} → A → (Fin n → A) → Fin (suc n) → A
(a ▸ e) zero = a ; (a ▸ e) (suc i) = e i
data _∈_ {A : Set} (x : A) : List A → Set where
  here  : ∀ {xs} → x ∈ (x ∷ xs)
  there : ∀ {y xs} → x ∈ xs → x ∈ (y ∷ xs)
Pred Lang : Set → Set₁
Pred S = S → Set
Lang A = Pred (List A)
_⊆_ : {S : Set} → Pred S → Pred S → Set
X ⊆ Y = ∀ {φ} → X φ → Y φ
DecEq Finite : Set → Set
DecEq A = (x y : A) → Dec (x ≡ y)
Finite S = Σ (List S) λ l → ∀ x → x ∈ l
Decidable Listed : {S : Set} → Pred S → Set
Decidable X = ∀ φ → Dec (X φ)
Listed X = Σ (List _) λ l → (X ⊆ (_∈ l)) × ((_∈ l) ⊆ X)
```

**M1.3** (proofs `decListed`, `decLang`, `decLangFin`). Every finite set over
a type with decidable equality is decidable. Hence every finite language over
an alphabet with decidable equality is decidable, and so is every finite
language over an alphabet `Fin n`.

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
decFin : {A : Set} → DecEq A → (l : List A) → Decidable (_∈ l)
decFin eq [] w = no λ ()
decFin eq (x ∷ l) w with eq w x | decFin eq l w
... | yes refl | _ = yes here
... | no _ | yes p = yes (there p)
... | no n | no k = no λ { here → n refl ; (there p) → k p }
decListed : {S : Set} → DecEq S → (X : Pred S) → Listed X → Decidable X
decListed eq X (l , i , o) φ = dm (i , o) (decFin eq l φ)
decLang : {A : Set} → DecEq A → (X : Lang A) → Listed X → Decidable X
decLang eq = decListed (eqList eq)
decLangFin : ∀ {n} (X : Lang (Fin n)) → Listed X → Decidable X
decLangFin = decLang eqFin
```

**M1.4** (proof `finFin`). Every type `Fin n` is finite.

**M1.5** (proof `unlisted`). Let `μ : S → Nat` and `g : Nat → S` satisfy
`μ (g n) ≡ suc n` for every `n`. Then no set that contains every `g n` is
finite.

```agda
mapL : {A B : Set} → (A → B) → List A → List B
mapL g [] = [] ; mapL g (x ∷ l) = g x ∷ mapL g l
∈map : ∀ {A B : Set} (g : A → B) {x l} → x ∈ l → g x ∈ mapL g l
∈map g here = here ; ∈map g (there i) = there (∈map g i)
allFin : ∀ n → List (Fin n)
allFin zero = [] ; allFin (suc n) = zero ∷ mapL suc (allFin n)
inAll : ∀ {n} (i : Fin n) → i ∈ allFin n
inAll zero = here ; inAll (suc i) = there (∈map suc (inAll i))
finFin : ∀ n → Finite (Fin n)
finFin n = allFin n , inAll
data _≤_ : Nat → Nat → Set where
  z≤ : ∀ {n} → zero ≤ n
  s≤ : ∀ {m n} → m ≤ n → suc m ≤ suc n
≤+ : ∀ m {k} → m ≤ (m + k)
≤+ zero = z≤ ; ≤+ (suc m) = s≤ (≤+ m)
≤s : ∀ {m k} → m ≤ k → m ≤ suc k
≤s z≤ = z≤ ; ≤s (s≤ h) = s≤ (≤s h)
+≤ : ∀ j {m k} → m ≤ k → m ≤ (j + k)
+≤ zero h = h ; +≤ (suc j) h = ≤s (+≤ j h)
s≰ : ∀ {n} → suc n ≤ n → ⊥
s≰ (s≤ h) = s≰ h
≤≡ : ∀ {a c k} → a ≡ c → a ≤ k → c ≤ k
≤≡ refl h = h
module _ {S : Set} (μ : S → Nat) where
  bd : List S → Nat
  bd [] = zero ; bd (x ∷ l) = μ x + bd l
  ≤bd : ∀ {x} l → x ∈ l → μ x ≤ bd l
  ≤bd (_ ∷ l) here = ≤+ _
  ≤bd (y ∷ l) (there i) = +≤ (μ y) (≤bd l i)
  unlisted : (g : Nat → S) → (∀ n → μ (g n) ≡ suc n) → (X : Pred S)
           → (∀ n → X (g n)) → Listed X → ⊥
  unlisted g e X h (l , i , _) =
    s≰ (≤≡ (e (bd l)) (≤bd l (i (h (bd l)))))
```
