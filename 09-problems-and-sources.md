# 09 Open problems and sources

*Metalanguage remark on this file.* Scope: questions not answered in files 01 to 08, and the list of sources.

## Open problems

**O9.1 (Reducible theories of LP).** Let σ be finite without operation symbols and contain a predicate symbol of rank ≥ 2. Characterize the LP-structures M for which only finitely many sets of the form ThLP(N) include ThLP(M); characterize the θ ∈ Sent⁻(σ) for which CnLP({θ, ¬θ}) is decidable, and those for which it is h-reducible. *Metalanguage remark on O9.1.* M7.13(2), (3) characterize the h-reducible and the t-reducible theories of (Sent⁻(σ), CnLP); M2.18 characterizes the c-reducible ones.

**O9.2 (Threshold for internal derivability).** Let σ be finite with unary predicate symbols only and without operation symbols. For k, d ∈ ℕ let w(k, d) be the least w ≥ max(k, d) such that for every S ⊆ Sent(σ; k, d, 0) and every X ⊆ S with Cn(X) = Sent(σ), the In(S, Fm(σ; w, w, 0))-closure of X is S; such a w exists, since there are finitely many such pairs (S, X) (L4.11(2)), every member of S is the last member of a derivation from X (D3.6), and every derivation lies within Fm(σ; w, w, 0) for all sufficiently large w; w(k, d) depends on the calculus H. Determine w(k, d); decide whether w(k, d) is bounded by a polynomial in k and d. *Metalanguage remark on O9.2.* X6.25 gives S and X with Cn(X) = Sent(σ) for which the In(S, S)-closure of X is not S.

**O9.3 (Finite quotients of k-variable fragments).** Let σ be finite and, for k ≥ 1, 𝔽ᵏ := {T : Fm(σ; k, ∞, ∞)/≡ (mod T) is finite}, T ranging over the classical theories over σ; a complete consistent T with a model A belongs to 𝔽ᵏ iff Cs(A, k) is finite (M6.16(2) and the proof of C5.5(2)). Characterize the complete consistent T ∈ ⋂ₖ 𝔽ᵏ with an infinite model by a property of their countable models, in analogy to M5.7.

## Sources

*Metalanguage remark on the source list.* Read in full: [Ehr61], [Mos52], [RN52]; in part: [Agda]. Cited from the reviews named in the remarks: [Mon61], [TMR53]. Of the other sources only records, abstracts and reviews were seen; what is cited from them is unchecked against their texts. No record found gives the title and pages of [How80].

