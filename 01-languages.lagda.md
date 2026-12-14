# 01 Languages and computability

*Metalanguage remark on this file.* Scope: languages over arbitrary alphabets and computability on ℕ; no block refers to a logic or to a consequence operation.

## Computability

**D1.1 (Decidability on ℕ).** ℕ := {0, 1, 2, …}; card(X) is the cardinality and P(X) the power set of a set X. A ⊆ ℕ is decidable iff its characteristic function is computable. Wₑ is the domain of the e-th partial computable function in a fixed acceptable numbering; W(x) := Wₓ for compound expressions x; A ⊆ ℕ is recursively enumerable iff A = Wₑ for some e ∈ ℕ. Dᵤ := {x ∈ ℕ : ⌊u / 2ˣ⌋ is odd} is the finite set with canonical index u; D(x) := Dₓ for compound expressions x. K := {e : e ∈ Wₑ}.

**M1.2 (Recursion-theoretic facts).** (1) K is undecidable. (2) For every partial computable function ψ of two arguments there is a total computable h with W(h(e)) = {x : ψ(e, x) is defined} for all e ∈ ℕ. *Metalanguage remark on M1.2.* Source: [Rog67].

**D1.3 (Alphabets and languages).** An alphabet is a nonempty set Σ with card(Σ) ≤ ℵ₀ and a fixed injective coding of Σ into ℕ with decidable range. Σ∗ is the set of finite sequences (strings) of members of Σ, coded injectively into ℕ with decidable range such that the length lh(w), concatenation and the i-th letter of w are computable; ε is the string of length 0. A language over Σ is a set L ⊆ Σ∗; L is finite iff card(L) ∈ ℕ; L is decidable (recursively enumerable) iff the set of codes of its members is decidable (recursively enumerable). For languages A over Σ₁ and B over Σ₂, A ≤ₘ B iff there is a computable f : Σ₁∗ → Σ₂∗ with w ∈ A ⟺ f(w) ∈ B for all w ∈ Σ₁∗. For decidable S ⊆ Σ∗ and L ⊆ S, L is cofinite in S iff S ∖ L is finite.

## Finite languages

**M1.4 (Decidability of finite languages).** Every finite language over Σ is decidable; every finite subset of ℕ is decidable. *Proof.* Let L = {w₁, …, wₖ} with k ∈ ℕ. Then w ∈ L iff w = w₁ or … or w = wₖ, the empty disjunction (k = 0) being false; equality of codes is decidable; hence the characteristic function of L is computable. The same argument applies to finite subsets of ℕ. ∎ *Metalanguage remark on M1.4.* M1.4 formalizes source statement I (README.md): "All finite languages are decidable." Code: `decFin` proves it for a list L over a type with decidable equality, `decLang` for a list of strings; the lines before `eqList` are the prelude of all code in these notes.

```agda
{-# OPTIONS --safe #-}
module 01-languages where
open import Agda.Builtin.Equality public
open import Agda.Builtin.List public
open import Agda.Builtin.Nat public using (Nat; zero; suc)
open import Agda.Builtin.Sigma public
open import Agda.Builtin.Unit public
infix 4 _∈_ ; infixr 3 _×_ ; infixr 2 _⊎_ ; infix 1 _⇔_
data ⊥ : Set where
absurd : {A : Set} → ⊥ → A ; absurd ()
data _⊎_ (A B : Set) : Set where inl : A → A ⊎ B ; inr : B → A ⊎ B
data Dec (A : Set) : Set where yes : A → Dec A ; no : (A → ⊥) → Dec A
_×_ : Set → Set → Set ; A × B = Σ A (λ _ → B)
_⇔_ : Set → Set → Set ; A ⇔ B = (A → B) × (B → A)
data _∈_ {A : Set} (x : A) : List A → Set where
  here  : ∀ {xs} → x ∈ (x ∷ xs)
  there : ∀ {y xs} → x ∈ xs → x ∈ (y ∷ xs)
eqList  : {A : Set} → ((x y : A) → Dec (x ≡ y)) → (u w : List A) → Dec (u ≡ w)
eqList eq [] [] = yes refl ; eqList eq [] (_ ∷ _) = no λ () ; eqList eq (_ ∷ _) [] = no λ ()
eqList eq (x ∷ u) (y ∷ w) with eq x y | eqList eq u w
... | yes refl | yes refl = yes refl
... | no n | _ = no λ { refl → n refl }
... | yes _ | no n = no λ { refl → n refl }
decFin  : {A : Set} → ((x y : A) → Dec (x ≡ y)) → (L : List A) (w : A) → Dec (w ∈ L)
decFin eq [] w = no λ ()
decFin eq (x ∷ L) w with eq w x | decFin eq L w
... | yes refl | _ = yes here
... | no _ | yes p = yes (there p)
... | no n | no m = no λ { here → n refl ; (there p) → m p }
decLang : {A : Set} → ((x y : A) → Dec (x ≡ y)) → (L : List (List A)) (w : List A) → Dec (w ∈ L)
decLang eq = decFin (eqList eq)
```

**C1.5 (Finite variants).** If L′ ⊆ Σ∗ is decidable and Δ := (L ∖ L′) ∪ (L′ ∖ L) is finite, then L is decidable. If S ⊆ Σ∗ is decidable and L is cofinite in S, then L is decidable; in particular every cofinite subset of Σ∗ is decidable. *Proof.* w ∈ L iff either w ∈ L′ and w ∉ Δ, or w ∉ L′ and w ∈ Δ; Δ is decidable by M1.4. For L cofinite in S take L′ := S, so Δ = S ∖ L. Σ∗ is decidable by D1.3. ∎

