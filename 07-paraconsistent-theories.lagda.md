# 07 Paraconsistent theories

*Metalanguage remark on this file.* Scope: the consequence systems (Sent⁻(σ), CnLP, ¬) of the logic LP for signatures σ without operation symbols, or the signature named in the block. The S and T blocks concern two one-element LP-structures; their code computes val.

## The logic LP

**D7.1 (LP).** Let σ contain no operation symbols. An LP-structure M consists of a nonempty domain, also denoted M, an element cᴹ ∈ M for each individual constant c, and a function Rᴹ : Mⁿ → {t, b, f} for each predicate symbol R of rank n. The values are ordered linearly by f < b < t; the information order is x ≤i y iff x = y or y = b. For identity-free φ ∈ Fm(σ) and an assignment s of elements of M to variables (extended by s(c) := cᴹ), val(M, φ, s) is defined by: val(M, R(t₁, …, tₙ), s) := Rᴹ(s(t₁), …, s(tₙ)); val(M, ¬φ, s) results from val(M, φ, s) by exchanging t and f and fixing b; (φ ∧ ψ) and (φ ∨ ψ) receive the minimum and the maximum of the values of φ and ψ; (φ → ψ) receives the value of (¬φ ∨ ψ); (φ ↔ ψ) receives the value of ((φ → ψ) ∧ (ψ → φ)); ∀vᵢφ and ∃vᵢφ receive the infimum and the supremum of val(M, φ, s′) over all s′ that differ from s at most at vᵢ. The designated values are t and b. ThLP(M) := {φ ∈ Sent⁻(σ) : val(M, φ, s) ∈ {t, b} for every assignment s}. For X ∪ {φ} ⊆ Sent⁻(σ), X ⊨LP φ iff φ ∈ ThLP(M) for every LP-structure M with X ⊆ ThLP(M); CnLP(X) := {φ ∈ Sent⁻(σ) : X ⊨LP φ}; in (Sent⁻(σ), CnLP, ¬), ¬ maps φ to ¬φ, and (Sent⁻(σ), CnLP) carries τ₀ by formation of formulas (D2.15). A σ-structure A is identified with the LP-structure with the same domain and constants and Rᴬ(ā) := t if A satisfies R at ā, Rᴬ(ā) := f otherwise; such LP-structures are called classical. *Metalanguage remark on D7.1.* Source: [Pri79].

**L7.2 (Monotonicity).** Let M, N be LP-structures with the same domain and the same constants such that Rᴺ(ā) ≤i Rᴹ(ā) for every predicate symbol R and every tuple ā. Then val(N, φ, s) ≤i val(M, φ, s) for every identity-free φ and every s.

*Proof.* Induction on φ; the atomic case is the hypothesis. It suffices that negation, min, max, inf and sup over nonempty families are ≤i-monotone. Negation: if x ≤i y and x ≠ y then y = b and its negation is b. Inf: let xⱼ ≤i yⱼ for all j in a nonempty index set; if xⱼ = yⱼ for all j the infima agree; if some yⱼ = f then xⱼ = f and both infima are f; otherwise every yⱼ ∈ {t, b} and some yⱼ ≠ xⱼ, so yⱼ = b and the infimum of the yⱼ is b. Min is the case of two indices; sup and max follow by the dual argument with t in place of f. ∎

**M7.3 (LP and classical logic).** Let σ contain no operation symbols. (1) (Sent⁻(σ), CnLP, ¬) is a consequence system with negation. (2) For identity-free φ ∈ Fm(σ; V), val(M, φ, s) depends only on the domain, on the values of s at the members of V, and on the interpretations of the symbols of σ occurring in φ; for φ ∈ Sent⁻(σ) it does not depend on s and is denoted by val(M, φ), so that ThLP(M) = {φ ∈ Sent⁻(σ) : val(M, φ) ∈ {t, b}}. (3) For a classical A, val(A, φ, s) ∈ {t, f}, and val(A, φ, s) = t iff A ⊨ φ[s]. (4) For φ ∈ Sent⁻(σ): ∅ ⊨LP φ iff φ ∈ Λ(σ).

