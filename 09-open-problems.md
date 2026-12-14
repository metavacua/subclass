# 09 Unproved propositions, open problems, sources

**U**: unproved proposition; no proof is given and no theorem status is
claimed. **I**: imported theorem. **R**: metalanguage remark. **O**: open
problem. Names and labels refer to files `01` to `08`.

**U9.1.** For every signature `σ`, set `X` of sentences and sentence `φ` of
`Sent σ`: `Prf σ X φ` (D4.4) has an element iff `φ` is true in every non-empty
two-valued structure for `σ` in which every member of `X` is true.

**U9.2.** Let the depth of a term or formula be one more than the greatest
depth of its immediate subterms and subformulas, and 1 if it has none. If
`Fn σ` and `Pr σ` are finite, then for all `n` and `d` the formulas of
`Fm σ n` of depth at most `d` form a finite set. If `Fn σ` or `Pr σ` is not
finite, the formulas of `Fm σ 1` of depth at most 3 do not form a finite set.

**I9.3.** Imported theorem. Logic and language: Lean 4. Theory: Mathlib at
commit `d13cbaa0e93b11069dfc3646e04aa9e004ab2e54`. Proof:
`ComputablePred.halting_problem` in `Mathlib/Computability/Halting.lean`,
stated in the namespace `ComputablePred` with `Nat.Partrec.Code` open:

```lean
theorem halting_problem (n) : ¬ComputablePred fun c => (eval c n).Dom
```

**R9.4.** Metalanguage remark on I9.3, M7.9 and U9.5. A theorem of A1 to A8 of
the form `Decidable X` exhibits a program that decides `X`. That a set is not
decidable is a statement about a model of computation, as in I9.3, and no
theorem of A1 to A8 has this form; M7.9 is a relative statement.

**U9.5.** There is a set `A` of numbers, definable in A7, such that no closed
term of A7 has the type `∀ n → Dec (A n → ⊥)`. Then, by `redA` (M7.9), no
closed term of A7 has the type `FinRed (TA A)`: the contradictory theory
`TA A` has no reduction to a finite theory that is definable in A7.

**O9.6.** Which theories in standard formalization, other than the
inconsistent ones (M6.3), have a conservative reduction to a finite theory
(D6.1)?

## Sources

- [Agda] Agda, version 2.6.3. The checker of the systems A1 to A8.
- [Mathlib] Mathlib for Lean 4, commit
  `d13cbaa0e93b11069dfc3646e04aa9e004ab2e54`. Theory of I9.3.
- [TMR53] A. Tarski, A. Mostowski, R. M. Robinson. Undecidable Theories.
  North-Holland, Amsterdam, 1953. Origin of the term "standard formalization";
  quoted in R4.2.
