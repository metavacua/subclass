# 02 Finite languages

## Decidability

**P2.1 (Decidability of finite languages).** Every finite language over Σ is decidable; every finite subset of ℕ is decidable. *Proof.* Let L = {w₁, …, wₖ} with k ∈ ℕ. Then w ∈ L iff w = w₁ or … or w = wₖ, the empty disjunction (k = 0) being false; equality of codes is decidable; hence the characteristic function of L is computable. The same argument applies to finite subsets of ℕ. ∎ *Metalanguage remark on P2.1.* P2.1 formalizes source statement I (README.md): "All finite languages are decidable."

**C2.2 (Finite variants).** If L′ ⊆ Σ∗ is decidable and Δ := (L ∖ L′) ∪ (L′ ∖ L) is finite, then L is decidable. If S ⊆ Σ∗ is decidable and L is cofinite in S, then L is decidable; in particular every cofinite subset of Σ∗ is decidable. *Proof.* w ∈ L iff either w ∈ L′ and w ∉ Δ, or w ∉ L′ and w ∈ Δ; Δ is decidable by P2.1. For L cofinite in S take L′ := S, so Δ = S ∖ L. Σ∗ is decidable by D1.3. ∎

**P2.3 (Explicit presentation).** {(u, x) ∈ ℕ × ℕ : x ∈ Dᵤ} is decidable. *Proof.* x ∈ Dᵤ iff ⌊u / 2ˣ⌋ is odd, a computable condition on (u, x). ∎

**P2.4 (Enumerated presentation).** There is no partial computable g such that, for every e with Wₑ finite, g(e) is defined and D(g(e)) = Wₑ.

*Proof.* Let ψ(e, x) be defined iff x = 0 and e ∈ K; ψ is partial computable (for x ≠ 0 diverge; for x = 0 simulate the e-th partial computable function on input e). By P1.2(2) there is a total computable h with W(h(e)) = {0} for e ∈ K and W(h(e)) = ∅ for e ∉ K. Suppose g exists. Every W(h(e)) is finite, so e ↦ g(h(e)) is total computable, and e ∈ K iff 0 ∈ D(g(h(e))), which is decidable by P2.3. This contradicts P1.2(1). ∎

## Automata and closure

**D2.5 (Automata).** For L, L′ ⊆ Σ∗: LL′ := {uw : u ∈ L, w ∈ L′}; L∗ is the set of concatenations w₁ ⋯ wₙ with n ∈ ℕ and w₁, …, wₙ ∈ L (n = 0 giving ε); for a ∈ Σ, aⁿ is the string of n letters a. Let Σ be finite. A deterministic finite automaton is 𝒜 = (Q, q₀, δ, F) with Q finite, q₀ ∈ Q, δ : Q × Σ → Q and F ⊆ Q; δ is extended to Q × Σ∗ by δ(q, ε) := q and δ(q, wa) := δ(δ(q, w), a); Acc(𝒜) := {w ∈ Σ∗ : δ(q₀, w) ∈ F}. FIN, REG and DEC are the classes of the finite languages, of the languages Acc(𝒜), and of the decidable languages over Σ. *Metalanguage remark on D2.5.* Source: [HU79].

**P2.6 (Finite languages and automata).** Let Σ be finite and a ∈ Σ. (1) If L ⊆ Σ∗ is finite and m is the maximal length of a member of L (m := 0 if L = ∅), then L = Acc(𝒜) for an automaton 𝒜 with a state d ∉ F such that δ(d, b) = d for all b ∈ Σ, every cycle of the transition graph is a loop at d, and δ(q₀, u) = d for every u with lh(u) = m + 1; hence membership of w in L is determined by the first min(lh(w), m + 1) letters of w. (2) FIN ⊊ REG ⊊ DEC, witnessed by Σ∗ ∈ REG ∖ FIN and Sq := {a^(n²) : n ∈ ℕ} ∈ DEC ∖ REG.

