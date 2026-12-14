# 08 Finite Curry–Howard correspondence

*Metalanguage remark on this file.* Scope: rule sets over decidable sets of strings; the minimal implicational logic over a set A of letters; LP-structures with finite domain. "Finite Curry–Howard correspondence" is a term of these notes, read as: sentences are types, proofs are their members, and in a finite system the search for a proof is a finite computation.

## Proof terms of rule sets

**D8.1 (Rule sets and proof terms).** Let S ⊆ Σ∗ be decidable. A rule over S is a pair (Γ, φ) of a finite sequence Γ = (ψ₁, …, ψₙ) of members of S, n ∈ ℕ, and φ ∈ S; a rule set over S is a set K of rules over S. For X ⊆ S, the sets Pf(K, X, φ), φ ∈ S, of proof terms are the least sets such that hyp(φ) ∈ Pf(K, X, φ) for φ ∈ X, and app(k, p₁, …, pₙ) ∈ Pf(K, X, φ) for k = ((ψ₁, …, ψₙ), φ) ∈ K and pᵢ ∈ Pf(K, X, ψᵢ), 1 ≤ i ≤ n. The conclusion of a member of Pf(K, X, φ) is φ. Pv(K, X) := {φ ∈ S : Pf(K, X, φ) ≠ ∅}. ht(hyp(φ)) := 0; ht(app(k, p₁, …, pₙ)) := 1 + max(ht(p₁), …, ht(pₙ)), the maximum of no numbers being 0. A proof term is irredundant iff none of its subterms q has a proper subterm with the conclusion of q. *Metalanguage remark on D8.1.* Source for definitions by rule sets: [Acz77]. Code: a rule set is a family `K Γ φ` of types; `Pf X φ` is Pf(K, X, φ); `Pfs X Γ` consists of the lists of proof terms of the members of Γ.

**M8.2 (Provability is a consequence operation).** For every decidable S ⊆ Σ∗ and every rule set K over S, (S, X ↦ Pv(K, X)) is a finitary consequence system. *Proof.* Let p ∈ Pf(K, X, φ), and let g assign to each ψ ∈ X a member g(ψ) of Pf(K, Y, ψ). Replacing every subterm hyp(ψ) of p by g(ψ) yields sub(g, p) ∈ Pf(K, Y, φ), by induction on p. Extensivity: hyp(φ) ∈ Pf(K, X, φ) for φ ∈ X. Monotonicity: g(ψ) := hyp(ψ) for X ⊆ Y. Idempotence: X := Pv(K, Y). Finitariness: p ∈ Pf(K, X₀, φ) for the finite set X₀ of the ψ with hyp(ψ) a subterm of p. ∎ *Metalanguage remark on M8.2.* Code: `sub` is the substitution; `CK` is the consequence system, its fields `ext`, `mono`, `idem` being given by `hyp` and `sub`.

```agda
{-# OPTIONS --safe #-}
module 08-finite-curry-howard where
open import 02-consequence-systems public
open import 07-paraconsistent-theories public
module Rules {S : Set} (K : List S → S → Set) where
  data Pf (X : Pred S) : S → Set
  data Pfs (X : Pred S) : List S → Set
  data Pf X where
    hyp : ∀ {φ} → X φ → Pf X φ
    app : ∀ {Γ φ} → K Γ φ → Pfs X Γ → Pf X φ
  data Pfs X where
    []  : Pfs X []
    _∷_ : ∀ {ψ Γ} → Pf X ψ → Pfs X Γ → Pfs X (ψ ∷ Γ)
  sub  : ∀ {X Y} → X ⊆ Pf Y → Pf X ⊆ Pf Y
  subs : ∀ {X Y Γ} → X ⊆ Pf Y → Pfs X Γ → Pfs Y Γ
  sub g (hyp x) = g x ; sub g (app k ps) = app k (subs g ps)
  subs g [] = [] ; subs g (p ∷ ps) = sub g p ∷ subs g ps
  CK : CS S
  CK = record { C = Pf ; ext = hyp ; mono = λ g → sub (λ x → hyp (g x)) ; idem = sub (λ p → p) }
```

**M8.3 (Sentences as types).** Let (S, C) be a finitary consequence system, K(C) the set of the rules ((ψ₁, …, ψₙ), φ) over S with φ ∈ C({ψ₁, …, ψₙ}), and K₀(C) the set of those members of K(C) in which the codes of ψ₁, …, ψₙ strictly increase. Then C(X) = Pv(K(C), X) = Pv(K₀(C), X) for every X ⊆ S; that is, φ ∈ C(X) iff Pf(K(C), X, φ) ≠ ∅. Every finite consequence system (S, C) is finitary, and its K₀(C) is finite.

