# Finite theories in non-classical finite first-order logics

> Metalanguage remark. This file is metalanguage throughout. It states the
> objective of the ten files and how each file serves it.

## Objective

To formalize finite theories, the theories with finitely many sentences,
as theories of non-classical finite first-order logics, and to prove the
following by terms that a proof checker accepts. In item 1 a language is a
set of words; elsewhere the language of a logic is the type of its
sentences.

1. All finite languages are decidable: every finite set of words over a
   finite alphabet, and every finite set of elements of a type with
   decidable equality.
2. All inconsistent theories are decidable.
3. No theory in standard formalization is finite, whatever its signature:
   the language is infinite, and the theory contains infinitely many
   theorems of classical first-order predicate logic with equality. Every
   finite set of first-order sentences is the set of sentences of a
   finite first-order logic, and the sentences of such a logic form a
   finite theory of it. No finite first-order logic has every classical
   theorem, and two with the same sentences can differ in their theorems.
4. The conjecture: every inconsistent theory has a conservative reduction
   to a finite theory, so it is at most inessentially infinite. In
   standard formalization it is not finite, hence inessentially infinite.
5. In standard formalization a theory is inconsistent iff it is
   contradictory. In finite first-order logics a contradictory theory need
   not be inconsistent.
6. Every finite theory is finitely axiomatizable. No finitely
   axiomatizable theory in standard formalization is finite.
7. Finite Curry–Howard correspondence: sentences are types and proofs are
   terms, composed by substitution and evaluated in models; provability
   from finitely many hypotheses by finitely many rule instances is
   decidable.

## Files

Each entry names the objective items a file serves and the terms that
establish them.

- `README.md` states the objective.
- [01-languages](01-languages.lagda.md) defines finite sets, decidable
  sets and languages. Objective 1: `decListed`, `decLangFin`.
- [02-consequence-systems](02-consequence-systems.lagda.md) defines
  logics, theories, theorems, and inconsistent and contradictory sets.
  Objective 2: `decInc`. Objective 5: `incContra`, `explode`. Objective 6:
  `finAx`.
- [03-finite-logics](03-finite-logics.lagda.md) defines the logics of
  finitely many rule instances. Objective 7: the types `Pf` of proof
  terms, substitution `bind`, evaluation `run`.
- [04-first-order-languages](04-first-order-languages.lagda.md) defines
  signatures, formulas and sentences. Objective 3: `infLang`.
- [05-standard-formalization](05-standard-formalization.lagda.md) defines
  classical first-order predicate logic with equality and its theories.
  Objective 3: `kfT`, `noFinFOL`. Objective 5: `stdIff`. Objective 6:
  `finAxInf`.
- [06-finite-first-order-logics](06-finite-first-order-logics.lagda.md)
  defines the finite first-order logics. Objective 3: `finSet`, `whole`,
  `nonCl`, `thm0`, `plural`. Objective 5: `sepW`.
- [07-reductions](07-reductions.lagda.md) defines reductions to finite
  theories. Objective 4: `conj`, `inessFOL`.
- [08-curry-howard](08-curry-howard.lagda.md) states the correspondence.
  Objective 7: `dec`, `decFFOL`.
- [09-unproved](09-unproved.md) states the one proposition that is not
  proved, the adequacy of the calculus of file 05 for classical semantics,
  and lists the sources.

## Checking

```sh
LC_ALL=C.UTF-8 agda 08-curry-howard.lagda.md
```

The module of file 08 imports the other seven, so this command checks
every proof. It needs Agda 2.6.3 and no library.
