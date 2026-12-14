# Finite theories in non-classical finite first-order logics

*Metalanguage remark on these notes.* Four levels are distinguished. Level L: the formal languages under study, namely the sets S of consequence systems, among them Sent(σ), its fragments, Sent⁻(σ) and Ty(A). Level N: the object language of the notes, the mathematical language of the blocks and their proofs; proofs at level N use classical logic and set theory. Level A: the code in the blocks marked `agda`, which states and proves parts of blocks in the type theory of Agda. Level M: the metalanguage, which contains statements about blocks, code, sources, terms and layout. This file belongs to M, except for the table columns headed "object-language statement", which restate blocks.

*Metalanguage remark on these notes.* Files 01 to 09 consist of blocks. A block is a paragraph that begins with a label: a type letter, the file number, a point, a counter, and a name in parentheses. The types are: D definition; S system, which names a theory, a consequence system, a structure or a calculus; T theorem of a named system, which states that a sentence is a theorem of it or is satisfied in it, that a term has a type in it, or that a formula has a value in it; M metatheorem, a statement about a class of languages, systems or theories that is named in the block or in the scope remark of its file; L lemma; C corollary; X counterexample; K conjecture; O open problem. A proof begins with "Proof." and ends with ∎; later paragraphs of a long proof begin with "Proof (continued).". A block of type T, M, L, C or X without a proof is taken from the source named in its remark. Every reference is to an earlier block. Headings, labels, block names, references and bracketed source keys carry no N-content.

*Metalanguage remark on these notes.* Every M-statement begins with "Metalanguage remark on", followed in files 01 to 09 by the labels of the blocks it annotates, by "this file" for the scope of a file, or by "the source list" in file 09, and in README.md by "these notes". A remark on blocks stands in the paragraph of the last of them or directly after it. It gives a source, related literature, the origin of a term, a convention, the relation of the block to another block, the source statement that the block formalizes, or the code that formalizes the block.

*Metalanguage remark on these notes.* Files 01, 02, 07 and 08 are literate Agda files. Their blocks marked `agda` are checked by Agda 2.6.3 [Agda] with the option `--safe`: the command `agda 08-finite-curry-howard.lagda.md` checks all four files. A block marked `text` displays strings of level L and is not checked. A name in backquotes denotes a definition in the code of the same or an earlier file. Level A is constructive: a set X ⊆ S is a predicate on a type S, a computable map is a function, and a decision procedure for X is a function of type `∀ φ → Dec (X φ)`. Code proves what its types state under these representations; no other part of the notes is machine-checked.

*Metalanguage remark on these notes.* The notes formalize the informal statements quoted in the following table, called source statements I to IX and the Conjecture. Each row contains one source statement, or one clause of it, and the blocks that formalize it. Terms are used as defined in the notes: "finite", "finitely axiomatizable" and "inconsistent" in D2.1 and D3.8, "contradictory" in D2.2, "standard formalization" in D3.7, "relatively finite" in D4.13, "non-classical" in D6.1, "finite first-order logic" in D6.6, "at most inessentially infinite (r)" in D2.17. "Undecidable Theories" is [TMR53].