*Proof.* (1) Let P be the set of prefixes of members of L together with ε, d ∉ P, Q := P ∪ {d}, q₀ := ε, δ(p, b) := pb if pb ∈ P and d otherwise, δ(d, b) := d, F := L. By induction on lh(u), δ(q₀, u) = u if u ∈ P and δ(q₀, u) = d otherwise; hence Acc(𝒜) = L. Transitions inside P increase the length by 1, so every cycle is a loop at d. No string of length m + 1 lies in P. If lh(w) ≤ m the first lh(w) letters are w; otherwise δ(q₀, w) = d ∉ F. (2) FIN ⊆ REG by (1); REG ⊆ DEC since δ(q₀, w) is computed from the finite table of δ. Σ∗ = Acc(({q₀}, q₀, δ, {q₀})) and Σ∗ is infinite, the aⁿ (n ∈ ℕ) being pairwise distinct. Sq is decidable: w ∈ Sq iff every letter of w is a and lh(w) is a square. Suppose Sq = Acc(𝒜) with card(Q) = q. Two of δ(q₀, aⁱ), i ≤ q, coincide, say for i₀ < i₀ + p; then δ(q₀, a^(i+p)) = δ(q₀, aⁱ) for all i ≥ i₀, so aⁱ ∈ Sq iff a^(i+p) ∈ Sq for i ≥ i₀. Choose k with k² ≥ i₀ and 2k + 1 > p. Then a^(k²) ∈ Sq and k² < k² + p < (k + 1)², so a^(k²+p) ∉ Sq, a contradiction. ∎

**P2.7 (Closure).** If L, L′ ⊆ Σ∗ are finite and f : Σ∗ → Γ∗ is any map, Γ an alphabet, then L ∪ L′, L ∩ L′, L ∖ L′, LL′, every subset of L, and f[L] are finite. Σ∗ ∖ ∅ is infinite. For L ⊆ Σ∗, L∗ is finite iff L ⊆ {ε}. *Proof.* card(L ∪ L′) ≤ card(L) + card(L′); card(LL′) ≤ card(L) · card(L′); card(f[L]) ≤ card(L); L ∩ L′ and L ∖ L′ are subsets of L. Σ∗ is infinite since Σ ≠ ∅ and, for a ∈ Σ, the aⁿ (n ∈ ℕ) are pairwise distinct. If L ⊆ {ε} then L∗ = {ε}. If w ∈ L with w ≠ ε, then the n-fold concatenations of w (n ∈ ℕ) are members of L∗ of pairwise distinct lengths. ∎

## Degrees and finite relations

**P2.8 (Many-one degrees).** For A ⊆ Σ∗ the following are equivalent: (1) A is decidable; (2) A ≤ₘ F for some finite language F over some alphabet; (3) A ≤ₘ {ε} ⊆ Γ∗ for every alphabet Γ. *Proof.* (1) ⇒ (3): fix a ∈ Γ and let f(w) := ε for w ∈ A and f(w) := a otherwise; f is computable and w ∈ A iff f(w) ∈ {ε}. (3) ⇒ (2): {ε} is finite. (2) ⇒ (1): F is decidable by P2.1, and w ∈ A iff f(w) ∈ F for the reducing f. ∎

**P2.9 (Finite relations).** Let S ⊆ Σ∗ be finite; code each X ⊆ S by the canonical index of the set of codes of its members, and pairs by a computable pairing function. Then every R ⊆ P(S) × S is finite, with card(R) ≤ 2^(card(S)) · card(S), and decidable. For a finite consequence system (S, C), the relation {(X, φ) : φ ∈ C(X)} is decidable, X ↦ C(X) is computable on codes, every theory is a finite decidable language, and the set of theories is finite and decidable. *Proof.* card(P(S) × S) = 2^(card(S)) · card(S); R is a finite set of codes, decidable by P2.1. The relation for C is such an R; C(X) = {φ ∈ S : (X, φ) ∈ R} is obtained by testing the finitely many φ ∈ S. Every theory is a subset of S, and the set of theories is a subset of P(S); both are finite, hence decidable by P2.1. ∎
