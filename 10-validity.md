# 10 Validity

> Metalanguage remark. Each item informally states the declaration it names
> in [`Validity.lean`](Validity.lean#L5).

A set of sentences is valid in a logic if it is a theory of the logic and
not inconsistent. `L` is a first-order signature with universe levels `u`,
`v`; the formulas of `KleeneProp` are propositional. Other terms are as in
notes 2, 4, 6 and 7.

## Definitions

- `ValidIn C T`: `T` is a theory of the logic `C` and not inconsistent.
- `Mod`: the type of nonempty `L`-structures in universe `max u v`.
- `thOf K`: the set of `L`-sentences true in every structure in `K`.
- `StdValid L T`: `T = thOf K` for some nonempty set `K` of structures in
  `Mod`.
- `KleeneProp.Form P`: the formulas over atoms in `P` with `¬`, `∧`, `∨`.
- `KleeneProp.eval v φ`: for a map `v` of atoms to true, false or
  undefined, whether `φ` is true and whether `φ` is false by the strong
  Kleene tables.
- `KleeneProp.K3`: the logic on `Form P` that maps `X` to the formulas
  true under every `v` under which every formula in `X` is true.

## Metatheorems

For every type `S`, logic `C` on `S`, signature `L`, set `T` of
`L`-sentences and type `P` of atoms:

- `validIn_empty_iff`: `∅` is valid in `C` if and only if `C` has no
  theorems and `S` is nonempty.
- `StdValid.isClosed`: if `StdValid L T`, `T` is a theory of `Cn L`.
- `StdValid.not_inconsistent`: if `StdValid L T`, `T` is not
  inconsistent.
- `stdValid_iff_validIn`: `StdValid L T` if and only if `T` is valid in
  `Cn L`.
- `stdValid_Cn_iff`: for every set `X` of `L`-sentences,
  `StdValid L (Cn L X)` if and only if `Cn L X` is not inconsistent.
- `not_stdValid_of_finite`: if `T` is finite, `StdValid L T` fails.
- `not_stdValid_univ`: the inconsistent set fails `StdValid L`.
- `not_stdValid_empty`: `∅` fails `StdValid L`.
- `finite_validIn_contradictory`: for every finite list `R` of rule
  instances on `L`-sentences and every `L`-sentence `θ`,
  `ruleLogic R {θ, ¬θ}` is finite, valid in `ruleLogic R` and
  contradictory for negation.
- `eq_univ_of_bot_mem`: every theory of `Cn L` that contains `⊥` is
  inconsistent.
- `Cn_image_fragment`: for every finite `F` and `A ⊆ F`, `Cn L` of the
  closure of `A` in `FinFOL.fragment F` is `Cn L A`.
- `inconsistent_fragment_iff`: if moreover `⊥ ∈ F`, the closure of `A` in
  `FinFOL.fragment F` is inconsistent if and only if `Cn L A` is.
- `StdValid.validIn_fragment`: for every finite `F ∋ ⊥`, if
  `StdValid L T`, `F ∩ T` is valid in `FinFOL.fragment F`.
- `stdValid_Cn_iff_validIn_fragment`: for every finite `F ∋ ⊥` and
  `A ⊆ F`, `StdValid L (Cn L A)` if and only if the closure of `A` in
  `FinFOL.fragment F` is valid in it.
- `stdValid_Cn_iff_exists_fragment`: for finite `T`, `StdValid L (Cn L T)`
  if and only if for some finite `F ∋ ⊥` some `A ⊇ T` is valid in
  `FinFOL.fragment F` and `Cn L A = Cn L T`.
- `exists_validIn_not_stdValid`: some `A ∋ ⊥` with `Cn L A = Cn L {⊥}` is
  valid in some finite first-order logic over `L` on a set containing `⊥`,
  and `StdValid L (Cn L {⊥})` fails.
- `KleeneProp.K3_empty`: `K3` has no theorems.
- `KleeneProp.validIn_K3_empty`: if `P` is nonempty, `∅` is valid in `K3`.
- `KleeneProp.var_notMem_K3`: for distinct atoms `p`, `q`, `q` is not in
  `K3 {p}`.
- `KleeneProp.eq_empty_of_isClosed_K3`: every finite theory of `K3` is
  empty.
