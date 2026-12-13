# 04 Infinitude of classical theories

*Metalanguage remark.* Depends on: 01-preliminaries.md, 02-finite-languages.md, 03-inconsistent-theories.md.

## Infinitude

**P4.1 (Identity sentences).** For every σ the sentences λₙ (n ∈ ℕ) are pairwise distinct members of Λ(σ); hence Sent(σ) and Λ(σ) are infinite. *Proof.* λₙ and λₘ differ in the variable symbol for n ≠ m. Every σ-structure satisfies λₙ, = denoting identity; λₙ ∈ Λ(σ) by D1.6. ∎

**T4.2 (Source statement III).** For every theory T = (σ, Θ) in standard formalization, Λ(σ) ⊆ Θ and Θ is infinite. No finite language is the sentence set of a theory in standard formalization. *Proof.* Λ(σ) ⊆ Θ by P1.13(2); Λ(σ) is infinite by P4.1. ∎

**P4.3 (Independent sources).** For every σ and n ∈ ℕ let βₙ be defined by β₀ := ⊤ and βₙ₊₁ := (βₙ ∧ ⊤), and let γₙ be ⊤ preceded by n occurrences of ∀v₀. Each of the families (V) λₙ, (N) ¬²ⁿ⊤, (B) βₙ, (Q) γₙ (n ∈ ℕ) consists of pairwise distinct members of Λ(σ); the members of (N), (B), (Q) contain no variable other than v₀ and no symbol of σ. *Proof.* (V) by P4.1. In (N), (B), (Q) the lengths strictly increase with n. ⊤ ∈ Λ(σ), and the members of (N), (B), (Q) are satisfied in every σ-structure since ¬¬, conjunction with a valid sentence, and vacuous quantification over a nonempty domain preserve satisfaction in every structure; they belong to Sent(σ) by D1.4 and P1.13(1). ∎

## Bounded fragments

**D4.4 (Bounded fragments).** For k ∈ ℕ let V(k) := {vᵢ : i < k}; V(∞) is the set of all variables. For k ∈ ℕ ∪ {∞}: Tm(σ; k, 0) := V(k) ∪ {individual constants of σ}; Tm(σ; k, t + 1) := Tm(σ; k, t) ∪ {f(s₁, …, sₙ) : f an operation symbol of rank n, s₁, …, sₙ ∈ Tm(σ; k, t)}; Tm(σ; k, ∞) := the union of Tm(σ; k, t) over t ∈ ℕ. For k, t ∈ ℕ ∪ {∞}: Fm(σ; k, 0, t) is the set of atomic formulas R(s₁, …, sₙ) and (s₁ = s₂) with all sᵢ ∈ Tm(σ; k, t); Fm(σ; k, d + 1, t) := Fm(σ; k, d, t) ∪ {¬φ, (φ ∘ ψ), ∀vᵢφ, ∃vᵢφ : φ, ψ ∈ Fm(σ; k, d, t), ∘ ∈ {∧, ∨, →, ↔}, vᵢ ∈ V(k)}; Fm(σ; k, ∞, t) := the union of Fm(σ; k, d, t) over d ∈ ℕ. Sent(σ; k, d, t) := Fm(σ; k, d, t) ∩ Sent(σ).

**L4.5 (Finiteness).** (1) Fm(σ; k, d, t) ⊆ Fm(σ; k′, d′, t′) whenever k ≤ k′, d ≤ d′, t ≤ t′ in ℕ ∪ {∞}. (2) If σ is finite and k, d, t ∈ ℕ, then Tm(σ; k, t) and Fm(σ; k, d, t) are finite. *Proof.* (1) Each stage of D4.4 contains the preceding one, and the generating sets grow with k and t; induction on t, then on d. (2) Induction on t: V(k) and the set of individual constants are finite, and Tm(σ; k, t + 1) adds the values of finitely many operation symbols on finitely many tuples. Induction on d: Fm(σ; k, 0, t) is finite since σ and Tm(σ; k, t) are, and Fm(σ; k, d + 1, t) adds finitely many formulas formed from Fm(σ; k, d, t) by finitely many connectives, quantifiers and variables vᵢ with i < k. ∎

