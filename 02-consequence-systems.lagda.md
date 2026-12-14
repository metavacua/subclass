# 02 Consequence systems

*Metalanguage remark on this file.* Scope: all consequence systems, all consequence systems with negation, or the subclass named in the block; the only named systems are 𝔏₁(b) and 𝔏₂(a, b), for distinct strings a and b; no block refers to a signature. In the code a set X ⊆ S is a predicate on a type S, and `C L X φ` is the type of proofs of φ ∈ C(X).

## Theories of consequence systems

**D2.1 (Consequence systems).** A consequence system is a pair (S, C) with S ⊆ Σ∗ decidable and C : P(S) → P(S) such that X ⊆ C(X), C(X) ⊆ C(Y) for X ⊆ Y, and C(C(X)) = C(X), for all X, Y ⊆ S. The members of S are the sentences of (S, C), and C(X) is the closure of X in (S, C), or (S, C)-closure of X. A theory of (S, C) is an X ⊆ S with C(X) = X; S is a theory, since S ⊆ C(S) ⊆ S. A theory X of (S, C) is finite iff the set X is finite; finitely axiomatizable iff X = C(Y) for some finite Y ⊆ S; inconsistent iff X = S, and consistent otherwise. (S, C) is finitary iff C(X) = ⋃{C(Y) : Y ⊆ X finite} for every X ⊆ S; (S, C) is finite iff S is finite. *Metalanguage remark on D2.1.* Source: [Tar30a], [Tar30b]; the axioms there include, in addition, card(S) ≤ ℵ₀ and finitariness, and in [Tar30a] C({x}) = S for some x ∈ S. Code: `CS S` is the type of consequence systems on a type S; `Theory L X` states C(X) ⊆ X; `Inc` is the inconsistent theory.

```agda
{-# OPTIONS --safe #-}
module 02-consequence-systems where
open import 01-languages public
Pred : Set → Set₁ ; Pred S = S → Set
_⊆_ : {S : Set} → Pred S → Pred S → Set ; X ⊆ Y = ∀ {φ} → X φ → Y φ
record CS (S : Set) : Set₁ where
  field C    : Pred S → Pred S
        ext  : ∀ {X} → X ⊆ C X
        mono : ∀ {X Y} → X ⊆ Y → C X ⊆ C Y
        idem : ∀ {X} → C (C X) ⊆ C X
open CS public
Inc : {S : Set} → Pred S ; Inc _ = ⊤
Theory : {S : Set} → CS S → Pred S → Set ; Theory L X = C L X ⊆ X
```

**D2.2 (Negation, contradiction, explosion).** A consequence system with negation is a triple (S, C, ¬) with (S, C) a consequence system and ¬ : S → S computable. A theory X of (S, C) is contradictory iff φ ∈ X and ¬φ ∈ X for some φ ∈ S. (S, C, ¬) is explosive iff C({φ, ¬φ}) = S for every φ ∈ S, and paraconsistent otherwise. *Metalanguage remark on D2.2.* In the literature on paraconsistent logic, "inconsistent" has the meaning of "contradictory" in these notes, and "trivial" the meaning of "inconsistent" (D2.1). Source for this usage: [Pri91].

**M2.3 (Inconsistent and contradictory theories).** (1) For every consequence system (S, C), the inconsistent theory S is decidable. (2) For every consequence system with negation (S, C, ¬): (S, C, ¬) is explosive iff each of its contradictory theories is inconsistent; if it is explosive, each of its contradictory theories is decidable. *Proof.* (1) S is decidable by D2.1. (2) If the system is explosive and φ, ¬φ ∈ X = C(X), then S = C({φ, ¬φ}) ⊆ C(X) = X. Conversely, for φ ∈ S, C({φ, ¬φ}) is a theory containing φ and ¬φ, hence contradictory, hence equal to S. Decidability by (1). ∎ *Metalanguage remark on M2.3.* (1) formalizes source statement II (README.md), "All inconsistent theories are decidable", for all consequence systems. Code: `decInc` proves (1); `expl→` and `expl←` prove the equivalence in (2), `Explosive` and `ContraInc` being its two sides.

