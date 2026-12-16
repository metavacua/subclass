# 9 Words as models of finite theories

> Metalanguage remark. Each item informally states the declaration it names
> in section 9 of [`FiniteTheories.lean`](FiniteTheories.lean#L638).

`α` is an alphabet. A word `w` over `α` is read as the structure on its
positions with their order and a unary relation for each letter. Other
terms are as in notes 1 and 6.

## Definitions

- `WordRel α`, `wordSig α`: the signature with a unary relation for each
  letter of `α` and a binary relation `<`.
- `wordStr w`: the word `w` as a `wordSig α`-structure.
- `wordModels φ`: the language of the words that satisfy the sentence `φ`.
- `wordModelsOf T`: the language of the words that satisfy every sentence
  in `T`.
- `FODefinable L`: `L = wordModelsOf T` for some finite set `T` of
  sentences.
- `StarFreeCorrespondence α`: for a finite alphabet `α`, the proposition
  that a language over `α` is star-free if and only if it is first-order
  definable.

## Metatheorems

For every alphabet `α` and all `wordSig α`-sentences `φ`, `ψ`:

- `wordModels_not`: `wordModels (¬φ)` is the complement of `wordModels φ`.
- `wordModels_inf`: `wordModels (φ ⊓ ψ)` is the intersection of
  `wordModels φ` and `wordModels ψ`.
- `exists_wordModels_eq`: for every finite set `T` of sentences, some
  sentence `φ` satisfies `wordModels φ = wordModelsOf T`.

> Metalanguage remark. `StarFreeCorrespondence α` is proved as
> `starFreeCorrespondence` in note 11.