*Proof.* (1) Sent⁻(σ) is decidable (M4.2) and φ ↦ ¬φ is computable; X ⊆ CnLP(X) and monotonicity hold by definition; every M with X ⊆ ThLP(M) has CnLP(X) ⊆ ThLP(M), whence idempotence. (2) Induction along D3.1; for ∀vᵢφ and ∃vᵢφ with φ ∈ Fm(σ; V ∪ {vᵢ}), assignments s₁, s₂ agreeing on V give families of variants s₁′, s₂′ that correspond by agreement on V ∪ {vᵢ}. The case V = ∅ gives the claim on sentences. (3) Induction on φ; on {t, f} with f < t the clauses of D7.1 are the classical truth conditions. (4) Let φ ∈ Λ(σ) and M be an LP-structure; let N result from M by replacing every value b of every Rᴹ by t. N is classical and Rᴺ(ā) ≤i Rᴹ(ā), so t = val(N, φ) ≤i val(M, φ) by (3) and L7.2; hence val(M, φ) ∈ {t, b}. Conversely, if ∅ ⊨LP φ then val(A, φ) = t for every classical A by (3), so A ⊨ φ, and φ ∈ Λ(σ) by D3.6. ∎

## Two one-element LP-structures

**S7.4 (The LP-structures J and M•).** Let σ := {R, P} with R a binary and P a unary predicate symbol, θ := ∀v₀P(v₀) and η := ∀v₀¬R(v₀, v₀). J and M• are the LP-structures with domain {0} in which R takes the value t in J and b in M•, and P takes the value b in both. *Metalanguage remark on S7.4.* Code: `Fm n` consists of the formulas over {R, P} built with ¬, ∧, ∀ whose free variables are among n de Bruijn indices; `or` and `ex` abbreviate ¬(¬φ ∧ ¬χ) and ¬∀¬φ, which have the values of (φ ∨ χ) and ∃v₀φ (D7.1); `LP m` has the domain {0, …, m}; `val` is val.

```agda
{-# OPTIONS --safe #-}
module 07-paraconsistent-theories where
open import 01-languages public
data V : Set where t b f : V
neg : V → V ; neg t = f ; neg b = b ; neg f = t
min : V → V → V ; min t y = y ; min f y = f ; min b t = b ; min b y = y
data Fin : Nat → Set where zero : ∀ {n} → Fin (suc n) ; suc : ∀ {n} → Fin n → Fin (suc n)
data Fm (n : Nat) : Set where
  R     : Fin n → Fin n → Fm n
  P     : Fin n → Fm n
  not   : Fm n → Fm n
  _and_ : Fm n → Fm n → Fm n
  all   : Fm (suc n) → Fm n
_or_ : ∀ {n} → Fm n → Fm n → Fm n ; φ or χ = not (not φ and not χ)
ex : ∀ {n} → Fm (suc n) → Fm n ; ex φ = not (all (not φ))
record LP (m : Nat) : Set where            -- an LP-structure with domain Fin (suc m)
  field Rᴹ : Fin (suc m) → Fin (suc m) → V ; Pᴹ : Fin (suc m) → V
open LP public
Asg : Nat → Nat → Set ; Asg m n = Fin n → Fin (suc m)
_▸_ : ∀ {m n} → Fin (suc m) → Asg m n → Asg m (suc n)      -- the new value goes to index zero
(a ▸ s) zero = a ; (a ▸ s) (suc i) = s i
inf : ∀ {k} → (Fin (suc k) → V) → V                         -- iterated min over Fin (suc k)
inf {zero} g = g zero ; inf {suc k} g = min (g zero) (inf λ i → g (suc i))
val : ∀ {m n} → LP m → Fm n → Asg m n → V
val M (R i j) s = Rᴹ M (s i) (s j) ; val M (P i) s = Pᴹ M (s i) ; val M (not φ) s = neg (val M φ s)
val M (φ and χ) s = min (val M φ s) (val M χ s) ; val M (all φ) s = inf (λ a → val M φ (a ▸ s))
J M• : LP 0                      -- one element; J: R ↦ t, P ↦ b; M•: R ↦ b, P ↦ b
J = record { Rᴹ = λ _ _ → t ; Pᴹ = λ _ → b } ; M• = record { Rᴹ = λ _ _ → b ; Pᴹ = λ _ → b }
θ η : Fm 0 ; θ = all (P zero) ; η = all (not (R zero zero))
s₀ : Asg 0 0 ; s₀ ()
```

