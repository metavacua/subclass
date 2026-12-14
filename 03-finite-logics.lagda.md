# 03 Finite logics and proof terms

**System A3.** Logic and language: Agda 2.6.3, `--safe`. Theory: module
`03-finite-logics` (imports `02-consequence-systems`). **D**: definition.
**M**: theorem of A3, with its proof term.

**D3.1.** A rule instance over a language `S` is a list of premises with a
conclusion. For a list `R` of rule instances and a set `X` of hypotheses,
`Pf R X φ` is the type of proof terms of `φ`: a proof term is a hypothesis
(`hyp`), or a rule instance applied to proof terms of its premises (`app`).

**M3.2** (proofs `RL`, `idTh`). For every list `R` of rule instances, proof
terms form a consequence system `RL R` with `C (RL R) X φ = Pf R X φ`;
idempotence is substitution of proof terms for hypotheses (`bind`). Every set
is a theory of `RL []`.

**D3.3.** A family `P` of types over `S` is a model of `R` when each rule
instance of `R` maps elements of `P` at its premises to an element of `P` at
its conclusion.

**M3.4** (proof `run`). Evaluation: in every model `P` of `R`, a proof term of
`φ` from `X` computes an element of `P φ` from elements of `P` at the
hypotheses.

```agda
{-# OPTIONS --safe #-}
module 03-finite-logics where
open import 02-consequence-systems public
Rule : Set → Set
Rule S = List S × S
module _ {S : Set} where
  data Pf (R : List (Rule S)) (X : Pred S) : S → Set
  data Pfs (R : List (Rule S)) (X : Pred S) : List S → Set
  data Pf R X where
    hyp : ∀ {φ} → X φ → Pf R X φ
    app : ∀ {ps c} → (ps , c) ∈ R → Pfs R X ps → Pf R X c
  data Pfs R X where
    []  : Pfs R X []
    _∷_ : ∀ {φ ps} → Pf R X φ → Pfs R X ps → Pfs R X (φ ∷ ps)
  bind  : ∀ {R X Y} → X ⊆ Pf R Y → Pf R X ⊆ Pf R Y
  binds : ∀ {R X Y ps} → X ⊆ Pf R Y → Pfs R X ps → Pfs R Y ps
  bind s (hyp x) = s x
  bind s (app r qs) = app r (binds s qs)
  binds s [] = [] ; binds s (q ∷ qs) = bind s q ∷ binds s qs
  RL : List (Rule S) → CS S
  RL R = record { C = Pf R ; ext = hyp ; idem = bind (λ p → p)
                ; mono = λ g → bind (λ x → hyp (g x)) }
  idTh : (X : Pred S) → Theory (RL []) X
  idTh X (hyp x) = x
  module _ (P : Pred S) where
    data All : List S → Set where
      []  : All []
      _∷_ : ∀ {φ ps} → P φ → All ps → All (φ ∷ ps)
    Model : List (Rule S) → Set
    Model R = ∀ {ps c} → (ps , c) ∈ R → All ps → P c
    run  : ∀ {R X φ} → Model R → X ⊆ P → Pf R X φ → P φ
    runs : ∀ {R X ps} → Model R → X ⊆ P → Pfs R X ps → All ps
    run k h (hyp x) = h x
    run k h (app r qs) = k r (runs k h qs)
    runs k h [] = [] ; runs k h (q ∷ qs) = run k h q ∷ runs k h qs
```

**M3.5** (proofs `dec`, `decs`). Proof search: let equality on `S` be
decidable. For every list `R` of rule instances, every list `Γ` of hypotheses
and every sentence `φ`, the type `Pf R (_∈ Γ) φ` is decidable: a proof term or
a refutation of its existence is computed.

```agda
  wk  : ∀ {r R X} → Pf R X ⊆ Pf (r ∷ R) X
  wks : ∀ {r R X ps} → Pfs R X ps → Pfs (r ∷ R) X ps
  wk (hyp x) = hyp x
  wk (app i qs) = app (there i) (wks qs)
  wks [] = [] ; wks (q ∷ qs) = wk q ∷ wks qs
  toH  : ∀ {ps c R Γ φ}
       → Pf ((ps , c) ∷ R) (_∈ Γ) φ → Pf R (_∈ (c ∷ Γ)) φ
  toHs : ∀ {ps c R Γ qs}
       → Pfs ((ps , c) ∷ R) (_∈ Γ) qs → Pfs R (_∈ (c ∷ Γ)) qs
  toH (hyp i) = hyp (there i)
  toH (app here _) = hyp here
  toH (app (there i) qs) = app i (toHs qs)
  toHs [] = [] ; toHs (q ∷ qs) = toH q ∷ toHs qs
  split  : ∀ {ps c R X φ}
         → Pf ((ps , c) ∷ R) X φ → Pf R X φ ⊎ Pfs R X ps
  splits : ∀ {ps c R X qs}
         → Pfs ((ps , c) ∷ R) X qs → Pfs R X qs ⊎ Pfs R X ps
  split (hyp x) = inl (hyp x)
  split (app here qs) = inr (either (λ z → z) (λ z → z) (splits qs))
  split (app (there i) qs) = either (λ z → inl (app i z)) inr (splits qs)
  splits [] = inl []
  splits (q ∷ qs) with split q | splits qs
  ... | inl x | inl y = inl (x ∷ y)
  ... | inr z | _ = inr z
  ... | inl _ | inr z = inr z
  module _ (eq : DecEq S) where
    dec  : ∀ R Γ φ → Dec (Pf R (_∈ Γ) φ)
    decs : ∀ R Γ ps → Dec (Pfs R (_∈ Γ) ps)
    dec [] Γ φ with decFin eq Γ φ
    ... | yes i = yes (hyp i)
    ... | no n = no λ { (hyp i) → n i }
    dec ((ps , c) ∷ R) Γ φ with decs R Γ ps
    dec ((ps , c) ∷ R) Γ φ | yes a with dec R (c ∷ Γ) φ
    ... | yes q = yes (bind
      (λ { here → app here (wks a) ; (there i) → hyp i }) (wk q))
    ... | no n = no λ p → n (toH p)
    dec ((ps , c) ∷ R) Γ φ | no k with dec R Γ φ
    ... | yes q = yes (wk q)
    ... | no n = no λ p → either n k (split p)
    decs R Γ [] = yes []
    decs R Γ (p ∷ ps) with dec R Γ p | decs R Γ ps
    ... | yes x | yes y = yes (x ∷ y)
    ... | no n | _ = no λ { (x ∷ _) → n x }
    ... | yes _ | no n = no λ { (_ ∷ y) → n y }
```