*Proof.* Pv(K₀(C), X) ⊆ Pv(K(C), X), since K₀(C) ⊆ K(C). Pv(K(C), X) ⊆ C(X) by induction on p ∈ Pf(K(C), X, φ): for hyp(φ), φ ∈ X ⊆ C(X); for app(k, p₁, …, pₙ), ψ₁, …, ψₙ ∈ C(X) by induction, so φ ∈ C({ψ₁, …, ψₙ}) ⊆ C(C(X)) = C(X). C(X) ⊆ Pv(K₀(C), X): if φ ∈ C(X), then φ ∈ C(Y) for a finite Y ⊆ X (D2.1); for Y = {ψ₁, …, ψₙ} with increasing codes, k := ((ψ₁, …, ψₙ), φ) ∈ K₀(C) and app(k, hyp(ψ₁), …, hyp(ψₙ)) ∈ Pf(K₀(C), X, φ). For finite S: M2.7(1), and card(K₀(C)) ≤ 2^(card(S)) · card(S). ∎ *Metalanguage remark on M8.3.* Code: `Repr.sound` and `Repr.complete` are the two inclusions for K(C); `Finitary` states finitariness with a list for Y.

```agda
module Repr {S : Set} (L : CS S) where
  K : List S → S → Set ; K Γ φ = C L (λ ψ → ψ ∈ Γ) φ
  open Rules K
  Finitary : Set₁
  Finitary = ∀ {X φ} → C L X φ → Σ (List S) λ Γ → (∀ {ψ} → ψ ∈ Γ → X ψ) × K Γ φ
  sound  : ∀ {X φ} → Pf X φ → C L X φ
  sounds : ∀ {X Γ} → Pfs X Γ → (λ ψ → ψ ∈ Γ) ⊆ C L X
  sound (hyp x) = ext L x ; sound (app k ps) = idem L (mono L (sounds ps) k)
  sounds (p ∷ _) here = sound p ; sounds (_ ∷ ps) (there i) = sounds ps i
  pa : ∀ {X} Γ → (∀ {ψ} → ψ ∈ Γ → X ψ) → Pfs X Γ
  pa [] _ = [] ; pa (_ ∷ Γ) h = hyp (h here) ∷ pa Γ (λ i → h (there i))
  complete : Finitary → ∀ {X φ} → C L X φ → Pf X φ
  complete fin c = let (Γ , h , k) = fin c in app k (pa Γ h)
```

**M8.4 (Finite proof search).** Let S be finite, K a finite rule set over S, X ⊆ S and φ ∈ S. (1) Every irredundant proof term has height ≤ card(S). (2) The set of the irredundant members of Pf(K, X, φ) is finite and is computed from S, K, X and φ. (3) Pf(K, X, φ) ≠ ∅ iff Pf(K, X, φ) has an irredundant member. (4) {(X, φ) : φ ∈ Pv(K, X)} is decided by a procedure that returns a member of Pf(K, X, φ) whenever φ ∈ Pv(K, X). *Proof.* (1) Along a branch of an irredundant term the conclusions are pairwise distinct, so a branch has at most card(S) nodes. (2) The proof terms from X of height ≤ h are finitely many and are listed by recursion on h, since K and X are finite; irredundancy is decidable; apply (1). (3) If a subterm q of p has a proper subterm q′ with the conclusion of q, replacing q by q′ in p yields a member of Pf(K, X, φ) with fewer nodes; iterate. (4) Search the set of (2); apply (3). ∎ *Metalanguage remark on M8.4.* M8.3 and M8.4 formalize source statement IX (README.md) for finite consequence systems.

**C8.5 (Finite and classical consequence systems).** (1) Every finite consequence system (S, C), in particular every finite first-order logic (D6.6), equals (S, X ↦ Pv(K, X)) for a finite rule set K over S; for every such K, φ ∈ C(X) is decided by computing an irredundant member of Pf(K, X, φ). (2) For every signature σ, Cn(X) = Pv(K(Cn), X) for all X ⊆ Sent(σ); if σ contains a predicate symbol of rank ≥ 2, then {φ : Pf(K, ∅, φ) ≠ ∅} is undecidable for every rule set K over Sent(σ) with Pv(K, ∅) = Λ(σ). *Proof.* (1) M8.3, M8.4. (2) M4.2(2), M8.3; the set is Λ(σ), undecidable by M4.5(2). ∎

## Minimal implicational logic

**S8.6 (The calculi HM and NM).** Let A be a decidable set of letters, and let bot, ⇒ and the two parentheses be further letters. Ty(A) is the least set of strings that contains bot and the members of A and contains (φ ⇒ ψ) for φ, ψ ∈ Ty(A); ¬φ := (φ ⇒ bot). HM is the rule set over Ty(A) with the rules ((), (φ ⇒ (ψ ⇒ φ))), ((), ((φ ⇒ (ψ ⇒ χ)) ⇒ ((φ ⇒ ψ) ⇒ (φ ⇒ χ)))) and (((φ ⇒ ψ), φ), ψ), for φ, ψ, χ ∈ Ty(A); CnM(X) := Pv(HM, X). For a finite sequence Γ of members of Ty(A), (φ, Γ) is Γ with φ put in front, and the sets NM(Γ, φ) of λ-terms are the least sets such that: var(i) ∈ NM(Γ, φ) if φ is the i-th member of Γ, counted from 0; lam(d) ∈ NM(Γ, (φ ⇒ ψ)) for d ∈ NM((φ, Γ), ψ); app(d, e) ∈ NM(Γ, ψ) for d ∈ NM(Γ, (φ ⇒ ψ)) and e ∈ NM(Γ, φ), the term app(d, e) recording φ. *Metalanguage remark on S8.6.* Code: `Γ ⊩ φ` is Pf(HM, X, φ) for X the set of members of the list Γ, with `K`, `S`, `mp` for app with a rule of the first, second, third kind; `Γ ⊢ φ` is NM(Γ, φ), a variable being a position of φ in Γ.