**T7.5 (Values in J and M•).** val(J, θ) = b, val(J, ¬θ) = b, val(J, (θ ∧ ¬θ)) = b and val(J, η) = f; hence θ, ¬θ, (θ ∧ ¬θ) ∈ ThLP(J) and η ∉ ThLP(J). For every identity-free φ ∈ Fm(σ) built with ¬, ∧, ∀ and every assignment s: val(M•, φ, s) = b. *Proof.* `T-θ`, `T-¬θ`, `T-θ¬θ` and `T-η` hold by evaluation of `val`; `M•-b` is proved by induction on φ. ∎

```agda
T-θ : val J θ s₀ ≡ b ; T-θ = refl ; T-¬θ : val J (not θ) s₀ ≡ b ; T-¬θ = refl
T-θ¬θ : val J (θ and not θ) s₀ ≡ b ; T-θ¬θ = refl ; T-η : val J η s₀ ≡ f ; T-η = refl
M•-b : ∀ {n} (φ : Fm n) (s : Asg 0 n) → val M• φ s ≡ b
M•-b (R i j) s = refl ; M•-b (P i) s = refl ; M•-b (all φ) s = M•-b φ (zero ▸ s)
M•-b (not φ) s rewrite M•-b φ s = refl
M•-b (φ and χ) s rewrite M•-b φ s | M•-b χ s = refl
```

## Contradictory theories

**X7.6 (Undecidable contradictory theory).** Let σ = {R, P} and θ be as in S7.4, and Ξ := CnLP({(θ ∧ ¬θ)}). Then Ξ is a contradictory, consistent and undecidable theory of (Sent⁻(σ), CnLP), and for every φ ∈ Sent⁻(σ) in which P does not occur: φ ∈ Ξ iff φ ∈ Λ(σ).

*Proof.* Ξ is a theory by M7.3(1). If val(M, (θ ∧ ¬θ)) ∈ {t, b} then both val(M, θ) and its negation are designated; hence θ, ¬θ ∈ Ξ, and Ξ is contradictory. Let φ be P-free. If φ ∈ Λ(σ) then ∅ ⊨LP φ by M7.3(4), so φ ∈ Ξ. If φ ∉ Λ(σ), take by D3.6 a σ-structure A with A ⊭ φ and let M agree with A except that Pᴹ is constantly b; then val(M, θ) = b, so val(M, (θ ∧ ¬θ)) = b, while val(M, φ) = val(A, φ) = f by M7.3(2), (3); so φ ∉ Ξ. Taking φ := ∃v₀R(v₀, v₀) ∉ Λ(σ) gives Ξ ≠ Sent⁻(σ), so Ξ is consistent (D2.1). By the equivalence just proved and M4.4, Ξ ∩ Sent⁻({R}) = Λ(σ) ∩ Sent⁻({R}) = Λ({R}) ∩ Sent⁻({R}), which is undecidable by M4.5(1); since Sent⁻({R}) is decidable (M4.2), Ξ is undecidable. ∎

**C7.7 (LP is paraconsistent and non-classical).** Let σ, θ, η and J be as in S7.4 and Ξ as in X7.6. (1) (Sent⁻(σ), CnLP, ¬) is paraconsistent: η ∉ CnLP({θ, ¬θ}). (2) Its theories Ξ and ThLP(J) are contradictory and consistent, and Ξ is undecidable. (3) (Sent⁻(σ), CnLP) is language-non-classical and consequence-non-classical. *Proof.* (1) {θ, ¬θ} ⊆ ThLP(J) and η ∉ ThLP(J) (T7.5, D7.1). (2) X7.6; ThLP(J) is a theory, since J designates every member of ThLP(J) (D7.1), and it contains θ and ¬θ and not η (T7.5). (3) λ₀ ∈ Sent(σ′) ∖ Sent⁻(σ) for every signature σ′. X := {(θ ∧ ¬θ)} has no model, so Cn(X) ∩ Sent⁻(σ) = Sent⁻(σ) by D3.6, whereas CnLP(X) = Ξ ≠ Sent⁻(σ) by X7.6. ∎ *Metalanguage remark on C7.7.* C7.7(2) formalizes source statement VIII (README.md). It and M4.6 are statements about different classes of systems: in standard formalization every contradictory theory is inconsistent; in LP some contradictory theories are consistent.

