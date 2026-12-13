# 03 Inconsistent theories

*Metalanguage remark.* Depends on: 01-preliminaries.md.

## Classical inconsistency

**P3.1 (Equivalent forms).** For a theory T = (σ, Θ) in standard formalization the following are equivalent: (1) T = Inc(σ); (2) φ ∈ T and ¬φ ∈ T for some φ ∈ Sent(σ); (3) ⊥ ∈ T; (4) T has no model. *Proof.* (1) ⇒ (2), (3): ⊤, ¬⊤, ⊥ ∈ Sent(σ). (2) ⇒ (4) and (3) ⇒ (4): no structure satisfies both φ and ¬φ, and none satisfies ⊥. (4) ⇒ (1): by D1.6 every sentence belongs to Cn(Θ) = Θ. ∎

**P3.2 (Source statement II).** Every inconsistent theory in standard formalization is decidable. *Proof.* Its set of sentences is Sent(σ), decidable by P1.13. ∎

**C3.3 (Uniqueness and finite axiomatizability).** Inc(σ) is the only inconsistent theory over σ and the greatest theory over σ under inclusion of sentence sets; Inc(σ) = (σ, Cn({⊥})); every X ⊆ Sent(σ) with Cn(X) = Sent(σ) has a finite X₀ ⊆ X with Cn(X₀) = Sent(σ). *Proof.* Inc(σ) is a theory since Cn(Sent(σ)) = Sent(σ) (P1.13(2)); the first two claims then hold by D1.9. {⊥} has no model, so Cn({⊥}) = Sent(σ) by D1.6. If Cn(X) = Sent(σ) then X ⊢ ⊥; a derivation of ⊥ uses only a finite X₀ ⊆ X, so X₀ ⊢ ⊥, X₀ has no model, and Cn(X₀) = Sent(σ) by D1.6. ∎

**P3.4 (Cofiniteness).** For a theory T = (σ, Θ): T is inconsistent iff Sent(σ) ∖ Θ is finite iff Sent(σ) ∖ Θ = ∅. *Proof.* If T is inconsistent, Sent(σ) ∖ Θ = ∅. If T is consistent then ⊥ ∉ Θ by P3.1; for n ∈ ℕ, (¬²ⁿ⊥ ↔ ⊥) ∈ Λ(σ) ⊆ Θ (P1.13), so ¬²ⁿ⊥ ∈ Θ would give ⊥ ∈ Cn(Θ) = Θ by D1.6; the sentences ¬²ⁿ⊥ have pairwise distinct lengths, so Sent(σ) ∖ Θ is infinite. ∎

## Consequence systems with negation

**D3.5 (Negation, explosion).** A consequence system with negation is a triple (S, C, ¬) with (S, C) a consequence system and ¬ : S → S computable. A theory X of (S, C) is ¬-inconsistent iff φ ∈ X and ¬φ ∈ X for some φ ∈ S. (S, C, ¬) is explosive iff C({φ, ¬φ}) = S for every φ ∈ S, and paraconsistent otherwise. In (Sent(σ), Cn, ¬) and in (Sent⁻(σ), CnLP, ¬) below, ¬ maps φ to ¬φ.

**P3.6 (Explosion).** (1) In every consequence system (S, C) the trivial theory S is decidable. (2) In an explosive consequence system with negation every ¬-inconsistent theory is trivial, hence decidable. (3) (Sent(σ), Cn, ¬) is explosive, and its only ¬-inconsistent theory is Sent(σ), the sentence set of Inc(σ). *Proof.* (1) S ⊆ C(S) ⊆ S, and S is decidable by D1.12. (2) If φ, ¬φ ∈ X then S = C({φ, ¬φ}) ⊆ C(X) = X. (3) {φ, ¬φ} has no model, so Cn({φ, ¬φ}) = Sent(σ) by D1.6; apply (2), and Sent(σ) contains ⊤ and ¬⊤. ∎

## The logic LP

**D3.7 (LP).** Let σ contain no operation symbols. An LP-structure M consists of a nonempty domain, also denoted M, an element cᴹ ∈ M for each individual constant c, and a function Rᴹ : Mⁿ → {t, b, f} for each predicate symbol R of rank n. The values are ordered linearly by f < b < t; the information order is x ≤i y iff x = y or y = b. For identity-free φ ∈ Fm(σ) and an assignment s of elements of M to variables (extended by s(c) := cᴹ), val(M, φ, s) is defined by: val(M, R(t₁, …, tₙ), s) := Rᴹ(s(t₁), …, s(tₙ)); val(M, ¬φ, s) results from val(M, φ, s) by exchanging t and f and fixing b; (φ ∧ ψ) and (φ ∨ ψ) receive the minimum and the maximum of the values of φ and ψ; (φ → ψ) receives the value of (¬φ ∨ ψ); (φ ↔ ψ) receives the value of ((φ → ψ) ∧ (ψ → φ)); ∀vᵢφ and ∃vᵢφ receive the infimum and the supremum of val(M, φ, s′) over all s′ that differ from s at most at vᵢ. For φ ∈ Sent⁻(σ), val(M, φ) := val(M, φ, s) for any s, which is independent of s by P3.9(2). The designated values are t and b. ThLP(M) := {φ ∈ Sent⁻(σ) : val(M, φ) ∈ {t, b}}. For X ∪ {φ} ⊆ Sent⁻(σ), X ⊨LP φ iff φ ∈ ThLP(M) for every LP-structure M with X ⊆ ThLP(M); CnLP(X) := {φ ∈ Sent⁻(σ) : X ⊨LP φ}. A σ-structure A is identified with the LP-structure with the same domain and constants and Rᴬ(ā) := t if A satisfies R at ā, Rᴬ(ā) := f otherwise; such LP-structures are called classical. *Metalanguage remark.* Source: [Pri79].