```agda
incTh  : {S : Set} (L : CS S) → Theory L Inc ; incTh L = λ _ → tt
decInc : {S : Set} (φ : S) → Dec (Inc φ) ; decInc φ = yes tt
module _ {S : Set} (L : CS S) (¬_ : S → S) where
  Pair : S → Pred S ; Pair φ χ = (χ ≡ φ) ⊎ (χ ≡ ¬ φ)
  Explosive : Set ; Explosive = ∀ φ ψ → C L (Pair φ) ψ
  ContraInc : Set₁ ; ContraInc = ∀ {X} → Theory L X → ∀ φ → X φ → X (¬ φ) → ∀ ψ → X ψ
  expl→ : Explosive → ContraInc
  expl→ e th φ x nx ψ = th (mono L (λ { (inl refl) → x ; (inr refl) → nx }) (e φ ψ))
  expl← : ContraInc → Explosive ; expl← c φ = c (idem L) φ (ext L (inl refl)) (ext L (inr refl))
```

**M2.4 (Finite theories are finitely axiomatizable).** For every consequence system (S, C), every finite theory of (S, C) is finitely axiomatizable. *Proof.* A finite theory X satisfies X = C(X) with X finite (D2.1). ∎ *Metalanguage remark on M2.4.* M2.4 formalizes the clause "every finite theory is finitely axiomatizable in some logic" of source statement VI (README.md).

## Finite consequence systems

**M2.5 (Finite relations).** Let S ⊆ Σ∗ be finite; code each X ⊆ S by the canonical index of the set of codes of its members, and pairs by a computable pairing function. Then every R ⊆ P(S) × S is finite, with card(R) ≤ 2^(card(S)) · card(S), and decidable. For a finite consequence system (S, C), the relation {(X, φ) : φ ∈ C(X)} is decidable, X ↦ C(X) is computable on codes, every theory is a finite decidable language, and the set of theories is finite and decidable. *Proof.* card(P(S) × S) = 2^(card(S)) · card(S); R is a finite set of codes, decidable by M1.4. The relation for C is such an R; C(X) = {φ ∈ S : (X, φ) ∈ R} is obtained by testing the finitely many φ ∈ S. Every theory is a subset of S, and the set of theories is a subset of P(S); both are finite, hence decidable by M1.4. ∎

**D2.6 (Restriction).** For a consequence system (S, C) and a finite theory X of (S, C), the restriction of (S, C) to X is (X, Y ↦ C(Y)), Y ranging over the subsets of X.

**M2.7 (Finite consequence systems).** (1) Let (S, C) be a finite consequence system. Then (S, C) is finitary, {(X, φ) : φ ∈ C(X)} is decidable (codes as in M2.5), every theory of (S, C), the inconsistent theory S included, is a finite decidable language, and there are at most 2^(card(S)) theories. (2) The restriction of a consequence system (S, C) to a finite theory X of it is a finite consequence system, and X is a theory of it. Hence a language is a finite theory of some consequence system iff it is a theory of some finite consequence system. *Proof.* (1) Every X ⊆ S is finite, so C(X) is one of the sets C(Y) with Y ⊆ X finite, each of which is included in C(X); hence C(X) = ⋃{C(Y) : Y ⊆ X finite}. The remaining claims are M2.5 and card(P(S)) = 2^(card(S)). (2) X is decidable (M1.4). For Y ⊆ X, Y ⊆ C(Y) ⊆ C(X) = X; monotonicity and idempotence are those of C; C(X) = X. The equivalence follows with (1). ∎

**S2.8 (The systems 𝔏₁(b) and 𝔏₂(a, b)).** Let a and b be distinct strings. 𝔏₁(b) := ({b}, X ↦ X). 𝔏₂(a, b) := ({a, b}, C₂) with C₂(X) := {a} if b ∉ X, and C₂(X) := {a, b} otherwise.