**M7.8 (A non-reducible contradictory theory of LP).** Let σ = {R, P}, θ and Ξ be as in X7.6, and αₙ := ∃v₀ … ∃vₙ of the conjunction of the R(vᵢ, vᵢ₊₁), i < n, for n ≥ 1. Then Ξ = CnLP({θ, ¬θ}); Ξ is contradictory, consistent and essentially infinite (c); no h-reduction of Ξ exists for any type containing ¬ and ∨ that Sent⁻(σ) carries by formation; Ξ is not t-reducible. Hence (Sent⁻(σ), CnLP, ¬), taken with τ₀, does not have reducible contradictions (r) for any r ∈ {c, h, eh, t}.

*Proof.* An LP-structure designates (θ ∧ ¬θ) iff it designates θ and ¬θ (D7.1), so the two premise sets have the same LP-models. With S₀ the set of P-free members of Sent⁻(σ), X7.6 and M7.3(4) give Ξ ∩ S₀ = Λ(σ) ∩ S₀ = CnLP(∅) ∩ S₀, undecidable since Sent⁻({R}) ⊆ S₀ (proof of X7.6); apply M2.24; Ξ is consistent by X7.6. Let ρ map Sent⁻(σ) into a finite S′ and reduce Ξ to F. Then ρ(αₙ) = ρ(αₘ) for some 1 ≤ n < m. Let A be the σ-structure with domain {0, …, n}, R interpreted by {(i, i + 1) : i < n} and P arbitrary; A ⊨ αₙ, and A ⊭ αₘ since a sequence a₀, …, aₘ with (aᵢ, aᵢ₊₁) ∈ Rᴬ increases strictly and so has at most n + 1 members.

*Proof (continued).* h: if ρ is an h-reduction, ρ((¬αₙ ∨ αₘ)) = ¬ρ(αₙ) ∨ ρ(αₘ) = ¬ρ(αₘ) ∨ ρ(αₘ) = ρ((¬αₘ ∨ αₘ)) ∈ F, as (¬αₘ ∨ αₘ) is P-free and in Λ(σ), hence in Ξ (X7.6); so (¬αₙ ∨ αₘ) ∈ Ξ, but it is P-free and false in A, so not in Λ(σ), contradicting X7.6.

*Proof (continued).* t: if ρ is a t-reduction, ρ(αₘ) = ρ(αₙ) ∈ C′(F ∪ {ρ(αₙ)}), so αₘ ∈ CnLP(Ξ ∪ {αₙ}). Let M agree with A except that P is constantly b. Then val(M, (θ ∧ ¬θ)) = b, so Ξ ⊆ ThLP(M), and by M7.3(2), (3) val(M, αₙ) = t and val(M, αₘ) = f; a contradiction. Ξ is infinite, and it is not r-reducible for r = c by M2.24, for r ∈ {h, eh} by the h-part with τ₀ ⊇ {¬, ∨}, and for r = t. ∎

## Finite LP-structures

**M7.9 (One-point model).** Let σ be without operation symbols and M• the LP-structure with one element in which every predicate symbol takes the value b (S7.4 for σ = {R, P}). Then ThLP(M•) = Sent⁻(σ), so the inconsistent theory of (Sent⁻(σ), CnLP) is the theory of a one-element LP-structure. *Proof.* By induction on φ, val(M•, φ, s) = b: atomic values are b; negation fixes b; min, max, inf and sup of families of values b over nonempty index sets are b. ∎ *Metalanguage remark on M7.9.* Counterpart in standard formalization: the inconsistent theory Inc(σ) has no model (M4.6).

**L7.10 (Collapse).** Let σ be without operation symbols, M an LP-structure and ∼ an equivalence relation on its domain. M/∼ has the set of classes [a] as domain, interprets each constant c by [cᴹ], and gives R at ([a₁], …, [aₙ]) the value t if Rᴹ takes the value t at all (a′₁, …, a′ₙ) with a′ᵢ ∼ aᵢ, the value f if Rᴹ takes the value f at all of them, and b otherwise. For an assignment s, (s/∼)(v) := [s(v)]. Then val(M, φ, s) ≤i val(M/∼, φ, s/∼) for all identity-free φ and all s; hence ThLP(M) ⊆ ThLP(M/∼). *Metalanguage remark on L7.10.* Sources for collapsing constructions: [Dun79], [Pri91], [Pri97]; for relevant arithmetic: [MM84].

