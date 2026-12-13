# Finite theories in non-classical finite first-order logics

*Metalanguage remark on these notes.* Three levels are distinguished. The level L consists of the formal languages under study: the languages S of consequence systems, among them Sent(σ) and its fragments. The level N is the object language of the notes, the mathematical language of the blocks and their proofs; proofs at level N use classical logic and set theory. The level M is the metalanguage, which contains statements about blocks, sources, terms and layout. This file belongs to M, except for the columns headed "object-language statement", which restate blocks.

*Metalanguage remark on these notes.* The files 01 to 09 have the following format. A block is a paragraph that begins with a label: a type letter (D definition, P proposition, L lemma, T theorem, C corollary, E example, X counterexample, K conjecture, O open problem), the file number, a point, a counter, and a name in parentheses. A proof begins with "Proof." and ends with ∎; later paragraphs of a long proof begin with "Proof (continued).". A block of type P, L, T, C or X without a proof is taken from the source named in its remark. Every reference is to an earlier block. Headings, labels, block names, references and bracketed source keys carry no N-content.

*Metalanguage remark on these notes.* Every M-statement in files 01 to 09 begins with "Metalanguage remark on", followed by the labels of the blocks it annotates, or by "the source list" in file 09; it stands in the paragraph of the last of these blocks or directly after it. It gives a source, related literature, the origin of a term, a convention, the relation of the block to another block, or the source statement that the block formalizes.

*Metalanguage remark on these notes.* The notes formalize the informal statements quoted in the following table, called source statements I to VI and the Conjecture. Each row contains one source statement, or one clause of it, and the one block that formalizes it. Terms are used as defined in the notes: "finite", "finitely axiomatizable" and "inconsistent" in D1.9 and D1.12, "standard formalization" in D1.8, "relatively finite" in D4.12, "finite first-order logic" in D5.6, "at most inessentially infinite (r)" in D7.4. "Undecidable Theories" is [TMR53].

| source statement | object-language statement | block |
|---|---|---|
| I. "All finite languages are decidable." | Every finite language over an alphabet Σ is decidable; every finite subset of ℕ is decidable. | P2.1 |
| II. "All inconsistent theories are decidable." | Every inconsistent theory in standard formalization is decidable. | P3.2 |
| II, general form. "All inconsistent theories are decidable." | In every consequence system the inconsistent theory is decidable. | P3.6(1) |
| III. "No classical first order theory corresponds to a finite language; there are no classical finite order theories;" | For every signature σ, finite, infinite or empty, and every theory (σ, Θ) in standard formalization: Λ(σ) ⊆ Θ, and Θ is infinite. Hence no theory in standard formalization is finite, and no finite language is the set Θ of a theory (σ, Θ) in standard formalization. | T4.2 |
| III, continued. "this is because every theory in standard formalization as defined in Undecidable Theories carries the infinite language of classical first order predicate logic with equality" | For every signature σ the sentences λₙ (n ∈ ℕ) are pairwise distinct members of Λ(σ); hence Sent(σ) and Λ(σ) are infinite. For every theory (σ, Θ) in standard formalization, Λ(σ) ⊆ Θ. | P4.1 |
| III, continued. "such that every finite theory has to be formalized in a non-classical finite first order logic." | For every signature σ and every finite X ⊆ Sent(σ): X is a theory of no classical consequence system; X is a theory of the finite first-order logic Tr(X), and Tr(X) is language-non-classical; X is finitely axiomatizable in Tr(X), and X ≠ Cn(X). | C5.22 |
| IV. "formal signatures being finite or infinite is related to the relative finiteness of theories in standard formalization" | For every signature σ the following are equivalent: σ is finite; Sent(σ) is relatively finite; every theory in standard formalization over σ is relatively finite; some theory in standard formalization over σ is relatively finite. No theory over σ is finite, whether or not these hold. | C4.13 |
| V. "but no theory in standard formalization is a finite theory regardless of whether it has a finite theoretical (non-logical) signature." | For every signature σ, finite, infinite or empty, and every theory (σ, Θ) in standard formalization: Λ(σ) ⊆ Θ, and Θ is infinite. Hence no theory in standard formalization is finite, and no finite language is the set Θ of a theory (σ, Θ) in standard formalization. | T4.2 |
| VI. "A finitely axiomatizable theory is not a finite theory" | Every finitely axiomatizable theory in standard formalization is infinite; for every signature σ the theories (σ, Λ(σ)) and Inc(σ) are finitely axiomatizable. | P4.14(3) |
| VI, continued. "though obviously every finite theory is finitely axiomatizable in some logic." | In every consequence system every finite theory is finitely axiomatizable. | P4.14(1) |
| Conjecture. "all inconsistent theories are at most inessentially infinite such that they can be reduced to a finite theory" | For every r ∈ {c, h, eh, t}, in every consequence system the inconsistent theory is at most inessentially infinite (r); for r ∈ {h, eh}, with respect to every connective type that the system carries. | K8.1; proof: T8.3 |

