# Finite logics

> Metalanguage remark. Role: defines the logics of finitely many rule
> instances, whose proofs are terms that compose and evaluate (objective 7
> of the [README](README.md#objective)). System A3: logic and language,
> Agda 2.6.3 with `--safe`; theory, the module `03-finite-logics`, which
> imports [02](02-consequence-systems.lagda.md). A heading `A3 ⊢ p: s`
> states that the term `p` proves `s` in A3.

## Definition: rule instances and proof terms

A rule instance is a list of premises with a conclusion. A proof term of
`φ` from the hypotheses `X` by the rule instances `R` is a hypothesis, or a
rule instance applied to proof terms of its premises.

```agda
{-# OPTIONS --safe #-}
module 03-finite-logics where
open import 02-consequence-systems public
Rule : Set → Set
Rule S = List S × S
data Pf {S : Set} (R : List (Rule S)) (X : Pred S) : S → Set
data Pfs {S : Set} (R : List (Rule S)) (X : Pred S) : List S → Set
data Pf R X where
  hyp : ∀ {φ} → X φ → Pf R X φ
  app : ∀ {ps c} → (ps , c) ∈ R → Pfs R X ps → Pf R X c
data Pfs R X where
  []  : Pfs R X []
  _∷_ : ∀ {φ ps} → Pf R X φ → Pfs R X ps → Pfs R X (φ ∷ ps)
```

## Definition: substitution and the logic of a rule list

`bind` substitutes proof terms for hypotheses. `RL R` is the consequence
system whose proofs are the proof terms by `R`.

```agda
bind  : ∀ {S} {R : List (Rule S)} {X Y} → X ⊆ Pf R Y → Pf R X ⊆ Pf R Y
binds : ∀ {S} {R : List (Rule S)} {X Y ps}
      → X ⊆ Pf R Y → Pfs R X ps → Pfs R Y ps
bind s (hyp x) = s x
bind s (app r qs) = app r (binds s qs)
binds s [] = []
binds s (q ∷ qs) = bind s q ∷ binds s qs
RL : {S : Set} → List (Rule S) → CS S
RL R = record
  { C    = Pf R
  ; ext  = hyp
  ; mono = λ g → bind (λ x → hyp (g x))
  ; idem = bind (λ p → p) }
```

## A3 ⊢ `idTh`: every set is a theory of the logic without rules

```agda
idTh : {S : Set} (X : Pred S) → Theory (RL []) X
idTh X (hyp x) = x
```

## A3 ⊢ `run`: proof terms evaluate in every model

A family `P` of types over `S` is a model of `R` when each rule instance
maps elements of `P` at its premises to an element of `P` at its
conclusion. In a model with an element at each hypothesis in `X`, a proof
term of `φ` from `X` computes an element of `P φ`.

```agda
module _ {S : Set} (P : Pred S) where
  data All : List S → Set where
    []  : All []
    _∷_ : ∀ {φ ps} → P φ → All ps → All (φ ∷ ps)
  Model : List (Rule S) → Set
  Model R = ∀ {ps c} → (ps , c) ∈ R → All ps → P c
  run  : ∀ {R X φ} → Model R → X ⊆ P → Pf R X φ → P φ
  runs : ∀ {R X ps} → Model R → X ⊆ P → Pfs R X ps → All ps
  run k h (hyp x) = h x
  run k h (app r qs) = k r (runs k h qs)
  runs k h [] = []
  runs k h (q ∷ qs) = run k h q ∷ runs k h qs
```