**P4.6 (Sharpness).** Let k, d, t ∈ ℕ ∪ {∞}. Sent(σ; k, d, t) ∩ Λ(σ) is infinite in each of the following cases, witnessed by the listed pairwise distinct sentences (j, n ∈ ℕ): (a) σ has infinitely many individual constants cⱼ: (cⱼ = cⱼ); (b) σ has infinitely many operation symbols fⱼ, and k, d, t ≥ 1: ∀v₀(fⱼ(v₀, …, v₀) = fⱼ(v₀, …, v₀)); (c) σ has infinitely many predicate symbols Rⱼ, k ≥ 1 and d ≥ 2: ∀v₀(Rⱼ(v₀, …, v₀) → Rⱼ(v₀, …, v₀)); (d) k = ∞ and d ≥ 1: λₙ; (e) d = ∞ and k ≥ 1: ¬²ⁿ⊤; (f) d = ∞ and σ has an individual constant c: ¬²ⁿ(c = c); (g) t = ∞, σ has an operation symbol f, and k, d ≥ 1: ∀v₀(sₙ = sₙ) with s₀ := v₀ and sₙ₊₁ := f(sₙ, …, sₙ); (h) t = ∞ and σ has an operation symbol f and an individual constant c: (sₙ = sₙ) with s₀ := c and sₙ₊₁ := f(sₙ, …, sₙ). If σ is infinite, k ≥ 1, d ≥ 2 and t ≥ 1, then (a), (b) or (c) applies.

*Proof.* Membership by D4.4 and L4.5(1): (a) ∈ Sent(σ; 0, 0, 0); (b) ∈ Sent(σ; 1, 1, 1); (c) ∈ Sent(σ; 1, 2, 0); (d) λₙ ∈ Sent(σ; ∞, 1, 0); (e) ¬²ⁿ⊤ ∈ Sent(σ; 1, 2n + 1, 0); (f) ¬²ⁿ(c = c) ∈ Sent(σ; 0, 2n, 0); (g) sₙ ∈ Tm(σ; 1, n), so ∀v₀(sₙ = sₙ) ∈ Sent(σ; 1, 1, n); (h) (sₙ = sₙ) ∈ Sent(σ; 0, 0, n). Validity: (a), (b), (d), (g), (h) by = denoting identity; (c) by the truth table of →; (e), (f) since ¬¬ preserves satisfaction. Distinctness: distinct symbols in (a) to (c), distinct variables in (d), strictly increasing lengths in (e) to (h). An infinite σ has infinitely many symbols of one of the three kinds. ∎

## Abstract obstruction and finite models

**P4.7 (Double negation).** Let ¬ ∈ Σ and let (S, C) be a consequence system with S ⊆ Σ∗ such that ¬¬φ ∈ S and ¬¬φ ∈ C({φ}) for every φ ∈ S. Then every nonempty theory of (S, C) is infinite. *Proof.* Let X be a theory and φ ∈ X. By induction on n, ¬²ⁿφ ∈ X: the hypothesis applied to ¬²ⁿφ ∈ X ⊆ S gives ¬²⁽ⁿ⁺¹⁾φ ∈ C({¬²ⁿφ}) ⊆ C(X) = X. The ¬²ⁿφ have pairwise distinct lengths. ∎

**C4.8 (Necessary conditions).** If a consequence system (S, C) with S ⊆ Σ∗ and ¬ ∈ Σ has a nonempty finite theory, then ¬¬φ ∉ S for some φ ∈ S, or ¬¬φ ∈ S ∖ C({φ}) for some φ ∈ S. *Proof.* Contraposition of P4.7. ∎