*Metalanguage remark on these notes.* The following table restates further theorems, which are different statements from those above. In particular X3.10, C8.5 and T8.7 are about contradictory theories (D3.5), not about inconsistent theories (D1.12); the two notions coincide in explosive systems (P3.6) but not in LP (C3.11).

| block | object-language statement |
|---|---|
| P1.16(2) | If σ contains a predicate symbol of rank ≥ 2, then Λ(σ) ∩ Sent⁻(σ) and Λ(σ) are undecidable. |
| P5.2(2) | The restriction of a consequence system (S, C) to a finite theory X of it is a finite consequence system, and X is a theory of it; hence a language is a finite theory of some consequence system iff it is a theory of some finite consequence system. |
| P3.6(2) | A consequence system with negation is explosive iff each of its contradictory theories is inconsistent; in an explosive system every contradictory theory is decidable. |
| X3.10 | For σ = {R, P} with R binary and P unary, θ := ∀v₀P(v₀) and Ξ := CnLP({(θ ∧ ¬θ)}): Ξ is a contradictory, consistent and undecidable theory of (Sent⁻(σ), CnLP), and for every φ ∈ Sent⁻(σ) in which P does not occur, φ ∈ Ξ iff φ ∈ Λ(σ). |
| T6.3 | For a classical theory T = (σ, Θ): T is finitely axiomatizable iff some theory of Tr(S), for some fragment S of σ, generates T; if a theory Y of Tr(S) generates T, then Y is finite, Θ is infinite, and Y = T ∩ S ≠ Θ. |
| T7.5 | A theory T of a consequence system is c-reducible iff T is decidable; every decidable T is c-reducible to the theory {⊤} of 𝔏₂; hence an infinite T is essentially infinite (c) iff T is undecidable. |
| T7.7 | A classical theory T = (σ, Θ) is h-reducible iff B(0, T) is finite; then φ ↦ q(T, φ) is an h-reduction of Θ to the theory {1} of (R(T), Fg). |
| T7.8 | A classical theory T = (σ, Θ) is t-reducible iff B(0, T) is finite; then φ ↦ q(T, φ) is a t-reduction of Θ to {1}. |
| T7.17(3) | For an extension T′ of PA over σₐ the following are equivalent: T′ = Inc(σₐ); T′ is decidable; T′ is finitely axiomatizable; T′ is c-reducible; T′ is eh-reducible. |
| C8.5 | Every explosive consequence system with negation has reducible contradictions (r), that is, each of its contradictory theories is at most inessentially infinite (r), for every r ∈ {c, h, eh, t}. |
| T8.7 | Let σ = {R, P}, θ and Ξ be as in X3.10. Then Ξ = CnLP({θ, ¬θ}); Ξ is contradictory, consistent and essentially infinite (c); no h-reduction of Ξ exists for any type containing ¬ and ∨ that Sent⁻(σ) carries by formation; Ξ is not t-reducible. Hence (Sent⁻(σ), CnLP, ¬), taken with τ₀, does not have reducible contradictions (r) for any r ∈ {c, h, eh, t}. |
| P8.12(2), (3) | For σ without operation symbols and a theory Y of (Sent⁻(σ), CnLP): Y is h-reducible iff Y = ThLP(M₁) ∩ … ∩ ThLP(Mₖ) for some k ≥ 1 and LP-structures M₁, …, Mₖ; Y is t-reducible iff only finitely many sets of the form ThLP(M) include Y; every t-reducible Y is h-reducible. |

*Metalanguage remark on these notes.* The following table lists the files with their subjects and principal blocks.

