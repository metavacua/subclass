# 4 Sequents, proof terms and proof search

> Metalanguage remark. Each item informally states the declaration it names
> in section 4 of [`FiniteTheories.lean`](FiniteTheories.lean#L320).

`S` is a type of sentences. A sequent `Γ ⊢ φ` has a list `Γ` of hypotheses
and a sentence `φ`; `R` is a list of rule instances. Other terms are as in
notes 2 and 3.

## Definitions

- `Rule S`: a rule instance, with a list `prem` of premises and a
  conclusion `concl`.
- `Pf R Γ φ`: the type of proof terms of `Γ ⊢ φ` from `R`; `hyp` proves
  each hypothesis (the reflexive axiom) and `app r` applies an instance
  `r` in `R` to proof terms of its premises.
- `Pf.bind`: given proof terms of `Δ ⊢ ψ` for each `ψ` in `Γ`, maps proof
  terms of `Γ ⊢ φ` to proof terms of `Δ ⊢ φ` (cut as substitution).
- `Pf.mono`: maps proof terms from `R` to proof terms from any list
  containing `R`.
- `ruleLogic R`: the logic that maps `X` to the least superset of `X`
  closed under the instances in `R`.
- `search R Γ φ`: backward proof search, for decidable equality: true
  exactly when `φ` is in `Γ` or some instance `r` in `R` concludes `φ` and
  `search` from `R` without `r` is true for each premise of `r`.

## Metatheorems

For every type `S`, list `R`, list `Γ` and sentence `φ`:

- `nonempty_pf_iff`: a proof term of `Γ ⊢ φ` from `R` exists if and only
  if `Γ ⊢ φ` is valid in `ruleLogic R`.
- `search_iff`: if equality of sentences is decidable, `search R Γ φ` is
  true if and only if a proof term of `Γ ⊢ φ` from `R` exists.
- `decidable_nonempty_pf`: if equality of sentences is decidable, the
  existence of a proof term of `Γ ⊢ φ` from `R` is decidable.
- `finite_ruleLogic`: for every finite set `X`, `ruleLogic R X` is finite.
- `not_inconsistent_of_finAx`: if `S` is infinite, no finitely
  axiomatizable theory of `ruleLogic R` is inconsistent.
- `exists_ruleLogic_eq`: if `S` is finite, every logic on `S` is
  `ruleLogic R` for some list `R`.
- `exists_pf_iff`: if `S` is finite, for every logic `C` on `S` some list
  `R` has proof terms for exactly the sequents valid in `C`.