**M1.6 (Explicit presentation).** {(u, x) ∈ ℕ × ℕ : x ∈ Dᵤ} is decidable. *Proof.* x ∈ Dᵤ iff ⌊u / 2ˣ⌋ is odd, a computable condition on (u, x). ∎

**M1.7 (Enumerated presentation).** There is no partial computable g such that, for every e with Wₑ finite, g(e) is defined and D(g(e)) = Wₑ.

*Proof.* Let ψ(e, x) be defined iff x = 0 and e ∈ K; ψ is partial computable (for x ≠ 0 diverge; for x = 0 simulate the e-th partial computable function on input e). By M1.2(2) there is a total computable h with W(h(e)) = {0} for e ∈ K and W(h(e)) = ∅ for e ∉ K. Suppose g exists. Every W(h(e)) is finite, so e ↦ g(h(e)) is total computable, and e ∈ K iff 0 ∈ D(g(h(e))), which is decidable by M1.6. This contradicts M1.2(1). ∎

## Automata and closure

**D1.8 (Automata).** For L, L′ ⊆ Σ∗: LL′ := {uw : u ∈ L, w ∈ L′}; L∗ is the set of concatenations w₁ ⋯ wₙ with n ∈ ℕ and w₁, …, wₙ ∈ L (n = 0 giving ε); for a ∈ Σ, aⁿ is the string of n letters a. Let Σ be finite. A deterministic finite automaton is 𝒜 = (Q, q₀, δ, F) with Q finite, q₀ ∈ Q, δ : Q × Σ → Q and F ⊆ Q; δ is extended to Q × Σ∗ by δ(q, ε) := q and δ(q, wa) := δ(δ(q, w), a); Acc(𝒜) := {w ∈ Σ∗ : δ(q₀, w) ∈ F}. FIN, REG and DEC are the classes of the finite languages, of the languages Acc(𝒜), and of the decidable languages over Σ. *Metalanguage remark on D1.8.* Source: [HU79].

**M1.9 (Finite languages and automata).** Let Σ be finite and a ∈ Σ. (1) If L ⊆ Σ∗ is finite and m is the maximal length of a member of L (m := 0 if L = ∅), then L = Acc(𝒜) for an automaton 𝒜 with a state d ∉ F such that δ(d, b) = d for all b ∈ Σ, every cycle of the transition graph is a loop at d, and δ(q₀, u) = d for every u with lh(u) = m + 1; hence membership of w in L is determined by the first min(lh(w), m + 1) letters of w. (2) FIN ⊊ REG ⊊ DEC, witnessed by Σ∗ ∈ REG ∖ FIN and Sq := {a^(n²) : n ∈ ℕ} ∈ DEC ∖ REG.

*Proof.* (1) Let P be the set of prefixes of members of L together with ε, d ∉ P, Q := P ∪ {d}, q₀ := ε, δ(p, b) := pb if pb ∈ P and d otherwise, δ(d, b) := d, F := L. By induction on lh(u), δ(q₀, u) = u if u ∈ P and δ(q₀, u) = d otherwise; hence Acc(𝒜) = L. Transitions inside P increase the length by 1, so every cycle is a loop at d. No string of length m + 1 lies in P. If lh(w) ≤ m the first lh(w) letters are w; otherwise δ(q₀, w) = d ∉ F. (2) FIN ⊆ REG by (1); REG ⊆ DEC since δ(q₀, w) is computed from the finite table of δ. Σ∗ = Acc(({q₀}, q₀, δ, {q₀})) and Σ∗ is infinite, the aⁿ (n ∈ ℕ) being pairwise distinct. Sq is decidable: w ∈ Sq iff every letter of w is a and lh(w) is a square. Suppose Sq = Acc(𝒜) with card(Q) = q. Two of δ(q₀, aⁱ), i ≤ q, coincide, say for i₀ < i₀ + p; then δ(q₀, a^(i+p)) = δ(q₀, aⁱ) for all i ≥ i₀, so aⁱ ∈ Sq iff a^(i+p) ∈ Sq for i ≥ i₀. Choose k with k² ≥ i₀ and 2k + 1 > p. Then a^(k²) ∈ Sq and k² < k² + p < (k + 1)², so a^(k²+p) ∉ Sq, a contradiction. ∎

**M1.10 (Closure).** If L, L′ ⊆ Σ∗ are finite and f : Σ∗ → Γ∗ is any map, Γ an alphabet, then L ∪ L′, L ∩ L′, L ∖ L′, LL′, every subset of L, and f[L] are finite. Σ∗ ∖ ∅ is infinite. For L ⊆ Σ∗, L∗ is finite iff L ⊆ {ε}. *Proof.* card(L ∪ L′) ≤ card(L) + card(L′); card(LL′) ≤ card(L) · card(L′); card(f[L]) ≤ card(L); L ∩ L′ and L ∖ L′ are subsets of L. Σ∗ is infinite since Σ ≠ ∅ and, for a ∈ Σ, the aⁿ (n ∈ ℕ) are pairwise distinct. If L ⊆ {ε} then L∗ = {ε}. If w ∈ L with w ≠ ε, then the n-fold concatenations of w (n ∈ ℕ) are members of L∗ of pairwise distinct lengths. ∎

## Many-one degrees

**M1.11 (Many-one degrees).** For A ⊆ Σ∗ the following are equivalent: (1) A is decidable; (2) A ≤ₘ F for some finite language F over some alphabet; (3) A ≤ₘ {ε} ⊆ Γ∗ for every alphabet Γ. *Proof.* (1) ⇒ (3): fix a ∈ Γ and let f(w) := ε for w ∈ A and f(w) := a otherwise; f is computable and w ∈ A iff f(w) ∈ {ε}. (3) ⇒ (2): {ε} is finite. (2) ⇒ (1): F is decidable by M1.4, and w ∈ A iff f(w) ∈ F for the reducing f. ∎
