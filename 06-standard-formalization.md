# 6 Theories in standard formalization

> Metalanguage remark. Each item informally states the declaration it names
> in section 6 of [`FiniteTheories.lean`](FiniteTheories.lean#L476).

`L` is a first-order signature, finite or infinite; `L`-sentences are
first-order, with equality and Mathlib's connectives `→`, `⊥`, `¬φ = φ → ⊥`
and `φ ⊓ ψ = ¬(φ → ¬ψ)`. `FirstOrder.Language.Cn L` is classical
consequence: it maps a set `T` of `L`-sentences to the set of `L`-sentences
true in every nonempty model of `T`; those in `Cn L ∅` are valid. A theory
in standard formalization over `L` is a theory of `Cn L`. Other terms are
as in notes 1 and 2.

## Metatheorems

For every signature `L` and set `T` of `L`-sentences:

- `infinite_sentence`: there are infinitely many `L`-sentences.
- `infinite_Cn`: `Cn L T` is infinite.
- `infinite_of_isClosed`: every theory of `Cn L` is infinite.
- `infinite_of_finAx`: every finitely axiomatizable theory of `Cn L` is
  infinite.
- `infinite_image_encode`: for every encoding of `L`-sentences by words,
  every theory of `Cn L` is encoded by an infinite language.
- `ne_Cn_of_finite`: every logic on `L`-sentences that has a finite theory
  differs from `Cn L`.
- `explosive_Cn`: `Cn L` is explosive for negation, `N φ ψ` meaning
  `ψ = ¬φ`.
- `contradictory_iff_inconsistent`: a theory of `Cn L` is contradictory for
  negation if and only if it is inconsistent.