*Proof.* Induction on φ. Atomic: if the value in M/∼ is t or f, then Rᴹ has that value at the tuple of values of s; otherwise it is b, and x ≤i b for every x. Negation, min and max are ≤i-monotone (proof of L7.2). Quantifiers: (s(vᵢ/a))/∼ = (s/∼)(vᵢ/[a]), so by induction val(M, φ, s(vᵢ/a)) ≤i val(M/∼, φ, (s/∼)(vᵢ/[a])) for every a in the domain of M; the family on the right, indexed by a, has the same set of members as the family indexed by the classes; inf and sup over nonempty families are ≤i-monotone (proof of L7.2). For sentences, if x ≤i y and x is designated, then y = x or y = b, so y is designated. ∎

**M7.11 (Theories of LP-structures).** Let σ be without operation symbols, t, b, f being strings of length 1, and let ({t, b, f}, C₃) carry τ₀ by the tables of D7.1, with C₃(X) := {t, b} for X ⊆ {t, b} and C₃(X) := {t, b, f} otherwise. (1) ({t, b, f}, C₃) is a finite consequence system with the theories {t, b} and {t, b, f}. (2) For every LP-structure M, ThLP(M) is a theory of (Sent⁻(σ), CnLP), and φ ↦ val(M, φ) is an h-reduction of ThLP(M) to {t, b}. (3) If σ and M are finite, ThLP(M) is decidable and eh-reducible. (4) If σ is finite, then for every LP-structure M and every equivalence relation ∼ of finite index on its domain, ThLP(M/∼) is an eh-reducible theory including ThLP(M).

*Proof.* (1) C₃ is extensive, monotone and idempotent by cases; C₃(∅) = {t, b}. (2) CnLP(ThLP(M)) ⊆ ThLP(M) by D7.1, since M designates every member of ThLP(M). φ ↦ val(M, φ) commutes with τ₀ by D7.1, and its preimage of {t, b} is ThLP(M) (M7.3(2)). (3) val(M, φ) is computed by recursion on φ, quantifiers ranging over the finite domain; so the map of (2) is computable. (4) M/∼ is finite; L7.10 and (3). ∎

## Reducibility of LP-theories

**D7.12 (Classical translation).** Let σ be without operation symbols. σ± consists of the individual constants of σ and, for each predicate symbol R ∈ σ of rank n, two predicate symbols R⁺, R⁻ of rank n. For identity-free φ ∈ Fm(σ), φ⁺, φ⁻ ∈ Fm(σ±) are defined by: R(t₁, …, tₙ)⁺ := R⁺(t₁, …, tₙ), R(t₁, …, tₙ)⁻ := R⁻(t₁, …, tₙ); (¬φ)⁺ := φ⁻, (¬φ)⁻ := φ⁺; (φ ∧ ψ)⁺ := (φ⁺ ∧ ψ⁺), (φ ∧ ψ)⁻ := (φ⁻ ∨ ψ⁻); (φ ∨ ψ)⁺ := (φ⁺ ∨ ψ⁺), (φ ∨ ψ)⁻ := (φ⁻ ∧ ψ⁻); (φ → ψ)⁺ := (φ⁻ ∨ ψ⁺), (φ → ψ)⁻ := (φ⁺ ∧ ψ⁻); (φ ↔ ψ)⁺ := ((φ⁻ ∨ ψ⁺) ∧ (ψ⁻ ∨ φ⁺)), (φ ↔ ψ)⁻ := ((φ⁺ ∧ ψ⁻) ∨ (ψ⁺ ∧ φ⁻)); (∀vᵢφ)⁺ := ∀vᵢφ⁺, (∀vᵢφ)⁻ := ∃vᵢφ⁻; (∃vᵢφ)⁺ := ∃vᵢφ⁺, (∃vᵢφ)⁻ := ∀vᵢφ⁻. For an LP-structure M, M± is the σ±-structure with the domain and the constants of M in which R⁺ holds at ā iff Rᴹ(ā) ∈ {t, b}, and R⁻ holds at ā iff Rᴹ(ā) ∈ {f, b}. For R of rank n, Ex(R) := ∀v₀ … ∀vₙ₋₁(R⁺(v₀, …, vₙ₋₁) ∨ R⁻(v₀, …, vₙ₋₁)).

