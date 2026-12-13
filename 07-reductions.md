# 07 Reductions to finite theories

## Reductions

**D7.1 (Reductions).** Let (S, C) be a consequence system with a theory T and (S′, C′) a finite consequence system with a theory F. A map ρ : S → S′ reduces T to F iff T = ρ⁻¹[F].

**D7.2 (Classes of reductions).** A connective type is a finite set τ of symbols with arities. A consequence system (S, C) carries τ iff each o ∈ τ of arity n is assigned a partial map from Sⁿ to S. (Sent(σ), Cn) and (Sent⁻(σ), CnLP) carry τ₀ := {¬, ∧, ∨, →, ↔} by formation of formulas; (A, Fg), for a Boolean algebra A whose elements are strings, carries τ₀ by −, ∧, ∨, x → y := −x ∨ y and x ↔ y := (x → y) ∧ (y → x); 𝔏₂ carries τ₀ by the truth tables, ⊤ being true and ⊥ false; 𝔏₁ carries every τ by the constant operations with value ⊥. A reduction ρ of T to F is a c-reduction iff ρ is computable; an h-reduction iff (S, C) and (S′, C′) carry a common τ, the operations on S′ are total, and ρ(o(x₁, …, xₙ)) = o(ρ(x₁), …, ρ(xₙ)) whenever o(x₁, …, xₙ) is defined in S; an eh-reduction iff it is a c- and an h-reduction; a t-reduction iff it satisfies the t-condition: φ ∈ C(T ∪ X) ⟺ ρ(φ) ∈ C′(F ∪ ρ[X]) for all X ⊆ S and φ ∈ S.

**P7.3 (t-condition).** Let (S, C), T, (S′, C′) and F be as in D7.1. Every map ρ : S → S′ satisfying the t-condition (D7.2) reduces T to F. *Proof.* X := ∅: φ ∈ C(T) = T iff ρ(φ) ∈ C′(F) = F. ∎

**D7.4 (Reducibility and infinitude).** Let r ∈ {c, h, eh, t} and let T be a theory of a consequence system (S, C). T is r-reducible iff there is an r-reduction of T to a theory of a finite consequence system; for r ∈ {h, eh} the common type is τ₀ unless another type is named. A classical theory (σ, Θ) is r-reducible iff Θ is, as a theory of (Sent(σ), Cn). T is inessentially infinite (r) iff T is infinite and r-reducible; essentially infinite (r) iff T is infinite and not r-reducible; at most inessentially infinite (r) iff T is finite or r-reducible. *Metalanguage remark on D7.4.* "At most inessentially infinite" is the wording of the Conjecture (README.md); "r-reducible" formalizes its clause "can be reduced to a finite theory", for four kinds r of reduction.

**T7.5 (Computable reductions).** Let T be a theory of a consequence system (S, C). T is c-reducible iff T is decidable; every decidable T is c-reducible to the theory {⊤} of 𝔏₂. Hence an infinite T is essentially infinite (c) iff T is undecidable. *Proof.* If ρ is a c-reduction of T to F, then φ ∈ T iff ρ(φ) ∈ F, F is finite, hence decidable (P2.1). If T is decidable, ρ(φ) := ⊤ for φ ∈ T and ρ(φ) := ⊥ for φ ∈ S ∖ T is computable and T = ρ⁻¹[{⊤}]; {⊤} is a theory of 𝔏₂ (E5.8). ∎

## Classical theories

**D7.6 (Quotient map).** For T = (σ, Θ), R(T) is the set of φ ∈ Sent(σ) such that no ψ ≡ φ (mod T) has a smaller code, and q(T, φ) is the member of R(T) equivalent to φ modulo T. R(T) carries the Boolean operations transported from B(0, T) along [φ] ↦ q(T, φ), with 1 = q(T, ⊤).

**T7.7 (Homomorphic reductions).** A classical theory T = (σ, Θ) is h-reducible iff B(0, T) is finite; then φ ↦ q(T, φ) is an h-reduction of Θ to the theory {1} of (R(T), Fg).