**T8.7 (Two typed terms).** For all φ, ψ ∈ Ty(A): (1) mp(mp(S, K), K) ∈ Pf(HM, ∅, (φ ⇒ φ)), with K, S, mp as in the code; hence (φ ⇒ φ) ∈ CnM(∅). (2) app(var(0), app(var(2), var(1))) ∈ NM(((bot ⇒ ψ), φ, ¬φ), ψ). *Proof.* The terms `I` and `T-expl` are type-checked. ∎

```agda
module Types (A : Set) where
  infixr 6 _⇒_ ; infix 4 _⊢_ _⊩_
  data Ty : Set where
    at  : A → Ty
    bot : Ty
    _⇒_ : Ty → Ty → Ty
  Cx : Set ; Cx = List Ty
  data _⊩_ (Γ : Cx) : Ty → Set where                 -- HM: proof terms from the members of Γ
    hyp : ∀ {φ} → φ ∈ Γ → Γ ⊩ φ
    K   : ∀ {φ ψ} → Γ ⊩ (φ ⇒ ψ ⇒ φ)
    S   : ∀ {φ ψ χ} → Γ ⊩ ((φ ⇒ ψ ⇒ χ) ⇒ (φ ⇒ ψ) ⇒ φ ⇒ χ)
    mp  : ∀ {φ ψ} → Γ ⊩ (φ ⇒ ψ) → Γ ⊩ φ → Γ ⊩ ψ
  data _⊢_ (Γ : Cx) : Ty → Set where                 -- NM: typed λ-terms in the context Γ
    var : ∀ {φ} → φ ∈ Γ → Γ ⊢ φ
    lam : ∀ {φ ψ} → (φ ∷ Γ) ⊢ ψ → Γ ⊢ (φ ⇒ ψ)
    app : ∀ {φ ψ} → Γ ⊢ (φ ⇒ ψ) → Γ ⊢ φ → Γ ⊢ ψ
  I : ∀ {Γ φ} → Γ ⊩ (φ ⇒ φ) ; I {φ = φ} = mp (mp S K) (K {ψ = φ})
  T-expl : ∀ {φ ψ} → ((bot ⇒ ψ) ∷ φ ∷ (φ ⇒ bot) ∷ []) ⊢ ψ
  T-expl = app (var here) (app (var (there (there here))) (var (there here)))
```

**M8.8 (Curry–Howard correspondence for HM and NM).** (1) (Ty(A), CnM, ¬) is a finitary consequence system with negation. (2) For every finite sequence Γ of members of Ty(A), X its set of members, and all φ, ψ ∈ Ty(A), there are computable maps H→N : Pf(HM, X, φ) → NM(Γ, φ), N→H : NM(Γ, φ) → Pf(HM, X, φ) and abs : Pf(HM, X ∪ {φ}, ψ) → Pf(HM, X, (φ ⇒ ψ)). (3) φ ∈ CnM(X) iff NM(Γ, φ) ≠ ∅ for some finite sequence Γ of members of X; for finite X, iff NM(Γ, φ) ≠ ∅ for every finite sequence Γ with set of members X. *Proof.* (1) Ty(A) is decidable by recursion on the length of strings; M8.2; φ ↦ ¬φ is computable. (2) `H→N` maps K and S to closed λ-terms and mp to app; `abs` is defined by recursion on proof terms, using `I`; `N→H` maps lam to `abs`. (3) By (2), and by finitariness and monotonicity in (1). ∎ *Metalanguage remark on M8.8.* M8.8 formalizes source statement IX (README.md) for minimal implicational logic. Sources: [CF58] for combinators and HM; [How80] for λ-terms and NM.

```agda
  H→N : ∀ {Γ φ} → Γ ⊩ φ → Γ ⊢ φ
  H→N (hyp x) = var x ; H→N (mp d e) = app (H→N d) (H→N e)
  H→N K = lam (lam (var (there here)))
  H→N S = lam (lam (lam (app (app (var (there (there here))) (var here))
                              (app (var (there here)) (var here)))))
  abs : ∀ {Γ φ ψ} → (φ ∷ Γ) ⊩ ψ → Γ ⊩ (φ ⇒ ψ)
  abs (hyp here) = I ; abs (hyp (there x)) = mp K (hyp x) ; abs K = mp K K ; abs S = mp K S
  abs (mp d e) = mp (mp S (abs d)) (abs e)
  N→H : ∀ {Γ φ} → Γ ⊢ φ → Γ ⊩ φ
  N→H (var x) = hyp x ; N→H (lam d) = abs (N→H d) ; N→H (app d e) = mp (N→H d) (N→H e)
```