**M2.9 (Theories of 𝔏₁(b) and 𝔏₂(a, b)).** For all distinct strings a, b: 𝔏₁(b) and 𝔏₂(a, b) are finite consequence systems; the theories of 𝔏₁(b) are ∅ and {b}; the theories of 𝔏₂(a, b) are {a} and {a, b}; their inconsistent theories are {b} and {a, b}. *Proof.* {b} and {a, b} are finite, hence decidable (M1.4). X ↦ X is extensive, monotone and idempotent. C₂ is extensive, since a ∈ C₂(X) for every X, and b ∈ C₂(X) if b ∈ X; monotone, since b ∈ X ⊆ Y gives C₂(Y) = {a, b}; idempotent, since b ∈ C₂(X) iff b ∈ X. C₂(X) = X iff X = {a} or X = {a, b}. ∎ *Metalanguage remark on S2.8 and M2.9.* Code: `𝔏₁` is 𝔏₁(b) on the one-element type `⊤`, and `𝔏₂` is 𝔏₂(a, b) on the type with the two members a′, b′; the fields `ext`, `mono`, `idem` prove that they are consequence systems, and `thA` that {a′} is a theory of `𝔏₂`.

```agda
𝔏₁ : CS ⊤                                   -- 𝔏₁(b): one sentence, C X = X
𝔏₁ = record { C = λ X → X ; ext = λ x → x ; mono = λ g → g ; idem = λ x → x }
data Two : Set where a′ b′ : Two             -- the two sentences of 𝔏₂(a, b)
𝔏₂ : CS Two                                 -- C X φ = (φ ≡ a′) ⊎ X b′
𝔏₂ = record { C = λ X φ → (φ ≡ a′) ⊎ X b′ ; ext = λ { {_} {a′} _ → inl refl ; {_} {b′} → inr }
  ; mono = λ g → λ { (inl e) → inl e ; (inr x) → inr (g x) }
  ; idem = λ { (inl e) → inl e ; (inr (inl ())) ; (inr (inr x)) → inr x } }
thA : Theory 𝔏₂ (λ x → x ≡ a′) ; thA (inl e) = e ; thA (inr ())   -- {a′} is a theory of 𝔏₂
```

## Boolean consequence and double negation

**D2.10 (Boolean algebras and filters).** In a Boolean algebra A with operations ∧, ∨, −, 0, 1: a ≤ b iff a ∧ b = a; a filter is an F ⊆ A with 1 ∈ F, a ∧ b ∈ F for a, b ∈ F, and b ∈ F for a ∈ F with a ≤ b; for X ⊆ A, Fg(X) := {a ∈ A : x₁ ∧ … ∧ xₘ ≤ a for some m ∈ ℕ and x₁, …, xₘ ∈ X}, the empty meet being 1; an ultrafilter is a filter U with 0 ∉ U such that a ∈ U or −a ∈ U for every a ∈ A.

**M2.11 (Finite Boolean consequence).** Let A be a finite Boolean algebra whose elements are strings over Σ, and let n(x) := −x and c(x, y) := −x ∨ y. Then (A, Fg) is a finite consequence system, every theory of (A, Fg) is finite, and for all X ⊆ A and x, y ∈ A: (1) card(A) ≤ ℵ₀; (2) X ⊆ Fg(X) ⊆ A; (3) Fg(Fg(X)) = Fg(X); (4) Fg(X) = ⋃{Fg(Y) : Y ⊆ X finite}; (5) Fg({z}) = A for some z ∈ A; (6) n(x), c(x, y) ∈ A; (7) if c(x, y) ∈ Fg(X) then y ∈ Fg(X ∪ {x}); (8) if y ∈ Fg(X ∪ {x}) then c(x, y) ∈ Fg(X); (9) Fg(X ∪ {x, n(x)}) = A; (10) Fg(X ∪ {x}) ∩ Fg(X ∪ {n(x)}) = Fg(X).