*Proof.* (⇒) Let ρ be an h-reduction of Θ to F. If ρ(φ) = ρ(ψ) then ρ((φ ↔ ψ)) = ρ(φ) ↔ ρ(ψ) = ρ(φ) ↔ ρ(φ) = ρ((φ ↔ φ)) ∈ F, since (φ ↔ φ) ∈ Λ(σ) ⊆ Θ; so (φ ↔ ψ) ∈ Θ, i.e. φ ≡ ψ (mod T). Hence card(B(0, T)) ≤ card(S′). (⇐) (R(T), Fg) is a finite consequence system (P4.9), {1} is a filter, φ ↦ q(T, φ) is a homomorphism for τ₀ by D7.6, since (φ → ψ) ≡ (¬φ ∨ ψ) and (φ ↔ ψ) ≡ ((φ → ψ) ∧ (ψ → φ)) modulo Λ(σ); and q(T, φ) = 1 iff (φ ↔ ⊤) ∈ Θ iff φ ∈ Θ (D1.6). ∎

**T7.8 (Conservative reductions).** A classical theory T = (σ, Θ) is t-reducible iff B(0, T) is finite; then φ ↦ q(T, φ) is a t-reduction of Θ to {1}.

*Proof.* (⇒) Let ρ be a t-reduction of Θ to F with ρ(φ) = ρ(ψ). Since ρ(φ) ∈ C′(F ∪ {ρ(ψ)}), φ ∈ Cn(Θ ∪ {ψ}); symmetrically ψ ∈ Cn(Θ ∪ {φ}); by D1.6 every model of Θ satisfies (φ ↔ ψ), so φ ≡ ψ (mod T) and card(B(0, T)) ≤ card(S′). (⇐) [α] ≤ [β] iff (α → β) ∈ Θ (D1.6). By finitariness (P1.13(2)) and D1.6, φ ∈ Cn(Θ ∪ X) iff φ ∈ Θ or ((x₁ ∧ … ∧ xₖ) → φ) ∈ Θ for some k ≥ 1 and x₁, …, xₖ ∈ X; iff q(T, φ) = 1 or q(T, x₁) ∧ … ∧ q(T, xₖ) ≤ q(T, φ); iff q(T, φ) ∈ Fg({1} ∪ {q(T, x) : x ∈ X}); (R(T), Fg) is a finite consequence system by T7.7. ∎

**C7.9 (Effective homomorphic reductions).** For a classical theory T the following are equivalent: (1) T is eh-reducible; (2) B(0, T) is finite and T is decidable; (3) T has finitely many consistent complete extensions over σ, each decidable.

*Proof.* (1) ⇒ (2): T7.5, T7.7. (2) ⇒ (1): q(T, φ) is computed by testing (φ ↔ ψ) ∈ Θ for ψ ∈ Sent(σ) in the order of codes, which stops at the latest at ψ = φ; apply T7.7. (2) ⇔ (3): P6.13(2); if T is decidable, each E(i) = Cn(Θ ∪ {α(i)}) is decidable (P6.13(3), P1.14); conversely Θ = E(1) ∩ … ∩ E(c) by P6.13(1), or Θ = Sent(σ) if c = 0 (P3.2). ∎

**P7.10 (Complete theories).** Let T = (σ, Θ) be complete and consistent, and κ(φ) := ⊤ for φ ∈ Θ, κ(φ) := ⊥ otherwise. Then κ is an h-reduction and a t-reduction of Θ to the theory {⊤} of 𝔏₂, and a c-reduction iff T is decidable.

*Proof.* For a model A of Θ, Θ = Th(A) (proof of C6.12(2)); so κ commutes with τ₀ by D1.5. If X ⊆ Θ, then Cn(Θ ∪ X) = Θ and the 𝔏₂-closure of {⊤} ∪ κ[X] is {⊤}; otherwise some x ∈ X has ¬x ∈ Θ, Cn(Θ ∪ X) = Sent(σ), and ⊥ ∈ κ[X], so the closure is {⊤, ⊥} (E5.8). The last claim is T7.5. ∎

