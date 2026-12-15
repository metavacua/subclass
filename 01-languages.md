# 1 Languages

> Metalanguage remark. Each item informally states the declaration it names
> in section 1 of [`FiniteTheories.lean`](FiniteTheories.lean#L17).

A language over an alphabet `α` is a set of words, finite lists over `α`;
regular means accepted by a finite automaton. Computable and primitive
recursive are Mathlib's notions, on primcodable (`Primcodable`) types.

## Definitions

- `RegularExpression.NoStar r`: the regular expression `r` has no star.
- `RegularExpression.word w`: the expression that concatenates the letters
  of the word `w`.
- `Language.IsStarFree`: the least class of languages that contains the
  empty language, `{[]}` and each `{[a]}` and is closed under union,
  concatenation and complement.

## Theorems

For every alphabet `α` and all languages `L`, `M` over `α`:

- `Language.finite_iff_noStar`: `L` is finite if and only if `L` is the
  language of a regular expression without star.
- `Language.IsStarFree.of_finite`: if `L` is finite, `L` is star-free.
- `Language.IsRegular.of_finite`: if `L` is finite, `L` is regular.
- `Language.IsRegular.mul`: if `L` and `M` are regular, so is `L * M`.
- `Language.IsStarFree.isRegular`: if `L` is star-free, `L` is regular.
- `Language.IsStarFree.of_content`: if `α` is finite, every language whose
  membership depends only on the set of letters of a word is star-free.
- `Language.computablePred_of_finite`: if `α` is primcodable and `L` is
  finite, membership in `L` is computable.
- `Language.IsRegular.computablePred`: if `α` is finite and primcodable
  and `L` is regular, membership in `L` is computable.
- `Set.Finite.primrecPred`: on every primcodable type, membership in a
  finite set is primitive recursive.