**M8.9 (Proofs as programs).** Let a set ⟦p⟧ be assigned to each p ∈ A and a set ⟦bot⟧ to bot, and let ⟦(φ ⇒ ψ)⟧ be the set of all functions from ⟦φ⟧ to ⟦ψ⟧. (1) There is a map eval that assigns to every d ∈ NM((ψ₁, …, ψₙ), φ) a function eval(d) : ⟦ψ₁⟧ × … × ⟦ψₙ⟧ → ⟦φ⟧: to var(i) the projection to ⟦ψᵢ₊₁⟧, to lam(d) the function ρ ↦ (v ↦ eval(d)(v, ρ)), and to app(d, e) the function ρ ↦ eval(d)(ρ)(eval(e)(ρ)). (2) If ⟦bot⟧ and all ⟦p⟧ are finite, then every ⟦φ⟧ is finite, and card(⟦(φ ⇒ ψ)⟧) = card(⟦ψ⟧)^card(⟦φ⟧), with 0⁰ = 1. (3) If ⟦ψ⟧ ≠ ∅ for every ψ ∈ X and ⟦φ⟧ = ∅, then φ ∉ CnM(X). *Proof.* (1) `Eval.eval`, by recursion on d. (2) Induction on φ. (3) If φ ∈ CnM(X), some NM((ψ₁, …, ψₙ), φ) with ψ₁, …, ψₙ ∈ X has a member d (M8.8(3)), and eval(d) has a value in ⟦φ⟧. ∎ *Metalanguage remark on M8.9.* Code: `Env Γ` is ⟦ψ₁⟧ × … × ⟦ψₙ⟧ for Γ = (ψ₁, …, ψₙ).

**M8.10 (Consistency, paraconsistency, explosion).** (1) bot ∉ CnM(∅). (2) For distinct p, q ∈ A: q ∉ CnM({p, ¬p}); so CnM({p, ¬p}) is a contradictory and consistent theory of (Ty(A), CnM, ¬), which is paraconsistent if A has at least two members. (3) Let EFQ := {(bot ⇒ ψ) : ψ ∈ Ty(A)} and CnJ(X) := CnM(X ∪ EFQ). Then (Ty(A), CnJ, ¬) is an explosive consequence system with negation. *Proof.* (1) `cons`: M8.9(3) with ⟦bot⟧ and all ⟦r⟧ empty. (2) `para`: M8.9(3) with ⟦p⟧ := ⟦bot⟧ := {0} and ⟦r⟧ := ∅ for r ∈ A ∖ {p}; then ⟦¬p⟧ ≠ ∅ and ⟦q⟧ = ∅. (3) CnJ is extensive and monotone, as CnM is; CnJ(CnJ(X)) = CnM(CnM(X ∪ EFQ)) = CnJ(X), since EFQ ⊆ CnM(X ∪ EFQ). By T8.7(2) and M8.8(3), ψ ∈ CnM({(bot ⇒ ψ), φ, ¬φ}) ⊆ CnJ({φ, ¬φ}). ∎

```agda
  module Eval (⟦at⟧ : A → Set) (⟦bot⟧ : Set) where
    ⟦_⟧ : Ty → Set
    ⟦ at x ⟧ = ⟦at⟧ x ; ⟦ bot ⟧ = ⟦bot⟧ ; ⟦ φ ⇒ ψ ⟧ = ⟦ φ ⟧ → ⟦ ψ ⟧
    Env : Cx → Set ; Env Γ = ∀ {φ} → φ ∈ Γ → ⟦ φ ⟧
    eval : ∀ {Γ φ} → Γ ⊢ φ → Env Γ → ⟦ φ ⟧
    eval (var x) ρ = ρ x ; eval (app d e) ρ = eval d ρ (eval e ρ)
    eval (lam d) ρ = λ v → eval d λ { here → v ; (there x) → ρ x }
  cons : [] ⊢ bot → ⊥
  cons d = Eval.eval (λ _ → ⊥) ⊥ d λ ()
  para : ∀ {p q} → (q ≡ p → ⊥) → (at p ∷ (at p ⇒ bot) ∷ []) ⊢ at q → ⊥
  para {p} n d = n (Eval.eval (λ x → x ≡ p) ⊤ d λ { here → refl ; (there here) → λ _ → tt
                                                  ; (there (there ())) })
```

**M8.11 (Normal proof terms).** For finite sequences Γ of members of Ty(A), the sets Nf(Γ, φ) of normal terms and Ne(Γ, φ) of neutral terms are the least sets such that: nvar(i) ∈ Ne(Γ, φ) if φ is the i-th member of Γ; napp(m, n) ∈ Ne(Γ, ψ) for m ∈ Ne(Γ, (φ ⇒ ψ)) and n ∈ Nf(Γ, φ); ne(m) ∈ Nf(Γ, φ) for m ∈ Ne(Γ, φ); nlam(n) ∈ Nf(Γ, (φ ⇒ ψ)) for n ∈ Nf((φ, Γ), ψ). (1) There are computable maps nf : NM(Γ, φ) → Nf(Γ, φ) and emb : Nf(Γ, φ) → NM(Γ, φ); hence NM(Γ, φ) ≠ ∅ iff Nf(Γ, φ) ≠ ∅. (2) Subformula property: if, in the generation of n ∈ Nf(Γ, φ) by these clauses, a subterm of n is assigned to Nf(Γ′, φ′) or to Ne(Γ′, φ′), then φ′ and the members of Γ′ are subformulas of φ or of members of Γ.