**L7.11 (Pure identity).** Let σ = ∅, V a finite set of variables, r ∈ ℕ, and A, B structures with assignments s, s′ such that s(v) = s(w) iff s′(v) = s′(w) for v, w ∈ V, and card(A), card(B) ≥ card(V) + r. Then A ⊨ φ[s] iff B ⊨ φ[s′] for every φ ∈ Fm(∅; V) with qr(φ) ≤ r. Hence Λ(∅) is decidable.

*Proof.* Induction on φ for all V, r, s, s′. Atomic φ are (v = w) with v, w ∈ V; connectives are immediate. Let φ = ∃vⱼψ, so r ≥ 1, qr(ψ) ≤ r − 1 and ψ ∈ Fm(∅; W) with W := V ∪ {vⱼ}, and let A ⊨ ψ[s(vⱼ/a)]. If a = s(v) for some v ∈ V ∖ {vⱼ}, let b := s′(v); otherwise choose b ∈ B outside the set of the s′(v), v ∈ V ∖ {vⱼ}, which has fewer than card(B) elements. Then s(vⱼ/a), s′(vⱼ/b) satisfy the hypothesis for W and r − 1, as card(W) + r − 1 ≤ card(V) + r; so B ⊨ ψ[s′(vⱼ/b)] by induction. The converse and ∀vⱼψ are symmetric. For φ ∈ Sent(∅) with qr(φ) ≤ r, all structures of cardinality ≥ r satisfy the same such sentences (V = ∅); hence φ ∈ Λ(∅) iff φ holds in the structures with domain {0, …, j − 1}, 1 ≤ j ≤ max(r, 1), which is decidable. ∎

**P7.12 (Separations).** (1) Th(𝔑) is h- and t-reducible and not c-reducible. (2) Λ(∅) is c-reducible and neither h- nor t-reducible. (3) If σ is finite without operation symbols and A is a finite σ-structure, then Th(A) is c-, h-, eh- and t-reducible.

*Proof.* (1) Th(𝔑) is complete and consistent, so P7.10 applies; it is a consistent extension of Q (T6.6(1)), hence undecidable (T6.6(2)), and not c-reducible (T7.5). (2) c: L7.11, T7.5. Let μ(n) := ∃v₀ … ∃vₙ₋₁ of the conjunction of the ¬(vᵢ = vⱼ), i < j < n, for n ≥ 2; μ(n) holds in a set of cardinality m iff m ≥ n. So the theories of the sets of cardinality m ≥ 1 are pairwise distinct consistent complete extensions of Λ(∅); B(0, (∅, Λ(∅))) is infinite (P6.13(2)); apply T7.7 and T7.8. (3) P6.10(2), P7.10. ∎

## Finite axiomatizability

**D7.13 (Essential non-finite-axiomatizability).** A classical theory T = (σ, Θ) is essentially not finitely axiomatizable iff T is consistent and no consistent extension of T over σ is finitely axiomatizable.

**P7.14 (Finite subbases).** A classical theory T = (σ, Θ) is finitely axiomatizable iff every Y ⊆ Sent(σ) with Cn(Y) = Θ has a finite Y₀ ⊆ Y with Cn(Y₀) = Θ. *Proof.* (⇒) Let Θ = Cn(Z), Z finite, and Cn(Y) = Θ. By finitariness (P1.13(2)) each z ∈ Z lies in Cn(Y(z)) for a finite Y(z) ⊆ Y; Y₀ := ⋃{Y(z) : z ∈ Z} satisfies Θ = Cn(Z) ⊆ Cn(Y₀) ⊆ Cn(Y) = Θ. (⇐) Y := Θ. ∎