**M7.13 (Reducibility in LP).** Let σ be without operation symbols and Y a theory of (Sent⁻(σ), CnLP). (1) For every LP-structure M, identity-free φ ∈ Fm(σ) and assignment s: val(M, φ, s) ∈ {t, b} iff M± ⊨ φ⁺[s], and val(M, φ, s) ∈ {f, b} iff M± ⊨ φ⁻[s]; the structures M± are exactly the σ±-structures satisfying Ex(R) for every predicate symbol R ∈ σ. (2) Y is h-reducible iff Y = ThLP(M₁) ∩ … ∩ ThLP(Mₖ) for some k ≥ 1 and LP-structures M₁, …, Mₖ. (3) Y is t-reducible iff only finitely many sets of the form ThLP(M) include Y; every t-reducible Y is h-reducible. (4) For σ = {R, P}, θ and J as in S7.4, ThLP(J) is contradictory, consistent, eh-reducible and not t-reducible. (5) If every predicate symbol of σ has rank ≤ q and X ⊆ ThLP(M) ≠ Sent⁻(σ), then X ⊆ ThLP(N) ≠ Sent⁻(σ) for some LP-structure N with at most q + 1 elements.

*Proof.* (1) Induction on φ by D7.1 and D3.2: the negation of x lies in {t, b} iff x ∈ {f, b}, and in {f, b} iff x ∈ {t, b}; a minimum or infimum lies in {t, b} iff all its arguments do, and in {f, b} iff some argument does; dually for maximum and supremum. Every M± satisfies every Ex(R); a σ±-structure B satisfying every Ex(R) is M± for the LP-structure M with the domain and the constants of B and Rᴹ(ā) := b if R⁺ and R⁻ hold at ā in B, t if only R⁺ holds, f if only R⁻ holds.

*Proof (continued).* (2) (⇐) Let S′ be the set of strings of length k over {t, b, f}, carrying τ₀ coordinatewise by the tables of D7.1, F the set of members of S′ in which f does not occur, C′(W) := F for W ⊆ F and C′(W) := S′ otherwise. As in M7.11(1), (S′, C′) is a finite consequence system with the theory F; the map ρ sending φ to the string val(M₁, φ) … val(Mₖ, φ) commutes with τ₀ (D7.1), and ρ⁻¹[F] = Y.

*Proof (continued).* (⇒) Let ρ be an h-reduction of Y to F in (S′, C′) and U := ρ[Sent⁻(σ)] ∖ F. If U = ∅ then Y = Sent⁻(σ) = ThLP(M•) (M7.9). Let u ∈ U, j ≥ 1 and ρ(ψ₁) = … = ρ(ψⱼ) = u; let δ be the disjunction of ψ₁, …, ψⱼ in a fixed bracketing and δ′ result from δ by replacing every ψᵢ by ψ₁. Then ρ(δ) = ρ(δ′), ρ commuting with ∨. Every M has val(M, δ′) = val(M, ψ₁), so δ′ ∈ Y iff ψ₁ ∈ Y, Y being a theory; ψ₁ ∉ Y since u ∉ F; hence ρ(δ′) ∉ F and δ ∉ Y = CnLP(Y). So some M with Y ⊆ ThLP(M) has val(M, δ) = f, hence val(M, ψᵢ) = f for all i ≤ j, and by (1) M± is a model of every φ⁺ with φ ∈ Y, of every Ex(R) and of the negation of every ψᵢ⁺. Let Γ(u) consist of the φ⁺ with φ ∈ Y, the Ex(R) with R ∈ σ a predicate symbol, and the negations of the ψ⁺ with ρ(ψ) = u. Every finite subset of Γ(u) is included in a set of sentences shown above to have a model M±; so Γ(u) has a model (C4.8, D3.6), which by (1) is M(u)± for an LP-structure M(u) with Y ⊆ ThLP(M(u)) and ψ ∉ ThLP(M(u)) whenever ρ(ψ) = u. Hence Y is the intersection of the ThLP(M(u)), u ∈ U.