| source statement | object-language statement | block |
|---|---|---|
| I. "All finite languages are decidable." | Every finite language over an alphabet Σ is decidable; every finite subset of ℕ is decidable. | M1.4 |
| II. "All inconsistent theories are decidable." | For all consequence systems: the inconsistent theory S of (S, C) is decidable. For standard formalization: every inconsistent theory in standard formalization is decidable. | M2.3(1); M4.7 |
| III. "No classical first order theory corresponds to a finite language; there are no classical finite order theories;" | For every signature σ, finite, infinite or empty, and every theory (σ, Θ) in standard formalization: Λ(σ) ⊆ Θ, and Θ is infinite. | M4.10 |
| III, continued. "this is because every theory in standard formalization as defined in Undecidable Theories carries the infinite language of classical first order predicate logic with equality" | For every signature σ and every n ∈ ℕ, the sentences λₙ, ¬²ⁿ⊤, ιₙ and νₙ are theorems of the logic (σ, Λ(σ)), hence of every theory (σ, Θ) in standard formalization; the members of each family are pairwise distinct. | T3.14; M4.10 |
| III, continued. "such that every finite theory has to be formalized in a non-classical finite first order logic." | For every signature σ and every finite X ⊆ Sent(σ): X is a theory of no classical consequence system; X is a theory of the finite first-order logic Tr(X), and Tr(X) is language-non-classical; X is finitely axiomatizable in Tr(X), and X ≠ Cn(X). | C6.18 |
| IV. "formal signatures being finite or infinite is related to the relative finiteness of theories in standard formalization" | For every signature σ the following are equivalent: σ is finite; Sent(σ) is relatively finite; every theory in standard formalization over σ is relatively finite; some theory in standard formalization over σ is relatively finite. | C4.14 |
| V. "but no theory in standard formalization is a finite theory regardless of whether it has a finite theoretical (non-logical) signature." | No theory in standard formalization is finite, and no finite language is the set Θ of a theory (σ, Θ) in standard formalization. | M4.10 |
| VI. "A finitely axiomatizable theory is not a finite theory though obviously every finite theory is finitely axiomatizable in some logic." | Every finitely axiomatizable theory in standard formalization is infinite. For every consequence system (S, C), every finite theory of (S, C) is finitely axiomatizable. | M4.15(2); M2.4 |
| VII. ""Inconsistent theory" for theories in standard formalization is defined in such a way that contradictory theory and inconsistent theory are roughly the same thing." | For every signature σ and every theory T in standard formalization: T = Inc(σ) iff φ ∈ T and ¬φ ∈ T for some φ ∈ Sent(σ). | M4.6 |
| VIII. "Paraconsistent theories in general do not satisfy that classical equivalence such that we can distinguish inconsistent theories from contradictory theories." | A consequence system with negation is explosive iff each of its contradictory theories is inconsistent. For σ = {R, P}, the theories Ξ and ThLP(J) of (Sent⁻(σ), CnLP, ¬) are contradictory and consistent. | M2.3(2); C7.7(2) |
| IX. "Formalize finite curry-howard correspondence." | For every finite consequence system (S, C): φ ∈ C(X) iff Pf(K₀(C), X, φ) ≠ ∅, with K₀(C) finite; a member is found by a finite search. For minimal implicational logic: there are computable maps between Pf(HM, X, φ) and NM(Γ, φ). For LP-structures M with finite domain: Ver(M, φ, s) ≠ ∅ iff val(M, φ, s) ∈ {t, b}, and Fal(M, φ, s) ≠ ∅ iff val(M, φ, s) ∈ {f, b}. | M8.3, M8.4; M8.8; M8.14 |
| Conjecture. "all inconsistent theories are at most inessentially infinite such that they can be reduced to a finite theory" | For every r ∈ {c, h, eh, t}, in every consequence system the inconsistent theory is at most inessentially infinite (r); for r ∈ {h, eh}, with respect to every connective type that the system carries. | K2.20; proof: M2.21 |

*Metalanguage remark on these notes.* The following table restates, for each class of systems, the blocks on inconsistent theories (D2.1) and on contradictory theories (D2.2). The first column names the class of systems, or in the last row the class of theories, over which the statement of the row is quantified.

| class of systems | object-language statement | block |
|---|---|---|
| all consequence systems (S, C) | The inconsistent theory S is decidable and r-reducible for every r ∈ {c, h, eh, t}; for r ∈ {h, eh}, with respect to every connective type that the system carries. | M2.3(1), M2.19, M2.21 |
| all consequence systems with negation | The system is explosive iff each of its contradictory theories is inconsistent; every explosive system has reducible contradictions (r). | M2.3(2), C2.23 |
| (Sent(σ), Cn, ¬), σ any signature | The system is explosive; Sent(σ) is its only contradictory theory and its only inconsistent theory. | M4.6 |
| (Sent⁻(σ), CnLP, ¬), σ = {R, P} | The system is paraconsistent; its theory Ξ is contradictory, consistent, undecidable and not r-reducible for any r ∈ {c, h, eh, t}; ThLP(J) is contradictory, consistent, eh-reducible and not t-reducible. | C7.7, M7.8, M7.13(4) |
| (Ty(A), CnM, ¬), A with at least two members | The system is paraconsistent; CnM({p, ¬p}) is a contradictory and consistent theory; CnJ is explosive. | M8.10 |
| theories ThLP(M), M with finite domain, σ = {R, P} | ThLP(M) is contradictory iff some sentence has a verification and a falsification, and inconsistent iff every sentence has a verification. | C8.17 |

*Metalanguage remark on these notes.* The following table lists the files with their subjects and principal blocks.