*Proof.* (1) `nf` evaluates a term in the model `Sem`, whose values at letters and at bot are normal terms, and reads a normal term off the value; `emb` forgets normality. (2) By simultaneous induction: for n ∈ Nf(Γ, φ) the claim; for m ∈ Ne(Γ, ψ), that ψ and all formulas so assigned in m are subformulas of members of Γ. nvar: φ is a member of Γ. napp(m, n): (φ ⇒ ψ) is a subformula of a member of Γ, hence so are φ and ψ, and so is every subformula of φ. ne: the claim for m. nlam(n): the subformulas of ψ and of the members of (φ, Γ) are subformulas of (φ ⇒ ψ) or of members of Γ. ∎ *Metalanguage remark on M8.11.* Source for normal derivations and the subformula property: [Pra65].

```agda
  data Nf (Γ : Cx) : Ty → Set
  data Ne (Γ : Cx) : Ty → Set
  data Nf Γ where
    nlam : ∀ {φ ψ} → Nf (φ ∷ Γ) ψ → Nf Γ (φ ⇒ ψ)
    ne   : ∀ {φ} → Ne Γ φ → Nf Γ φ
  data Ne Γ where
    nvar : ∀ {φ} → φ ∈ Γ → Ne Γ φ
    napp : ∀ {φ ψ} → Ne Γ (φ ⇒ ψ) → Nf Γ φ → Ne Γ ψ
  Rn : Cx → Cx → Set ; Rn Γ Δ = ∀ {φ} → φ ∈ Γ → φ ∈ Δ
  lift : ∀ {Γ Δ ψ} → Rn Γ Δ → Rn (ψ ∷ Γ) (ψ ∷ Δ)
  lift r here = here ; lift r (there x) = there (r x)
  rnf : ∀ {Γ Δ φ} → Rn Γ Δ → Nf Γ φ → Nf Δ φ
  rne : ∀ {Γ Δ φ} → Rn Γ Δ → Ne Γ φ → Ne Δ φ
  rnf r (nlam n) = nlam (rnf (lift r) n) ; rnf r (ne m) = ne (rne r m)
  rne r (nvar x) = nvar (r x) ; rne r (napp m n) = napp (rne r m) (rnf r n)
  Sem : Cx → Ty → Set                                 -- values: normal terms and functions on them
  Sem Γ (at x) = Nf Γ (at x) ; Sem Γ bot = Nf Γ bot
  Sem Γ (φ ⇒ ψ) = ∀ {Δ} → Rn Γ Δ → Sem Δ φ → Sem Δ ψ
  rs : ∀ {Γ Δ} φ → Rn Γ Δ → Sem Γ φ → Sem Δ φ
  rs (at x) r s = rnf r s ; rs bot r s = rnf r s ; rs (φ ⇒ ψ) r s = λ r′ → s (λ x → r′ (r x))
  reflect : ∀ {Γ} φ → Ne Γ φ → Sem Γ φ
  reify : ∀ {Γ} φ → Sem Γ φ → Nf Γ φ
  reflect (at x) m = ne m ; reflect bot m = ne m
  reflect (φ ⇒ ψ) m = λ r s → reflect ψ (napp (rne r m) (reify φ s))
  reify (at x) s = s ; reify bot s = s
  reify (φ ⇒ ψ) s = nlam (reify ψ (s there (reflect φ (nvar here))))
  ev : ∀ {Γ Δ φ} → Γ ⊢ φ → (∀ {ψ} → ψ ∈ Γ → Sem Δ ψ) → Sem Δ φ
  ev (var x) ρ = ρ x ; ev (app d e) ρ = ev d ρ (λ x → x) (ev e ρ)
  ev (lam d) ρ = λ r s → ev d λ { here → s ; (there x) → rs _ r (ρ x) }
  nf  : ∀ {Γ φ} → Γ ⊢ φ → Nf Γ φ ; nf d = reify _ (ev d (λ x → reflect _ (nvar x)))
  emb : ∀ {Γ φ} → Nf Γ φ → Γ ⊢ φ
  emn : ∀ {Γ φ} → Ne Γ φ → Γ ⊢ φ
  emb (nlam n) = lam (emb n) ; emb (ne m) = emn m
  emn (nvar x) = var x ; emn (napp m n) = app (emn m) (emb n)
```

**M8.12 (Finite fragments of minimal logic).** Let F ⊆ Ty(A) be finite and closed under subformulas, Seq(F) the set of the pairs (Δ, χ) with Δ ⊆ F and χ ∈ F, coded as strings, and K(F) the rule set over Seq(F) with the rules ((), (Δ, χ)) for χ ∈ Δ, (((Δ ∪ {φ}, ψ)), (Δ, (φ ⇒ ψ))) and (((Δ, (φ ⇒ ψ)), (Δ, φ)), (Δ, ψ)), for Δ ⊆ F and (φ ⇒ ψ) ∈ F. (1) For Δ ⊆ F and χ ∈ F: χ ∈ CnM(Δ) iff Pf(K(F), ∅, (Δ, χ)) ≠ ∅ iff Pf(K(F), ∅, (Δ, χ)) has an irredundant member, of height ≤ 2^(card(F)) · card(F). (2) (F, X ↦ CnM(X) ∩ F) is a finite consequence system, and {(F, X, χ) : F finite and closed under subformulas, X ⊆ F, χ ∈ CnM(X) ∩ F} is decidable, finite sets being given as in M6.10. (3) Every theory of (Ty(A), CnM) is infinite.

