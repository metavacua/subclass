# 11 Star-free languages and first-order definability

> Metalanguage remark. Each item informally states the declaration it names
> in [`StarFree.lean`](StarFree.lean#L5).

`α` and `β` are alphabets. Other terms are as in notes 1 and 9.

## Metatheorems

For all alphabets `α`, `β` and every language `K` over `α`:

- `Language.IsStarFree.biUnion`: the union of a finite family of
  star-free languages is star-free.
- `Language.IsStarFree.preimage`: if `β` is finite and `K` is star-free,
  for every `g : β → α` the words over `β` whose letterwise image under
  `g` is in `K` form a star-free language.
- `Language.IsStarFree.rect`: if `K` is star-free, for every letter `c`
  the pairs `x`, `y` with `x ++ c :: y ∈ K` form a finite union of products
  of star-free languages.
- `fODefinable_of_isStarFree`: if `K` is star-free, `K` is first-order
  definable.
- `isStarFree_of_fODefinable`: if `α` is finite and `K` is first-order
  definable, `K` is star-free.
- `starFreeCorrespondence`: `StarFreeCorrespondence α` holds for every
  finite alphabet `α`.
