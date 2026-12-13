# Finite theories in non-classical finite first-order logics

*Metalanguage remark.* Scope: formalization of finite theories as theories of finite consequence systems on fragments of first-order languages, decidability of finite languages and of inconsistent theories, and reducibility of inconsistent theories to finite theories.

*Metalanguage remark.* Levels. L: the formal languages under study (Sent(σ) and its fragments). N: the object language of the notes, the mathematical language of the typed blocks (D, P, L, T, C, E, X, K, O) and their proofs. M: the metalanguage, i.e. statements about N-blocks, their sources, their status and the reading conventions. Every M-statement in files 01 to 09 carries the label "Metalanguage remark.".

*Metalanguage remark.* File names, headings, block labels, block names, cross-references and bracketed source keys are apparatus without object-language content. Block types: D definition, P proposition, L lemma, T theorem, C corollary, E example, X counterexample, K conjecture, O open problem. A label is the type letter, the file number, a point and a running counter per file; a proof begins with Proof. and ends with ∎.

*Metalanguage remark.* Source statements, formal counterparts and status as established in files 01 to 08; "Undecidable Theories" is [TMR53].

| source statement | formal counterpart | status |
|---|---|---|
| I. "All finite languages are decidable." | P2.1, P2.8 | proved in the reading "finite set of strings" (P2.1); refuted in the reading "Λ(σ) for a finite signature σ with a predicate symbol of rank ≥ 2" (P1.16(2)) |
| II. "All inconsistent theories are decidable." | P3.2, C3.11 | proved in the reading D1.9 (P3.2) and for trivial and for ¬-inconsistent theories of explosive systems (C3.11(1), (2)); refuted in the reading "¬-inconsistent theory of first-order LP" (X3.10, C3.11(3)) |
| III. "No classical first order theory corresponds to a finite language; there are no classical finite order theories; this is because every theory in standard formalization as defined in Undecidable Theories carries the infinite language of classical first order predicate logic with equality such that every finite theory has to be formalized in a non-classical finite first order logic." | T4.2, C4.11, P4.1, T6.3 | proved in the reading "the sentence set of every classical theory is infinite, and every consequence system with a finite theory is non-classical" (T4.2, C4.11(1), (2)); refuted in the reading "every classical theory has an infinite signature" (D6.5, P6.10) |
| Conjecture. "all inconsistent theories are at most inessentially infinite such that they can be reduced to a finite theory" | K8.1, D8.2, C8.13 | proved in the reading D1.9 (C8.4), for trivial theories (T8.3) and for ¬-inconsistent theories of explosive systems (C8.5); refuted in the reading "¬-inconsistent theory of first-order LP" (T8.7) |

*Metalanguage remark.* Index of files.

| file | subject | principal blocks |
|---|---|---|
| 01 | computability, languages, standard formalization, algebras, consequence systems | D1.4, D1.6, D1.9, D1.12, P1.16, P1.17 |
| 02 | finite languages, automata, finite relations | P2.1, P2.4, P2.6, P2.8, P2.9 |
| 03 | inconsistent theories, explosion, LP | P3.2, C3.3, P3.4, D3.7, X3.10, C3.11 |
| 04 | infinitude of classical theories, bounded fragments | T4.2, D4.4, P4.6, P4.9, D4.10, C4.11 |
| 05 | finite first-order logics, quotient logics, cylindric logics | D5.6, T5.10, T5.11, C5.12, T5.15, P5.17, P5.20, C5.21 |
| 06 | finite theories, finite structures, Lindenbaum algebras | T6.3, P6.7, T6.11, P6.13, T6.14, C6.15 |
| 07 | reductions of theories to finite theories | D7.4, T7.5, T7.7, T7.8, C7.9, P7.12, T7.15, T7.17, T7.18 |
| 08 | the conjecture, positive results, failure in LP, reducibility of LP-theories | K8.1, D8.2, T8.3, C8.4, C8.5, T8.7, T8.10, P8.12, C8.13 |
| 09 | open problems, sources | O9.1 to O9.4 |

*Metalanguage remark.* Notation used.

| symbol | meaning | block |
|---|---|---|
| ℕ, card(X), P(X) | naturals, cardinality, power set | D1.1 |
| Σ, Σ∗, ε, ≤ₘ | alphabet, strings, empty string, many-one reducibility | D1.3 |
| Wₑ, Dᵤ, K | e-th r.e. set, finite set of canonical index u, halting set | D1.1 |
| σ, Tm, Fm, Sent, Sent⁻ | signature, terms, formulas, sentences, identity-free sentences | D1.4 |
| ⊨, Th(A) | satisfaction, theory of a structure | D1.5 |
| H, ⊢, Cn, Λ(σ) | calculus, derivability, consequence, valid sentences | D1.6 |
| T = (σ, Θ), Inc(σ) | classical theory, inconsistent theory | D1.8, D1.9 |
| λₙ, ⊤, ⊥ | identity sentences, truth, falsity | D1.10 |
| ≡ (mod T), B(n, T), Fg | equivalence, Lindenbaum algebra, generated filter | D1.11 |
| (S, C), theory, trivial theory | consequence system | D1.12 |
| LP, val, ≤i, ThLP, CnLP | paraconsistent logic LP | D3.7 |
| Fm(σ; k, d, t), Sent(σ; k, d, t) | bounded fragments | D4.4 |
| Tr, Bd, In, 𝔏₁, 𝔏₂ | trace, bounded and internal systems, two-sentence systems | D5.4 |
| qr, Fmᵣ, Sentᵣ, Q(σ, r), Cs(A, k) | quantifier rank, quotient logic, cylindric set algebra | D5.13, D5.16, D5.19 |
| 𝔽(n), 𝔽(∀), 𝔽(ω), 𝔽(⊥) | finiteness classes | C6.15 |
| r-reducible, essentially and inessentially infinite (r) | reducibility to finite theories | D7.4 |
| a-finite | finitely axiomatizable | D7.13 |
| K⊤(r), K¬(r, 𝒞) | formal readings of the conjecture | D8.2 |
| σ±, φ⁺, φ⁻, M±, Ex(R) | classical translation of LP | D8.11 |