*Proof.* (1) If p ∈ Pf(K(F), ∅, (Δ, χ)), then NM(Γ, χ) ≠ ∅ for every finite sequence Γ with set of members Δ, by induction on p, with var, lam and app for the three kinds of rules; so χ ∈ CnM(Δ) (M8.8(3)). Conversely let χ ∈ CnM(Δ) and let Γ list Δ; Nf(Γ, χ) has a member n (M8.8(3), M8.11(1)). By M8.11(2) and the closure of F, every subterm of n is assigned to some Nf(Γ′, φ′) or Ne(Γ′, φ′) with (Δ′, φ′) ∈ Seq(F), Δ′ being the set of members of Γ′; by induction it yields a member of Pf(K(F), ∅, (Δ′, φ′)): nvar by a rule of the first kind, nlam of the second, napp of the third, ne by the term for m. The last equivalence and the bound: M8.4, with card(Seq(F)) = 2^(card(F)) · card(F).

*Proof (continued).* (2) X ↦ CnM(X) ∩ F is extensive and monotone, and CnM(CnM(X) ∩ F) ⊆ CnM(X) (M8.8(1)). Seq(F) and K(F) are computed from F; apply (1) and M8.4(2). (3) A theory includes CnM(∅), which contains (φ ⇒ φ) for every φ ∈ Ty(A) (T8.7(1)); Ty(A) is infinite. ∎ *Metalanguage remark on M8.12.* Counterparts for (Sent(σ), Cn): M4.10 for (3); M6.10(3) for (2), where the corresponding set is undecidable if σ contains a predicate symbol of rank ≥ 2.

## Verifications and falsifications in finite LP-structures

**D8.13 (Verification and falsification sets).** Let σ be without operation symbols, M an LP-structure with finite domain, s an assignment, and φ ∈ Fm(σ) identity-free. The sets Ver(M, φ, s) and Fal(M, φ, s) are defined by recursion on φ. For atomic φ with x := val(M, φ, s): Ver := {0} if x ∈ {t, b}, Ver := ∅ if x = f; Fal := {0} if x ∈ {f, b}, Fal := ∅ if x = t. Ver(M, ¬φ, s) := Fal(M, φ, s); Fal(M, ¬φ, s) := Ver(M, φ, s). Ver(M, (φ ∧ ψ), s) := Ver(M, φ, s) × Ver(M, ψ, s); Fal(M, (φ ∧ ψ), s) is the disjoint union of Fal(M, φ, s) and Fal(M, ψ, s). Ver(M, ∀vᵢφ, s) is the set of the functions g on the domain with g(a) ∈ Ver(M, φ, s(vᵢ/a)) for every a (D3.2); Fal(M, ∀vᵢφ, s) := {(a, w) : w ∈ Fal(M, φ, s(vᵢ/a))}. For (φ ∨ ψ), ∃vᵢφ, (φ → ψ) and (φ ↔ ψ), Ver and Fal are those of ¬(¬φ ∧ ¬ψ), ¬∀vᵢ¬φ, (¬φ ∨ ψ) and ((φ → ψ) ∧ (ψ → φ)). *Metalanguage remark on D8.13.* Related: constructible falsity, [Nel49]; separate truth and falsity conditions, [Dun76]. Code: `Ver`, `Fal`, for σ = {R, P}; `∨-ver` and `∃-ver` compute Ver of ¬(¬φ ∧ ¬χ) and of ¬∀¬φ: a disjoint union and a set of pairs.

```agda
module Structures where
  Vᵗ Fᵗ : V → Set ; Vᵗ t = ⊤ ; Vᵗ b = ⊤ ; Vᵗ f = ⊥ ; Fᵗ t = ⊥ ; Fᵗ b = ⊤ ; Fᵗ f = ⊤
  Ver Fal : ∀ {m n} → LP m → Fm n → Asg m n → Set
  Ver M (R i j) s = Vᵗ (Rᴹ M (s i) (s j)) ; Ver M (P i) s = Vᵗ (Pᴹ M (s i)) ; Ver M (not φ) s = Fal M φ s
  Ver M (φ and χ) s = Ver M φ s × Ver M χ s ; Ver M (all φ) s = ∀ a → Ver M φ (a ▸ s)
  Fal M (R i j) s = Fᵗ (Rᴹ M (s i) (s j)) ; Fal M (P i) s = Fᵗ (Pᴹ M (s i)) ; Fal M (not φ) s = Ver M φ s
  Fal M (φ and χ) s = Fal M φ s ⊎ Fal M χ s ; Fal M (all φ) s = Σ _ λ a → Fal M φ (a ▸ s)
  ∨-ver : ∀ {m n} (M : LP m) (φ χ : Fm n) s → Ver M (φ or χ) s ≡ (Ver M φ s ⊎ Ver M χ s)
  ∃-ver : ∀ {m n} (M : LP m) (φ : Fm (suc n)) s → Ver M (ex φ) s ≡ (Σ _ λ a → Ver M φ (a ▸ s))
  ∨-ver M φ χ s = refl ; ∃-ver M φ s = refl
```