| file | subject | principal blocks |
|---|---|---|
| 01 | computability, languages, standard formalization, algebras, consequence systems | D1.8, D1.9, D1.12, P1.13, P1.16 |
| 02 | finite languages | P2.1, P2.4, P2.6, P2.9 |
| 03 | inconsistent theories, contradictory theories, the logic LP | P3.2, P3.6, D3.7, X3.10, C3.11 |
| 04 | infinitude of theories in standard formalization, bounded fragments, non-classical consequence systems, relative finiteness | T4.2, P4.6, P4.9, C4.11, C4.13, P4.14 |
| 05 | finite first-order logics | P5.2, D5.6, T5.10, T5.15, P5.17, P5.20, C5.22 |
| 06 | traces, generation by finite theories, finite structures, Lindenbaum algebras | T6.3, P6.7, T6.11, P6.13, C6.15 |
| 07 | reductions to finite theories | D7.4, T7.5, T7.7, T7.8, T7.17, T7.18 |
| 08 | the conjecture and its proof; contradictory theories in LP | K8.1, T8.3, C8.4, T8.7, P8.12, C8.13 |
| 09 | open problems, sources | O9.1 to O9.3 |

*Metalanguage remark on these notes.* The following table lists notation and terms, each with the block that defines it.

| symbol or term | meaning | block |
|---|---|---|
| ℕ, card(X), P(X), Wₑ, Dᵤ, K | naturals, cardinality, power set, e-th recursively enumerable set, finite set with canonical index u, halting set | D1.1 |
| Σ, Σ∗, ε, ≤ₘ | alphabet, strings, empty string, many-one reducibility | D1.3 |
| σ, Tm, Fm, Sent, Sent⁻ | signature, terms, formulas, sentences, identity-free sentences | D1.4 |
| ⊨, Th(A) | satisfaction, theory of a structure | D1.5 |
| H, ⊢, Cn, Λ(σ) | calculus, derivability, consequence, valid sentences | D1.6 |
| T = (σ, Θ), Inc(σ) | theory in standard formalization (classical theory), inconsistent theory over σ | D1.8, D1.9 |
| λₙ, ⊤, ⊥ | identity sentences, truth, falsity | D1.10 |
| ≡ (mod T), B(n, T), B(ω, T), Fg | equivalence, Lindenbaum algebras, generated filter | D1.11 |
| (S, C); finite, finitely axiomatizable, inconsistent theory | consequence system and its theories | D1.12 |
| contradictory, explosive, paraconsistent | consequence systems with negation; their contradictory theories; explosive and paraconsistent systems | D3.5 |
| LP, val, ≤i, ThLP, CnLP | the logic LP | D3.7 |
| Fm(σ; k, d, t), Sent(σ; k, d, t) | bounded fragments | D4.4 |
| classical, language-non-classical, consequence-non-classical | kinds of consequence systems | D4.10 |
| relatively finite | finite intersection with every Sent(σ; k, d, t), k, d, t ∈ ℕ | D4.12 |
| fragment; Tr, Bd, In, 𝔏₁, 𝔏₂ | finite subset of Sent(σ); trace, bounded and internal systems on a fragment; the trace systems on {⊥} and {⊤, ⊥} | D5.3, D5.4 |
| finite first-order logic | sound finite consequence system on a fragment | D5.6 |
| qr, Fmᵣ, Sentᵣ, Q(σ, r), Cs(A, k) | quantifier rank, quotient logic, cylindric set algebra | D5.13, D5.16, D5.19 |
| trace, base, generates | relations between a theory and a fragment | D6.1 |
| σₐ, 𝔑, Q, PA | arithmetic | D6.5 |
| 𝔽(n), 𝔽(∀), 𝔽(ω), 𝔽(⊥) | classes of theories with finite Lindenbaum algebras | C6.15 |
| τ, τ₀; c-, h-, eh-, t-reduction; r-reducible; essentially, inessentially, at most inessentially infinite (r) | connective types; reductions to finite theories | D7.1, D7.2, D7.4 |
| R(T), q(T, φ) | quotient set of a theory and quotient map | D7.6 |
| essentially not finitely axiomatizable | consistent, and no consistent extension is finitely axiomatizable | D7.13 |
| reducible contradictions (r) | property of consequence systems with negation | D8.2 |
| σ±, φ⁺, φ⁻, M±, Ex(R) | classical translation of LP | D8.11 |
