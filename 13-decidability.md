# 13 Axiomatizability and decidability

> Metalanguage remark. Each item informally states the declaration it names
> in [`Decidability.lean`](Decidability.lean#L5).

`Code` is Mathlib's type of codes of partial recursive functions.
Membership in a set is decidable if it is computable. Other terms are as in
notes 1, 2, 6, 7 and 10.

## Definitions

- `Undecidable.Lh`: the signature with one 0-ary relation symbol for each
  code and no other symbols.
- `Undecidable.atom c`: the `Lh`-sentence of the symbol for the code `c`.
- `Undecidable.H`: the set of codes that halt on `0`.
- `Undecidable.T`: `Cn Lh` of the atoms of the codes in `H`.
- `Undecidable.B`: the set of `(c, n)` such that `c` halts on `0` within
  `n` steps.
- `Undecidable.pad c n`: `atom c` under `n` double negations.

## Metatheorems

For every signature `L`:

- `Undecidable.atom_mem_T`: `atom c ∈ T` if and only if `c ∈ H`.
- `Undecidable.axiomatizable_not_decidable`: `StdValid Lh T`, `H` is
  recursively enumerable, `T = Cn Lh (atom '' H)`, and membership of
  `atom c` in `T` is not computable in `c`.
- `Undecidable.decidably_axiomatized`: `B` is decidable, `pad` is
  injective on pairs, and `T` is `Cn Lh` of the image of `B` under `pad`.
- `StdValid.exists_computable_axioms`: if `L`-sentences are primcodable,
  every `T` with `StdValid L T` and decidable membership is `Cn L A` for
  some `A` with decidable membership.
- `FinAx.exists_computable_axioms`: if `L`-sentences are primcodable, every
  finitely axiomatizable theory of `Cn L` is `Cn L A` for some finite `A`
  with decidable membership.
- `FinFOL.finite_theories`: every finite first-order logic over `L` has
  finitely many theories.
- `FinFOL.exists_finset_validIn`: every finite set of `L`-sentences is
  valid, finitely axiomatizable and a `Finset` in some finite first-order
  logic over `L`.