**M8.14 (Adequacy).** Let σ, M, s and φ be as in D8.13. (1) Ver(M, φ, s) ≠ ∅ iff val(M, φ, s) ∈ {t, b}; Fal(M, φ, s) ≠ ∅ iff val(M, φ, s) ∈ {f, b}. (2) For φ ∈ Sent⁻(σ): φ ∈ ThLP(M) iff Ver(M, φ, s) ≠ ∅; φ, ¬φ ∈ ThLP(M) iff Ver(M, φ, s) ≠ ∅ and Fal(M, φ, s) ≠ ∅. (3) Ver(M, φ, s) and Fal(M, φ, s) are finite, and their members are listed by recursion on φ from the tables of M. *Proof.* (1) Induction on φ by D7.1: the negation of x is in {t, b} iff x ∈ {f, b}, and in {f, b} iff x ∈ {t, b}; a minimum or infimum is in {t, b} iff all its arguments are, and in {f, b} iff one of them is; the formulas in the last clause of D8.13 have the values of those they stand for. For σ = {R, P} and φ built with ¬, ∧, ∀: `adV`, `adF`. (2) By (1) and M7.3(2). (3) Products, disjoint unions and sets of functions on the finite domain preserve finiteness. ∎ *Metalanguage remark on M8.14.* M8.14 formalizes source statement IX (README.md) for LP-structures with finite domain. Code: `nV`, `nF`, `mV`, `mF`, `iV`, `iF→`, `iF←` are the facts on negation, minimum and infimum used in (1).

```agda
  idi : {A : Set} → A ⇔ A ; idi = (λ x → x) , λ x → x
  tr : {A B D : Set} → A ⇔ B → B ⇔ D → A ⇔ D ; tr (g , g′) (h , h′) = (λ x → h (g x)) , λ z → g′ (h′ z)
  nV : ∀ v → Fᵗ v ⇔ Vᵗ (neg v) ; nV t = idi ; nV b = idi ; nV f = idi
  nF : ∀ v → Vᵗ v ⇔ Fᵗ (neg v) ; nF t = idi ; nF b = idi ; nF f = idi
  mV : ∀ v w → (Vᵗ v × Vᵗ w) ⇔ Vᵗ (min v w)
  mV t w = snd , (λ x → tt , x) ; mV f w = fst , λ () ; mV b f = snd , λ ()
  mV b t = (λ _ → tt) , (λ _ → tt , tt) ; mV b b = (λ _ → tt) , (λ _ → tt , tt)
  mF : ∀ v w → (Fᵗ v ⊎ Fᵗ w) ⇔ Fᵗ (min v w)
  mF t w = (λ { (inr x) → x }) , inr ; mF f w = (λ _ → tt) , (λ _ → inl tt)
  mF b t = (λ _ → tt) , (λ _ → inl tt) ; mF b b = (λ _ → tt) , (λ _ → inl tt) ; mF b f = (λ _ → tt) , (λ _ → inl tt)
  iV : ∀ {k} (g : Fin (suc k) → V) → (∀ a → Vᵗ (g a)) ⇔ Vᵗ (inf g)
  iV {zero} g = (λ h → h zero) , (λ { x zero → x })
  iV {suc k} g = (λ h → fst (mV (g zero) _) (h zero , fst (iV _) (λ a → h (suc a))))
    , (λ { x zero → fst (snd (mV (g zero) _) x) ; x (suc a) → snd (iV _) (snd (snd (mV (g zero) _) x)) a })
  iF← : ∀ {k} (g : Fin (suc k) → V) → Fᵗ (inf g) → Σ _ λ a → Fᵗ (g a)
  iF← {zero} g x = zero , x
  iF← {suc k} g x with snd (mF (g zero) _) x
  ... | inl y = zero , y
  ... | inr y = let (a , z) = iF← (λ i → g (suc i)) y in suc a , z
  iF→ : ∀ {k} (g : Fin (suc k) → V) → (Σ _ λ a → Fᵗ (g a)) → Fᵗ (inf g)
  iF→ {zero} g (zero , x) = x
  iF→ {suc k} g (zero , x) = fst (mF (g zero) _) (inl x)
  iF→ {suc k} g (suc a , x) = fst (mF (g zero) _) (inr (iF→ (λ i → g (suc i)) (a , x)))
  adV : ∀ {m n} (M : LP m) (φ : Fm n) s → Ver M φ s ⇔ Vᵗ (val M φ s)
  adF : ∀ {m n} (M : LP m) (φ : Fm n) s → Fal M φ s ⇔ Fᵗ (val M φ s)
  adV M (R i j) s = idi ; adV M (P i) s = idi ; adV M (not φ) s = tr (adF M φ s) (nV _)
  adV M (φ and χ) s = tr ((λ { (x , y) → fst (adV M φ s) x , fst (adV M χ s) y })
                        , (λ { (x , y) → snd (adV M φ s) x , snd (adV M χ s) y })) (mV _ _)
  adV M (all φ) s = tr ((λ h a → fst (adV M φ (a ▸ s)) (h a)) , (λ h a → snd (adV M φ (a ▸ s)) (h a))) (iV _)
  adF M (R i j) s = idi ; adF M (P i) s = idi ; adF M (not φ) s = tr (adV M φ s) (nF _)
  adF M (φ and χ) s = tr ((λ { (inl x) → inl (fst (adF M φ s) x) ; (inr y) → inr (fst (adF M χ s) y) })
                        , (λ { (inl x) → inl (snd (adF M φ s) x) ; (inr y) → inr (snd (adF M χ s) y) })) (mF _ _)
  adF M (all φ) s = tr ((λ { (a , x) → a , fst (adF M φ (a ▸ s)) x }) , (λ { (a , x) → a , snd (adF M φ (a ▸ s)) x }))
                       (iF→ _ , iF← _)
```