*Proof.* By D2.10, Fg(X) is the set of upper bounds of finite meets of members of X. (1), (6): A is finite and closed under −, ∨. (2) x ≤ x. (3) Fg(X) is a filter (a ≥ m and b ≥ m′ give a ∧ b ≥ m ∧ m′), and an element above a finite meet of members of a filter F lies in F. (4) Each a ∈ Fg(X) lies above the meet of a finite Y ⊆ X. (5) z := 0. (7) If m ≤ −x ∨ y for a finite meet m of members of X, then x ∧ m ≤ x ∧ (−x ∨ y) = x ∧ y ≤ y. (8) Members of Fg(X ∪ {x}) lie above some x ∧ m with m a finite meet of members of X (m = 1 for the empty meet); if x ∧ m ≤ y then m ≤ −x ∨ m = −x ∨ (x ∧ m) ≤ −x ∨ y, so c(x, y) ∈ Fg(X). (9) x ∧ −x = 0. (10) ⊇ holds since Fg is monotone; if y ≥ x ∧ m₁ and y ≥ −x ∧ m₂ with finite meets m₁, m₂ of members of X, then y ≥ (x ∧ m) ∨ (−x ∧ m) = m for m := m₁ ∧ m₂. A is decidable by M1.4, Fg is extensive by (2), monotone by D2.10 and idempotent by (3); every theory is a subset of the finite set A. ∎

*Metalanguage remark on M2.11.* (1) to (5) are the axioms for the consequence operation and (6) to (10) those for negation n and implication c, after [Tar30a]; (9) and (10) are stated here relative to X.

**M2.12 (Double negation).** Let ¬ ∈ Σ and let (S, C) be a consequence system with S ⊆ Σ∗ such that ¬¬φ ∈ S and ¬¬φ ∈ C({φ}) for every φ ∈ S. Then every nonempty theory of (S, C) is infinite. *Proof.* Let X be a theory and φ ∈ X; let φ₀ := φ and φₙ₊₁ := ¬¬φₙ. By induction on n, φₙ ∈ X: the hypothesis applied to φₙ ∈ X ⊆ S gives φₙ₊₁ ∈ C({φₙ}) ⊆ C(X) = X. The φₙ have pairwise distinct lengths. ∎

**C2.13 (Necessary conditions).** If a consequence system (S, C) with S ⊆ Σ∗ and ¬ ∈ Σ has a nonempty finite theory, then ¬¬φ ∉ S for some φ ∈ S, or ¬¬φ ∈ S ∖ C({φ}) for some φ ∈ S. *Proof.* Contraposition of M2.12. ∎

## Reductions to finite theories

**D2.14 (Reductions).** Let (S, C) be a consequence system with a theory T and (S′, C′) a finite consequence system with a theory F. A map ρ : S → S′ reduces T to F iff T = ρ⁻¹[F].

**D2.15 (Classes of reductions).** A connective type is a finite set τ of symbols with arities; τ₀ := {¬, ∧, ∨, →, ↔}, ¬ of arity 1 and the others of arity 2. A consequence system (S, C) carries τ iff each o ∈ τ of arity n is assigned a partial map from Sⁿ to S. (A, Fg), for A as in M2.11, carries τ₀ by −, ∧, ∨, x → y := −x ∨ y and x ↔ y := (x → y) ∧ (y → x); 𝔏₂(a, b) carries τ₀ by the truth tables, a being true and b false; 𝔏₁(b) carries every τ by the constant operations with value b. A reduction ρ of T to F (D2.14) is a c-reduction iff ρ is computable; an h-reduction iff (S, C) and (S′, C′) carry a common τ, the operations on S′ are total, and ρ(o(x₁, …, xₙ)) = o(ρ(x₁), …, ρ(xₙ)) whenever o(x₁, …, xₙ) is defined in S; an eh-reduction iff it is a c- and an h-reduction; a t-reduction iff it satisfies the t-condition: φ ∈ C(T ∪ X) ⟺ ρ(φ) ∈ C′(F ∪ ρ[X]) for all X ⊆ S and φ ∈ S.

