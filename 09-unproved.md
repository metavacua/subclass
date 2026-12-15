# Unproved and not formalized

> Metalanguage remark. This file is metalanguage throughout and holds
> no theorem. Its system of reference is that of files 01 to 08: Lean
> 4.37.0-rc2 with Mathlib at commit `d13cbaa`.

## Stated without proof

- `∀ α [Finite α], StarFreeCorrespondence α`, with the definition in
  `08-words.md`: a language is star-free exactly when it is the set of
  word models of a finite theory. Mathlib has no star-free languages,
  and neither direction is proved here.

## Not formalized

- Derivations for `L.Cn`. Mathlib defines consequence through models
  and has no proof calculus, so no theorem of these notes speaks of
  classical derivations.
- A computable coding of first-order sentences. The decidability
  theorems hold for every type with a `Primcodable` instance; Mathlib
  has none for `L.Sentence`.
- A sequent calculus with rules for the connectives and quantifiers,
  its subformula property and its cut elimination. `07-sequents.md`
  treats rule instances over an arbitrary type of sentences.
- A converse to `isStarFree_sequents`: which star-free languages are
  languages of sequents of finite logics.
