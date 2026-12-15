# 8 Connectives

> Metalanguage remark. Each item informally states the declaration it names
> in section 8 of [`FiniteTheories.lean`](FiniteTheories.lean#L587).

`L` is a first-order signature. `FirstOrder.Language.mpLogic L` is the
logic that maps a set `X` of `L`-sentences to the least superset of `X`
closed under modus ponens. Other terms are as in notes 2 and 6.

## Metatheorems

For every signature `L` and logic `C` on `L`-sentences:

- `not_implicative_of_finite`: if `C` has a finite theory, `C` is not
  implicative for `→`.
- `not_adjunctive_of_finite`: if `C` has a finite nonempty theory, `C` is
  not adjunctive for `⊓`.
- `mpLogic_spec`: `ψ ∈ mpLogic L {φ, φ → ψ}` for all `L`-sentences `φ` and
  `ψ`, and every finite set of `L`-sentences generates a finite theory of
  `mpLogic L`.