**M2.16 (t-condition).** Let (S, C), T, (S′, C′) and F be as in D2.14. Every map ρ : S → S′ satisfying the t-condition (D2.15) reduces T to F. *Proof.* X := ∅: φ ∈ C(T) = T iff ρ(φ) ∈ C′(F) = F. ∎

**D2.17 (Reducibility and infinitude).** Let r ∈ {c, h, eh, t} and let T be a theory of a consequence system (S, C). T is r-reducible iff there is an r-reduction of T to a theory of a finite consequence system; for r ∈ {h, eh} the common type is τ₀ unless another type is named. T is inessentially infinite (r) iff T is infinite and r-reducible; essentially infinite (r) iff T is infinite and not r-reducible; at most inessentially infinite (r) iff T is finite or r-reducible. *Metalanguage remark on D2.17.* "At most inessentially infinite" is the wording of the Conjecture (README.md); "r-reducible" formalizes its clause "can be reduced to a finite theory", for four kinds r of reduction.

**M2.18 (Computable reductions).** For every theory T of a consequence system (S, C): T is c-reducible iff T is decidable; every decidable T is c-reducible to the theory {a} of 𝔏₂(a, b), for all distinct strings a, b. Hence an infinite T is essentially infinite (c) iff T is undecidable. *Proof.* If ρ is a c-reduction of T to F, then φ ∈ T iff ρ(φ) ∈ F, and F is finite, hence decidable (M1.4). If T is decidable, ρ(φ) := a for φ ∈ T and ρ(φ) := b for φ ∈ S ∖ T is computable and T = ρ⁻¹[{a}]; {a} is a theory of 𝔏₂(a, b) (M2.9). ∎

**M2.19 (Reduction of the inconsistent theory).** For every consequence system (S, C) and every string b, the constant map S → {b} is a c-reduction and a t-reduction of the inconsistent theory S to the inconsistent theory {b} of 𝔏₁(b), and an h-reduction for every connective type carried by (S, C). If a map reduces a theory T of (S, C) to the inconsistent theory of a finite consequence system, then T = S.

*Proof.* The constant map ρ is computable and ρ⁻¹[{b}] = S; {b} is the inconsistent theory of 𝔏₁(b) (M2.9). For X ⊆ S and φ ∈ S: φ ∈ S = C(S ∪ X), and ρ(φ) = b belongs to {b} ∪ ρ[X], which is its own closure in 𝔏₁(b) (S2.8); so both sides of the t-condition hold. ρ commutes with the constant operations of 𝔏₁(b) (D2.15). Conversely T = ρ⁻¹[S′] = S. ∎ *Metalanguage remark on M2.18 and M2.19.* Code: `cred` and `cdec` are the two directions of M2.18, with {a′} for {a}. `TRed` states D2.14, except the finiteness of S′, with the t-condition; `conj` proves it for the constant map into `𝔏₁`; `uniq` gives the h-condition, any two members of `⊤` being equal.