**L3.8 (Monotonicity).** Let M, N be LP-structures with the same domain and the same constants such that Rᴺ(ā) ≤i Rᴹ(ā) for every predicate symbol R and every tuple ā. Then val(N, φ, s) ≤i val(M, φ, s) for every identity-free φ and every s.

*Proof.* Induction on φ; the atomic case is the hypothesis. It suffices that negation, min, max, inf and sup over nonempty families are ≤i-monotone. Negation: if x ≤i y and x ≠ y then y = b and its negation is b. Inf: let xⱼ ≤i yⱼ for all j in a nonempty index set; if xⱼ = yⱼ for all j the infima agree; if some yⱼ = f then xⱼ = f and both infima are f; otherwise every yⱼ ∈ {t, b} and some yⱼ ≠ xⱼ, so yⱼ = b and the infimum of the yⱼ is b. Min is the case of two indices; sup and max follow by the dual argument with t in place of f. ∎

**P3.9 (LP and classical logic).** Let σ contain no operation symbols. (1) (Sent⁻(σ), CnLP, ¬) is a consequence system with negation. (2) For identity-free φ ∈ Fm(σ; V), val(M, φ, s) depends only on the domain, on the values of s at the members of V, and on the interpretations of the symbols of σ occurring in φ. (3) For a classical A, val(A, φ, s) ∈ {t, f}, and val(A, φ, s) = t iff A ⊨ φ[s]. (4) For φ ∈ Sent⁻(σ): ∅ ⊨LP φ iff φ ∈ Λ(σ).

*Proof.* (1) Sent⁻(σ) is decidable (P1.13); X ⊆ CnLP(X) and monotonicity hold by definition; every M with X ⊆ ThLP(M) has CnLP(X) ⊆ ThLP(M), whence idempotence. (2) Induction along D1.4; for ∀vᵢφ and ∃vᵢφ with φ ∈ Fm(σ; V ∪ {vᵢ}), assignments s₁, s₂ agreeing on V give families of variants s₁′, s₂′ that correspond by agreement on V ∪ {vᵢ}. (3) Induction on φ; on {t, f} with f < t the clauses of D3.7 are the classical truth conditions. (4) Let φ ∈ Λ(σ) and M be an LP-structure; let N result from M by replacing every value b of every Rᴹ by t. N is classical and Rᴺ(ā) ≤i Rᴹ(ā), so t = val(N, φ) ≤i val(M, φ) by (3) and L3.8; hence val(M, φ) ∈ {t, b}. Conversely, if ∅ ⊨LP φ then val(A, φ) = t for every classical A by (3), so A ⊨ φ, and φ ∈ Λ(σ) by D1.6. ∎

**X3.10 (Undecidable ¬-inconsistent theory).** Let σ := {R, P} with R binary and P unary, θ := ∀v₀P(v₀) and Ξ := CnLP({(θ ∧ ¬θ)}). Then Ξ is a ¬-inconsistent theory of (Sent⁻(σ), CnLP), Ξ ≠ Sent⁻(σ), Ξ is undecidable, and for every φ ∈ Sent⁻(σ) in which P does not occur: φ ∈ Ξ iff φ ∈ Λ(σ).

*Proof.* Ξ is a theory by P3.9(1). If val(M, (θ ∧ ¬θ)) ∈ {t, b} then both val(M, θ) and its negation are designated; hence θ, ¬θ ∈ Ξ. Let φ be P-free. If φ ∈ Λ(σ) then ∅ ⊨LP φ by P3.9(4), so φ ∈ Ξ. If φ ∉ Λ(σ), take by D1.6 a σ-structure A with A ⊭ φ and let M agree with A except that Pᴹ is constantly b; then val(M, θ) = b, so val(M, (θ ∧ ¬θ)) = b, while val(M, φ) = val(A, φ) = f by P3.9(2), (3); so φ ∉ Ξ. Taking φ := ∃v₀R(v₀, v₀) ∉ Λ(σ) gives Ξ ≠ Sent⁻(σ). By the equivalence just proved and P1.15, Ξ ∩ Sent⁻({R}) = Λ(σ) ∩ Sent⁻({R}) = Λ({R}) ∩ Sent⁻({R}), which is undecidable by P1.16(1); since Sent⁻({R}) is decidable (P1.13), Ξ is undecidable. ∎

**C3.11 (Scope of Source statement II).** (1) The trivial theory of every consequence system is decidable. (2) In every explosive consequence system with negation, every ¬-inconsistent theory is decidable. (3) For σ as in X3.10, (Sent⁻(σ), CnLP, ¬) is paraconsistent and has an undecidable ¬-inconsistent theory. *Proof.* (1), (2) by P3.6. (3) By X3.10, CnLP({θ, ¬θ}) ⊆ CnLP(Ξ) = Ξ ≠ Sent⁻(σ), and Ξ is ¬-inconsistent and undecidable. ∎

*Metalanguage remark.* In Source statement II, "inconsistent" is read as in D1.9 (Θ = Sent(σ)); for theories in standard formalization this agrees by P3.1 and P3.6(3) with the readings "¬-inconsistent" and "trivial"; C3.11 gives the extent of the statement under these two readings in consequence systems.