| file | subject | principal blocks |
|---|---|---|
| README.md | levels, format, source statements, scope table, notation | none |
| 01-languages.lagda.md | computability, finite languages, automata | M1.4, M1.7, M1.9, M1.11 |
| 02-consequence-systems.lagda.md | consequence systems, inconsistent and contradictory theories, reductions, the conjecture | D2.1, D2.2, M2.3, M2.7, D2.17, M2.18, M2.19, K2.20, M2.21 |
| 03-standard-formalization.md | languages, the calculus H, theories in standard formalization, named theories and structures and their theorems | D3.7, D3.8, S3.10 to S3.13, T3.14, T3.15 |
| 04-classical-metatheorems.md | metatheorems on all theories in standard formalization | M4.2, M4.5, M4.6, M4.7, M4.10, C4.14, M4.15, M4.19 |
| 05-classical-algebras-and-reductions.md | Lindenbaum algebras; reductions of classical theories | M5.4, C5.8, M5.10, M5.11, M5.16 |
| 06-finite-first-order-logics.md | finite first-order logics on fragments; traces of classical theories | C6.2, D6.6, M6.10, C6.18, M6.21 |
| 07-paraconsistent-theories.lagda.md | the logic LP; contradictory theories; reducibility in LP | D7.1, S7.4, T7.5, X7.6, C7.7, M7.8, M7.13 |
| 08-finite-curry-howard.lagda.md | proof terms of rule sets; minimal implicational logic; verifications in LP-structures | M8.3, M8.4, M8.8, M8.10, M8.12, M8.14, C8.17 |
| 09-problems-and-sources.md | open problems, sources | O9.1 to O9.3 |

*Metalanguage remark on these notes.* The following table lists notation and terms, each with the block that defines it.

| symbol or term | meaning | block |
|---|---|---|
| ℕ, card(X), P(X), Wₑ, Dᵤ, K | naturals, cardinality, power set, e-th recursively enumerable set, finite set with canonical index u, halting set | D1.1 |
| Σ, Σ∗, ε, ≤ₘ | alphabet, strings, empty string, many-one reducibility | D1.3 |
| (S, C); sentence, closure; finite, finitely axiomatizable, inconsistent theory | consequence system, its members, C(X), and its theories | D2.1 |
| contradictory, explosive, paraconsistent | consequence systems with negation and their contradictory theories | D2.2 |
| 𝔏₁(b), 𝔏₂(a, b); 𝔏₁, 𝔏₂ | consequence systems with one and with two sentences; the instances 𝔏₁(⊥), 𝔏₂(⊤, ⊥) | S2.8, S3.10 |
| Fg | generated filter of a Boolean algebra | D2.10 |
| τ, τ₀; c-, h-, eh-, t-reduction; r-reducible; essentially, inessentially, at most inessentially infinite (r) | connective types; reductions to theories of finite consequence systems | D2.14, D2.15, D2.17 |
| reducible contradictions (r) | property of consequence systems with negation | D2.22 |
| σ, Tm, Fm, Sent, Sent⁻ | signature, terms, formulas, sentences, identity-free sentences | D3.1 |
| ⊨, s(v/a), Th(A) | satisfaction, modified assignment, theory of a structure | D3.2 |
| λₙ, ⊤, ⊥, ιₙ, νₙ, εₘ | special sentences | D3.3 |
| Fm(σ; k, d, t), Sent(σ; k, d, t); qr, Fmᵣ, Sentᵣ | bounded fragments; quantifier rank | D3.4, D3.5 |
| H, ⊢, Cn, Λ(σ) | calculus, derivability, consequence, valid sentences | D3.6 |
| T = (σ, Θ), Inc(σ) | theory in standard formalization (classical theory); inconsistent theory over σ | D3.7, S3.10 |
| ≡ (mod T), B(n, T), B(ω, T) | equivalence modulo T, Lindenbaum algebras | D3.9 |
| σₐ, AQ, Q, PA, 𝔑 | arithmetic | S3.11, S3.12, S3.13 |
| relatively finite; essentially not finitely axiomatizable | properties of theories in standard formalization | D4.13, D4.18 |
| 𝔽(n), 𝔽(∀), 𝔽(ω), 𝔽(⊥); R(T), q(T, φ) | classes of theories with finite Lindenbaum algebras; quotient set and quotient map | C5.8, D5.9 |
| classical, language-non-classical, consequence-non-classical | kinds of consequence systems | D6.1 |
| fragment; Tr, Bd, In; finite first-order logic | finite subset of Sent(σ); trace, bounded and internal systems; sound finite consequence system on a fragment | D6.3, D6.4, D6.6 |
| Q(σ, r), Cs(A, k); trace, base, generates | quotient logic, cylindric set algebra; relations between a theory and a fragment | D6.12, D6.15, D6.19 |
| LP, val, ≤i, ThLP, CnLP; J, M•, θ, η | the logic LP; two LP-structures and two sentences | D7.1, S7.4 |
| σ±, φ⁺, φ⁻, M±, Ex(R) | classical translation of LP | D7.12 |
| rule set, Pf, Pv, ht, irredundant; K(C), K₀(C) | proof terms of rule sets; rule sets of a consequence system | D8.1, M8.3 |
| Ty(A), bot, ⇒, HM, NM, CnM; Nf, Ne; Seq(F), K(F) | minimal implicational logic; normal terms; sequents over a finite F | S8.6, M8.11, M8.12 |
| Ver, Fal | verification and falsification sets | D8.13 |