```agda
dm : {A B : Set} → A ⇔ B → Dec B → Dec A
dm (g , h) (yes y) = yes (h y) ; dm (g , h) (no n) = no λ x → n (g x)
ch : {A : Set} → Dec A → Σ Two λ x → A ⇔ (x ≡ a′)
ch (yes y) = a′ , (λ _ → refl) , λ _ → y ; ch (no n) = b′ , (λ y → absurd (n y)) , λ ()
cred : {S : Set} {T : Pred S} → (∀ φ → Dec (T φ)) → Σ (S → Two) λ ρ → ∀ φ → T φ ⇔ (ρ φ ≡ a′)
cred d = (λ φ → fst (ch (d φ))) , λ φ → snd (ch (d φ))
cdec : {S S′ : Set} {T : Pred S} {F : Pred S′} (ρ : S → S′) →
       (∀ φ → T φ ⇔ F (ρ φ)) → (∀ ψ → Dec (F ψ)) → ∀ φ → Dec (T φ)
cdec ρ e d φ = dm (e φ) (d (ρ φ))
_∪_ : {S : Set} → Pred S → Pred S → Pred S ; (X ∪ Y) φ = X φ ⊎ Y φ
Im : {S S′ : Set} → (S → S′) → Pred S → Pred S′ ; Im ρ X ψ = Σ _ λ φ → X φ × (ρ φ ≡ ψ)
record TRed {S S′ : Set} (L : CS S) (L′ : CS S′) (T : Pred S) (F : Pred S′) (ρ : S → S′)
       : Set₁ where
  field thT  : Theory L T ; thF : Theory L′ F ; red : ∀ φ → T φ ⇔ F (ρ φ)
        tcon : ∀ (X : Pred S) φ → C L (T ∪ X) φ ⇔ C L′ (F ∪ Im ρ X) (ρ φ)
conj : {S : Set} (L : CS S) → TRed L 𝔏₁ Inc Inc (λ _ → tt)
conj L = record { thT = incTh L ; thF = incTh 𝔏₁ ; red = λ _ → (λ _ → tt) , (λ _ → tt)
                ; tcon = λ _ _ → (λ _ → inl tt) , (λ _ → ext L (inl tt)) }
uniq : (x y : ⊤) → x ≡ y ; uniq _ _ = refl
```

## The conjecture

**K2.20 (Conjecture).** For every r ∈ {c, h, eh, t}, in every consequence system the inconsistent theory is at most inessentially infinite (r); for r ∈ {h, eh}, with respect to every connective type that the system carries. *Metalanguage remark on K2.20.* K2.20 formalizes the Conjecture (README.md), with "inconsistent" as in D2.1 and "can be reduced to a finite theory" as r-reducible (D2.17).

**M2.21 (Proof of K2.20).** K2.20 holds: for every consequence system (S, C) and every string b, the constant map S → {b} is an r-reduction of the inconsistent theory S to the inconsistent theory {b} of 𝔏₁(b), for every r ∈ {c, h, eh, t} and, for r ∈ {h, eh}, every connective type carried by (S, C). *Proof.* By M2.19 the constant map is a c-reduction, a t-reduction and, for every type carried by (S, C), an h-reduction, hence an eh-reduction (D2.15). An r-reducible theory is at most inessentially infinite (r) (D2.17). ∎

**D2.22 (Reducible contradictions).** Let r ∈ {c, h, eh, t}; for r ∈ {h, eh} a consequence system with negation is taken together with a connective type that it carries, and r-reducibility refers to that type. A consequence system with negation has reducible contradictions (r) iff each of its contradictory theories is at most inessentially infinite (r). *Metalanguage remark on D2.22.* D2.22 is about contradictory theories (D2.2), whereas K2.20 is about the inconsistent theory (D2.1); the two notions of theory are related in M2.3(2).

**C2.23 (Explosive systems).** Every explosive consequence system with negation has reducible contradictions (r), for every r ∈ {c, h, eh, t}. *Proof.* Each of its contradictory theories is inconsistent (M2.3(2)); apply M2.21. ∎

**M2.24 (Criterion).** Let (S, C, ¬) be a consequence system with negation, S₀ ⊆ S decidable and θ ∈ S such that C(∅) ∩ S₀ is undecidable and C({θ, ¬θ}) ∩ S₀ = C(∅) ∩ S₀. Then C({θ, ¬θ}) is a contradictory theory that is essentially infinite (c). *Proof.* Y := C({θ, ¬θ}) is a theory containing θ and ¬θ. Y ∩ S₀ is undecidable and S₀ is decidable, so Y is undecidable, hence infinite (M1.4) and not c-reducible (M2.18). ∎
