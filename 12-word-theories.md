# 12 Word models of theories

> Metalanguage remark. Each item informally states the declaration it names
> in [`StarFree.lean`](StarFree.lean#L388).

`Cn` is `Cn (wordSig α)`. The word models of a set `T` of
`wordSig α`-sentences are the words in `wordModelsOf T`. Other terms are as
in notes 1, 2, 6, 9 and 10.

## Metatheorems

For every alphabet `α`, set `X` of `wordSig α`-sentences and language `K`
over `α`:

- `wordModelsOf_Cn`: the word models of `Cn X` are those of `X` other than
  the empty word.
- `nil_notMem_wordModelsOf`: the empty word is not a word model of any
  theory of `Cn`.
- `not_exists_stdValid_of_nil`: if `[] ∈ K`, `K` is the language of word
  models of no `T` with `StdValid (wordSig α) T`.
- `exists_isClosed_wordModelsOf_iff`: `K` is the language of word models of
  some theory of `Cn` if and only if `[] ∉ K`.
- `isStarFree_wordModelsOf`: if `α` is finite, the word models of each
  finitely axiomatizable theory of `Cn` form a star-free language.
- `finite_leftQuotient_wordModelsOf`: if `α` is finite, the word models of
  each finitely axiomatizable theory of `Cn` have finitely many left
  quotients.
- `exists_finAx_stdValid_iff`: if `α` is finite, `K` is the language of
  word models of some finitely axiomatizable `T` with
  `StdValid (wordSig α) T` if and only if `K` is star-free and `[] ∉ K`.
