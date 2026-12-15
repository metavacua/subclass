# 2 Logics and theories

> Metalanguage remark. Each item informally states the declaration it names
> in section 2 of [`FiniteTheories.lean`](FiniteTheories.lean#L190).

A logic on a type `S` of sentences is a closure operator `C` on the sets of
sentences; a theory of `C` is a set `T` with `C T = T`, and the theorems of
`C` are the sentences in `C ∅`. A relation `N` on sentences is read as
"`ψ` is a negation of `φ`" for `N φ ψ`. Other terms are as in note 1.

## Definitions

- `Inconsistent T`: `T` contains every sentence.
- `Contradictory N T`: `T` contains some `φ` and `ψ` with `N φ ψ`.
- `ClosureOperator.FinAx C T`: `T = C X` for some finite set `X`.
- `ClosureOperator.Explosive C N`: for every set `X`, if `C X` contains
  some `φ` and `ψ` with `N φ ψ`, `C X` is inconsistent.
- `ClosureOperator.Implicative C imp`: for every set `X` and all `φ`, `ψ`,
  `imp φ ψ ∈ C X` if and only if `ψ ∈ C (X ∪ {φ})`.
- `ClosureOperator.Adjunctive C conj`: for all `φ`, `ψ`,
  `conj φ ψ ∈ C {φ, ψ}`.
- `ClosureOperator.restrict C F`: the logic on a subset `F` of `S` that
  maps `X` to `F ∩ C X`.

## Metatheorems

For every type `S`, logic `C` on `S`, relation `N` and set `T`:

- `contradictory_of_inconsistent`: if `T` is inconsistent and `N φ ψ` for
  some `φ`, `ψ`, `T` is contradictory.
- `computablePred_of_inconsistent`: if `S` is primcodable and `T` is
  inconsistent, membership in `T` is computable.
- `finite_image_encode`: for every encoding of sentences by words, `T` is
  encoded by a finite language if and only if `T` is finite.
- `ClosureOperator.isClosed_of_inconsistent`: if `T` is inconsistent, `T`
  is a theory of `C`.
- `ClosureOperator.inconsistent_of_contradictory`: if `C` is explosive for
  `N`, every theory of `C` contradictory for `N` is inconsistent.
- `ClosureOperator.not_explosive_of_finite`: if `S` is infinite and some
  finite theory of `C` is contradictory for `N`, `C` is not explosive for
  `N`.
- `ClosureOperator.finAx_of_finite`: every finite theory of `C` is finitely
  axiomatizable in `C`.
- `ClosureOperator.infinite_of_implicative`: if `C` is implicative for
  `imp` and the sentences `imp φ φ` are infinitely many, every theory of
  `C` is infinite.
- `ClosureOperator.infinite_of_adjunctive`: if `C` is adjunctive for `conj`
  and some `μ : S → ℕ` satisfies `μ φ < μ (conj φ φ)` for every `φ`, every
  nonempty theory of `C` is infinite.