**T7.15 (Peano arithmetic).** PA is essentially not finitely axiomatizable. *Metalanguage remark on T7.15.* Source: [Mos52]. Related: non-finite-axiomatizability of PA, [RN52]; of Zermelo–Fraenkel set theory, [Mon61].

**P7.16 (Essential undecidability of Q and PA).** Q is finitely axiomatizable and essentially undecidable; PA is essentially undecidable. *Proof.* AQ is finite; T6.6(2). PA is consistent (T6.6(1)) and every consistent extension of PA over σₐ is a consistent extension of Q, hence undecidable. ∎

**T7.17 (Extension principle).** Let T = (σ, Θ) be a classical theory and T′ an extension of T over σ. (1) T is essentially undecidable iff T is consistent and every consistent extension of T over σ is essentially infinite (c); if T is essentially undecidable, then T′ is c-reducible iff T′ = Inc(σ). (2) If T is essentially not finitely axiomatizable, then T′ is finitely axiomatizable iff T′ = Inc(σ). (3) If T = PA, the following are equivalent: T′ = Inc(σₐ); T′ is decidable; T′ is finitely axiomatizable; T′ is c-reducible; T′ is eh-reducible.

*Proof.* Inc(σ) is decidable (P3.2), finitely axiomatizable (C3.3), and eh-reducible (C7.9, since B(0, Inc(σ)) has one element). (1) A classical theory is infinite (T4.2), hence essentially infinite (c) iff undecidable (T7.5); the equivalence follows by D1.9. A c-reducible T′ is decidable (T7.5), hence inconsistent, hence Inc(σ) (C3.3). (2) D7.13, C3.3. (3) By (1), (2), P7.16, T7.15, T7.5 and the first sentence. ∎

## Inconsistent theories

**T7.18 (Reduction of the inconsistent theory).** In every consequence system (S, C), the constant map S → {⊥} is a c-reduction and a t-reduction of the inconsistent theory S to the inconsistent theory {⊥} of 𝔏₁, and an h-reduction for every type carried by (S, C). If a map reduces a theory T of (S, C) to the inconsistent theory of a finite consequence system, then T = S.

*Proof.* The constant map is computable and its preimage of {⊥} is S. C(S ∪ X) = S, and the 𝔏₁-closure of {⊥} ∪ ρ[X] is {⊥} (E5.8), so both sides of the t-condition hold. The constant map commutes with the constant operations of 𝔏₁. Conversely T = ρ⁻¹[S′] = S. ∎

**C7.19 (Minimal target).** A classical theory T = (σ, Θ) reduces, by some map, to a theory of a consequence system with exactly one sentence iff T is inconsistent iff card(B(0, T)) = 1. *Proof.* Let S′ = {x}; its theories are among ∅ and {x}. Θ ⊇ Λ(σ) ≠ ∅ (P1.13(2), P4.1), so Θ ≠ ρ⁻¹[∅]; and ρ⁻¹[{x}] = Sent(σ). Conversely T7.18, with ⊥ as x. The last equivalence is P1.17(1). ∎

**P7.20 (Representation).** For every c ∈ ℕ there is a classical theory T over a finite signature of unary predicate symbols with exactly c consistent complete extensions; B(0, T) is isomorphic to P({1, …, c}), and T is eh- and t-reducible.

*Proof.* Choose σ = {P₁, …, Pₗ} unary with 2ˡ ≥ c and pairwise non-isomorphic one-element σ-structures E(1), …, E(c); let ζ(i) be the conjunction of the ∀v₀Pⱼ(v₀) true in E(i) and the negations of the others (⊤ if l = 0), and T := Cn({(ε₁ ∧ (ζ(1) ∨ … ∨ ζ(c)))}), with ⊥ in place of the disjunction for c = 0. The models of T are the structures isomorphic to some E(i) (proof of C6.12(3)), so its consistent complete extensions are the Th(E(i)) (proof of P6.13), pairwise distinct as the ζ(i) differ. Apply P6.13(3) (P1.17(1) for c = 0), C6.12(3), C7.9 and T7.8. ∎