**P4.9 (Finite Boolean consequence).** Let A be a finite Boolean algebra whose elements are strings over Σ, and let n(x) := −x and c(x, y) := −x ∨ y. Then (A, Fg) is a finite consequence system, every theory of (A, Fg) is finite, and for all X ⊆ A and x, y ∈ A: (1) card(A) ≤ ℵ₀; (2) X ⊆ Fg(X) ⊆ A; (3) Fg(Fg(X)) = Fg(X); (4) Fg(X) = ⋃{Fg(Y) : Y ⊆ X finite}; (5) Fg({z}) = A for some z ∈ A; (6) n(x), c(x, y) ∈ A; (7) if c(x, y) ∈ Fg(X) then y ∈ Fg(X ∪ {x}); (8) if y ∈ Fg(X ∪ {x}) then c(x, y) ∈ Fg(X); (9) Fg(X ∪ {x, n(x)}) = A; (10) Fg(X ∪ {x}) ∩ Fg(X ∪ {n(x)}) = Fg(X).

*Proof.* By D1.11, Fg(X) is the set of upper bounds of finite meets of members of X. (1), (6): A is finite and closed under −, ∨. (2) x ≤ x. (3) Fg(X) is a filter (a ≥ m and b ≥ m′ give a ∧ b ≥ m ∧ m′), and an element above a finite meet of members of a filter F lies in F. (4) Each a ∈ Fg(X) lies above the meet of a finite Y ⊆ X. (5) z := 0. (7) If m ≤ −x ∨ y for a finite meet m of members of X, then x ∧ m ≤ x ∧ (−x ∨ y) = x ∧ y ≤ y. (8) Members of Fg(X ∪ {x}) lie above some x ∧ m with m a finite meet of members of X (m = 1 for the empty meet); if x ∧ m ≤ y then m ≤ −x ∨ m = −x ∨ (x ∧ m) ≤ −x ∨ y, so c(x, y) ∈ Fg(X). (9) x ∧ −x = 0. (10) ⊇ holds since Fg is monotone; if y ≥ x ∧ m₁ and y ≥ −x ∧ m₂ with finite meets m₁, m₂ of members of X, then y ≥ (x ∧ m) ∨ (−x ∧ m) = m for m := m₁ ∧ m₂. A is decidable by P2.1, Fg is extensive by (2), monotone by D1.11 and idempotent by (3); every theory is a subset of the finite set A. ∎

*Metalanguage remark.* (1) to (10) follow the axioms of [Tar30a], [Tar30b] for the consequence operation and for negation n and implication c; their distribution over the two papers and their exact formulation there, in particular whether (9) and (10) are relativized to X, are not verified.

## Non-classical consequence systems

**D4.10 (Classicality).** A consequence system (S, C) is classical iff (S, C) = (Sent(σ), Cn) for some signature σ, and language-non-classical iff S ≠ Sent(σ) for every signature σ. For S ⊆ Sent(σ), (S, C) is consequence-non-classical (relative to σ) iff C(X) ≠ Cn(X) ∩ S for some X ⊆ S.

**C4.11 (Finite theories are non-classical).** (1) Every theory of a classical consequence system is infinite; a consequence system with a finite theory is not classical. (2) Every finite consequence system is language-non-classical. (3) For A as in P4.9, (A, Fg) is language-non-classical, satisfies (1) to (10) of P4.9, and has only finite theories; hence (1) to (10) do not imply that theories are infinite. (4) For σ = {R, P} as in X3.10, (Sent⁻(σ), CnLP) is language-non-classical and consequence-non-classical. *Proof.* (1) T4.2 and P1.13(2). (2) Sent(σ) is infinite for every σ (P4.1). (3) By (2) and P4.9. (4) λ₀ ∈ Sent(σ′) ∖ Sent⁻(σ) for every σ′. For X := {(θ ∧ ¬θ)}, X has no model, so Cn(X) ∩ Sent⁻(σ) = Sent⁻(σ) by D1.6, whereas CnLP(X) = Ξ ≠ Sent⁻(σ) by X3.10. ∎

*Metalanguage remark.* Reading conventions for Source statement III: "finite order theories" is read as "finite first-order theories"; "carries the infinite language of classical first order predicate logic with equality" is formalized as Λ(σ) ⊆ Θ together with P4.1; "non-classical" is used in the sense of D4.10; the formal counterpart of the statement is T4.2 with C4.11(1).
