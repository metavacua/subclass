# 7 Finite first-order logics

> Metalanguage remark. Each item informally states the declaration it names
> in section 7 of [`FiniteTheories.lean`](FiniteTheories.lean#L531).

`L` is a first-order signature. A finite first-order logic over `L` is a
logic on a finite set of `L`-sentences. Other terms are as in notes 2 to 6.

## Definitions

- `FirstOrder.Language.FinFOL L`: a finite set `sent` of `L`-sentences with
  a logic `C` on it.
- `FinFOL.fragment F`: the restriction of `Cn L` to a finite set `F`.
- `FinFOL.discrete F`: the identity logic on a finite set `F`.

## Metatheorems

For every signature `L`:

- `FinFOL.exists_valid_notMem`: every finite first-order logic over `L`
  lacks some valid sentence.
- `FinFOL.exists_theorems_ne`: if a finite set `F` contains a valid
  sentence, `discrete F` and `fragment F` have different theorems.
- `FinFOL.exists_theory`: every finite set of `L`-sentences is a theory,
  not inconsistent, of some finite first-order logic over `L`.
- `FinFOL.exists_pf_iff`: for every finite first-order logic over `L`,
  some finite list of rule instances has proof terms for exactly its
  valid sequents (note 4).
- `ruleLogic_ne_Cn`: for no finite list `R` of rule instances on
  `L`-sentences is `ruleLogic R` equal to `Cn L`.
- `contradictory_not_inconsistent`: for every finite list `R` of rule
  instances on `L`-sentences and every `L`-sentence `θ`, the theory of
  `ruleLogic R` axiomatized by `θ` and `¬θ` is contradictory for negation
  and not inconsistent.