*Proof (continued).* (3) (⇒) Let ρ be a t-reduction of Y to F in (S′, C′) and Y ⊆ ThLP(M). If ψ ∈ ThLP(M) and ρ(φ) = ρ(ψ), then ρ(φ) ∈ C′(F ∪ {ρ(ψ)}), so φ ∈ CnLP(Y ∪ {ψ}) ⊆ ThLP(M) (D7.1). Hence ThLP(M) = ρ⁻¹[ρ[ThLP(M)]], and at most 2^(card(S′)) sets of the form ThLP(M) include Y.

*Proof (continued).* (⇐) Let Z₁, …, Zₖ be the sets of the form ThLP(M) that include Y; k ≥ 1 by M7.9, and Y = CnLP(Y) = Z₁ ∩ … ∩ Zₖ by D7.1; so Y is h-reducible by (2). Let S′ := P({1, …, k}), identified with a set of strings by a fixed injective coding, ρ(φ) := {i : φ ∈ Zᵢ}, F := {{1, …, k}}, and C′(W) := {u ∈ S′ : ⋂W ⊆ u} for W ⊆ S′, with ⋂∅ := {1, …, k}. C′ is extensive and monotone, and idempotent since ⋂C′(W) = ⋂W; C′(F) = F and ρ⁻¹[F] = Y. For X ⊆ Sent⁻(σ) and φ ∈ Sent⁻(σ): φ ∈ CnLP(Y ∪ X) iff φ ∈ Zᵢ for every i with X ⊆ Zᵢ (D7.1) iff ⋂ρ[X] ⊆ ρ(φ) iff ρ(φ) ∈ C′(F ∪ ρ[X]).

*Proof (continued).* (4) By T7.5, θ, ¬θ ∈ ThLP(J) and η ∉ ThLP(J), so ThLP(J) is contradictory and consistent (D2.2, D2.1); ThLP(J) is eh-reducible by M7.11(3). By induction on φ there is c(φ) ∈ {t, b, f} such that val(N, φ, s) = c(φ) for every s and every LP-structure N in which R is constantly t and P constantly b (the atomic values are t and b; infima and suprema of constant families). For n ≥ 1 let βₙ := ∃v₀ … ∃vₙ of the conjunction of the ¬R(vᵢ, vᵢ₊₁), i < n; let N(n) have the domain {0, …, n}, P constantly b, and R of value b at the pairs (i, i + 1), i < n, and of value t elsewhere; let N′(n) result from N(n) by making R constantly t. For φ ∈ ThLP(J): c(φ) = val(J, φ) ∈ {t, b} and c(φ) = val(N′(n), φ) ≤i val(N(n), φ) (L7.2), so φ ∈ ThLP(N(n)). In N(n) the value of ¬R(vᵢ, vᵢ₊₁) under s is b if s(vᵢ₊₁) = s(vᵢ) + 1, and f otherwise; so val(N(n), βₙ) = b, and val(N(n), βₘ) = f for m > n, no a₀, …, aₘ ≤ n satisfying aᵢ₊₁ = aᵢ + 1 for all i < m. So the sets ThLP(N(n)), n ≥ 1, include ThLP(J) and are pairwise distinct; apply (3).

*Proof (continued).* (5) If every predicate symbol is constantly b in M, then val(M, φ, s) = b for all φ and s (induction as in M7.9), so ThLP(M) = Sent⁻(σ). Otherwise Rᴹ(a₁, …, aₙ) ∈ {t, f} for some R of rank n and a₁, …, aₙ; let a ∼ a′ iff a = a′ or a, a′ ∉ {a₁, …, aₙ}, and N := M/∼. N has at most n + 1 ≤ q + 1 elements; X ⊆ ThLP(M) ⊆ ThLP(N) (L7.10); the classes of a₁, …, aₙ are singletons, so R takes the value Rᴹ(a₁, …, aₙ) at ([a₁], …, [aₙ]) in N; hence ∀v₀ … ∀vₙ₋₁R(v₀, …, vₙ₋₁) or ∀v₀ … ∀vₙ₋₁¬R(v₀, …, vₙ₋₁) has the value f in N. ∎