- [Acz77] Aczel. An introduction to inductive definitions. In: Barwise (ed.), Handbook of Mathematical Logic, North-Holland, 1977, pp. 739-782.
- [Agda] The Agda Team. Agda 2.6.3 documentation. agda.readthedocs.io/en/v2.6.3/, 2023.
- [CF58] Curry, Feys. Combinatory Logic, vol. I. North-Holland, 1958.
- [CK90] Chang, Keisler. Model Theory, 3rd ed. North-Holland, 1990.
- [Chu36] Church. A note on the Entscheidungsproblem. J. Symbolic Logic 1, 1936, pp. 40-41, correction pp. 101-102.
- [Dun76] Dunn. Intuitive semantics for first-degree entailments and 'coupled trees'. Philosophical Studies 29(3), 1976, pp. 149-168.
- [Dun79] Dunn. A theorem in 3-valued model theory with connections to number theory, type theory, and relevant logic. Studia Logica 38, 1979, pp. 149-169.
- [EF95] Ebbinghaus, Flum. Finite Model Theory. Springer, 1995.
- [Ehr61] Ehrenfeucht. An application of games to the completeness problem for formalized theories. Fund. Math. 49, 1961, pp. 129-141.
- [Fra54] Fraïssé. Sur quelques classifications des systèmes de relations. Publ. Sci. Univ. Alger, Sér. A 1, 1954 (published 1955), pp. 35-182.
- [HHM02] Hirsch, Hodkinson, Maddux. Provability with finitely many variables. Bull. Symbolic Logic 8(3), 2002, pp. 348-379.
- [HMT71] Henkin, Monk, Tarski. Cylindric Algebras, Part I. North-Holland, 1971.
- [HU79] Hopcroft, Ullman. Introduction to Automata Theory, Languages, and Computation. Addison-Wesley, 1979.
- [Hin65] Hintikka. Distributive normal forms in first-order logic. In: Crossley, Dummett (eds.), Formal Systems and Recursive Functions, North-Holland, 1965, pp. 48-91.
- [Hod93] Hodges. Model Theory. Cambridge University Press, 1993.
- [How80] Howard. The formulae-as-types notion of construction. In: Seldin, Hindley (eds.), To H. B. Curry: Essays on Combinatory Logic, Lambda Calculus and Formalism, Academic Press, 1980, pp. 479-490.
- [Kal36] Kalmár. Zurückführung des Entscheidungsproblems auf den Fall von Formeln mit einer einzigen, binären, Funktionsvariablen. Compositio Math. 4, 1936/37, pp. 137-144.
- [MM84] Meyer, Mortensen. Inconsistent models for relevant arithmetics. J. Symbolic Logic 49(3), 1984, pp. 917-929.
- [Mon61] Montague. Semantical closure and non-finite axiomatizability I. In: Infinitistic Methods, PWN/Pergamon, 1961, pp. 45-69.
- [Mos52] Mostowski. On models of axiomatic systems. Fund. Math. 39, 1952 (published 1953), pp. 133-158.
- [Nel49] Nelson. Constructible falsity. J. Symbolic Logic 14(1), 1949, pp. 16-26.
- [Par71] Parikh. Existence and feasibility in arithmetic. J. Symbolic Logic 36(3), 1971, pp. 494-508.
- [Pra65] Prawitz. Natural Deduction: A Proof-Theoretical Study. Almqvist & Wiksell, 1965.
- [Pri79] Priest. The logic of paradox. J. Philosophical Logic 8, 1979, pp. 219-241.
- [Pri91] Priest. Minimally inconsistent LP. Studia Logica 50, 1991, pp. 321-331.
- [Pri97] Priest. Inconsistent models of arithmetic, Part I: finite models. J. Philosophical Logic 26(2), 1997, pp. 223-235.
- [RN52] Ryll-Nardzewski. The role of the axiom of induction in elementary arithmetic. Fund. Math. 39, 1952 (published 1953), pp. 239-263.
- [RN59] Ryll-Nardzewski. On the categoricity in power ≤ ℵ₀. Bull. Acad. Polon. Sci. Sér. Sci. Math. Astr. Phys. 7, 1959, pp. 545-548.
- [Rog67] Rogers. Theory of Recursive Functions and Effective Computability. McGraw-Hill, 1967.
- [TMR53] Tarski, in collaboration with Mostowski and Robinson. Undecidable Theories. North-Holland, 1953.
- [Tar30a] Tarski. Über einige fundamentale Begriffe der Metamathematik. C. R. Soc. Sci. Lett. Varsovie, Cl. III, 23, 1930 (published 1931), pp. 22-29. English translation in: Logic, Semantics, Metamathematics, Clarendon Press, 1956.
- [Tar30b] Tarski. Fundamentale Begriffe der Methodologie der deduktiven Wissenschaften. I. Monatshefte Math. Phys. 37, 1930, pp. 361-404. English translation in: Logic, Semantics, Metamathematics, Clarendon Press, 1956.
- [Tra50] Trakhtenbrot. Impossibility of an algorithm for the decision problem in finite classes (Russian). Doklady Akad. Nauk SSSR 70, 1950, pp. 569-572. English translation: Amer. Math. Soc. Transl. (2) 23, 1963, pp. 1-5.