**T8.15 (Verifications in J and M•).** Let θ, η, J, M• be as in S7.4 and s the assignment into the domain {0}. (1) Ver(J, (θ ∧ ¬θ), s) has a member. (2) Ver(J, η, s) = ∅. (3) There is no function from Ver(J, (θ ∧ ¬θ), s) to Ver(J, η, s). (4) Ver(M•, φ, s) ≠ ∅ and Fal(M•, φ, s) ≠ ∅ for every φ built with ¬, ∧, ∀. *Proof.* (1) `J-contra`. (2) `J-nontriv`. (3) `J-noexpl`. (4) `M•-ver`, `M•-fal`, from `M•-b` (T7.5) and `adV`, `adF`. ∎

**M8.16 (Explosion in classical structures).** Let σ, M, s be as in D8.13 with M classical (D7.1), and let φ, χ ∈ Fm(σ) be identity-free. (1) Ver(M, φ, s) = ∅ or Fal(M, φ, s) = ∅. (2) Ver(M, (φ ∧ ¬φ), s) = ∅; so the empty function maps Ver(M, (φ ∧ ¬φ), s) into Ver(M, χ, s). *Proof.* (1) val(M, φ, s) ∈ {t, f} (M7.3(3)); M8.14(1). (2) By (1) and D8.13. For σ = {R, P} and φ, χ built with ¬, ∧, ∀: `consistent`, `explode`, where `Cl M` states that no predicate symbol takes the value b in M. ∎

```agda
  J-contra : Ver J (θ and not θ) s₀ ; J-contra = (λ _ → tt) , zero , tt
  J-nontriv : Ver J η s₀ → ⊥ ; J-nontriv h = h zero
  J-noexpl : (Ver J (θ and not θ) s₀ → Ver J η s₀) → ⊥ ; J-noexpl h = J-nontriv (h J-contra)
  M•-ver : ∀ {n} (φ : Fm n) (s : Asg 0 n) → Ver M• φ s
  M•-ver φ s with val M• φ s | M•-b φ s | adV M• φ s
  ... | .b | refl | (_ , g) = g tt
  M•-fal : ∀ {n} (φ : Fm n) (s : Asg 0 n) → Fal M• φ s
  M•-fal φ s with val M• φ s | M•-b φ s | adF M• φ s
  ... | .b | refl | (_ , g) = g tt
  Cl : ∀ {m} → LP m → Set ; Cl M = (∀ x y → Rᴹ M x y ≡ b → ⊥) × (∀ x → Pᴹ M x ≡ b → ⊥)
  vf : ∀ v → (v ≡ b → ⊥) → Vᵗ v → Fᵗ v → ⊥ ; vf b n _ _ = n refl
  consistent : ∀ {m n} (M : LP m) → Cl M → (φ : Fm n) (s : Asg m n) → Ver M φ s → Fal M φ s → ⊥
  consistent M c (R i j) s = vf _ (fst c (s i) (s j)) ; consistent M c (P i) s = vf _ (snd c (s i))
  consistent M c (not φ) s v w = consistent M c φ s w v
  consistent M c (φ and χ) s (v , _) (inl w) = consistent M c φ s v w
  consistent M c (φ and χ) s (_ , v) (inr w) = consistent M c χ s v w
  consistent M c (all φ) s v (a , w) = consistent M c φ (a ▸ s) (v a) w
  explode : ∀ {m n} (M : LP m) → Cl M → (φ χ : Fm n) (s : Asg m n) → Ver M (φ and not φ) s → Ver M χ s
  explode M c φ χ s (v , w) = absurd (consistent M c φ s v w)
```

**C8.17 (Contradictory and inconsistent theories of finite LP-structures).** Let σ, θ, J, M• be as in S7.4, M an LP-structure with finite domain and s an assignment into its domain. (1) ThLP(M) is contradictory iff Ver(M, φ, s) ≠ ∅ and Fal(M, φ, s) ≠ ∅ for some φ ∈ Sent⁻(σ). (2) ThLP(M) is inconsistent iff Ver(M, φ, s) ≠ ∅ for every φ ∈ Sent⁻(σ). (3) If M is classical, ThLP(M) is neither contradictory nor inconsistent; ThLP(J) is contradictory and consistent; ThLP(M•) is contradictory and inconsistent. *Proof.* (1), (2): M7.11(2), M8.14(2), D2.2, D2.1. (3) For classical M, M8.16(1) applied to φ and to θ: Ver(M, θ, s) = ∅ or Ver(M, ¬θ, s) = ∅. For M := J and M := M•, s is the assignment of T8.15: T8.15(1) and D8.13 give Ver(J, θ, s) ≠ ∅ and Fal(J, θ, s) ≠ ∅; T8.15(2) for J. T8.15(4) and M7.9 for M•. ∎
