# 5 Reductions to finite theories

> Metalanguage remark. Each item informally states the declaration it names
> in section 5 of [`FiniteTheories.lean`](FiniteTheories.lean#L437).

`S` is a primcodable type of sentences, `T` a set of sentences (notes 1, 2).
`InessInf T`, `T` is inessentially infinite, means: for some logic `D` on
a finite set `Fin n` of sentences and some theory `F` of `D`, a computable
function `f` satisfies `φ ∈ T` if and only if `f φ ∈ F`.

## Metatheorems

- `inessInf_iff`: `T` is inessentially infinite if and only if membership
  in `T` is computable.
- `inessInf_of_inconsistent`: if `T` is inconsistent, `T` is inessentially
  infinite.
- `exists_contradictory_not_inessInf`: on the sentences `inl c` and
  `inr c`, for the codes `c` of partial recursive functions, with each of
  `inl c` and `inr c` a negation of the other, some logic has a theory
  that is contradictory, not inconsistent and not inessentially infinite.
