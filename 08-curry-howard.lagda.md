# Finite Curry–Howard correspondence

> Metalanguage remark. Role: states the correspondence between finite
> logics and types and proves that provability is decidable (objective 7 of
> the [README](README.md#objective)). System A8: logic and language, Agda
> 2.6.3 with `--safe`; theory, the module `08-curry-howard`, which imports
> [07](07-reductions.lagda.md). A heading `A8 ⊢ p: s` states that the term
> `p` proves `s` in A8.

## Definition: the correspondence

For a list `R` of rule instances and a list `Γ` of hypotheses, with `Pf`,
`bind` and `run` as in [03](03-finite-logics.lagda.md):

| Logic                        | Type theory                        |
|------------------------------|------------------------------------|
| sentence `φ`                 | type `Pf R (_∈ Γ) φ`               |
| proof of `φ` from `Γ` by `R` | term of that type                  |
| hypothesis, rule instance    | constructors `hyp`, `app`          |
| substitution of proofs       | `bind`                             |
| soundness in a model         | evaluation `run`                   |
| provability                  | inhabitation, decided by `dec`     |

## A8 ⊢ `dec`, `decFFOL`: provability from a list of hypotheses is decidable

When `eq` decides equality of sentences, `dec eq R Γ φ` computes a proof
term of `φ` from `Γ` by `R`, or a refutation of its existence. `decFFOL`
is the case of the finite first-order logics. Lemmas: `wk` adds a rule
instance, `toH` turns the first one into a hypothesis, and `split` avoids
it or proves its premises.

```agda
{-# OPTIONS --safe #-}
module 08-curry-howard where
open import 07-reductions public
wk  : ∀ {S} {r : Rule S} {R X} → Pf R X ⊆ Pf (r ∷ R) X
wks : ∀ {S} {r : Rule S} {R X ps} → Pfs R X ps → Pfs (r ∷ R) X ps
wk (hyp x) = hyp x
wk (app i qs) = app (there i) (wks qs)
wks [] = []
wks (q ∷ qs) = wk q ∷ wks qs
toH  : ∀ {S} {ps : List S} {c R Γ φ}
     → Pf ((ps , c) ∷ R) (_∈ Γ) φ → Pf R (_∈ (c ∷ Γ)) φ
toHs : ∀ {S} {ps : List S} {c R Γ qs}
     → Pfs ((ps , c) ∷ R) (_∈ Γ) qs → Pfs R (_∈ (c ∷ Γ)) qs
toH (hyp i) = hyp (there i)
toH (app here _) = hyp here
toH (app (there i) qs) = app i (toHs qs)
toHs [] = []
toHs (q ∷ qs) = toH q ∷ toHs qs
split  : ∀ {S} {ps : List S} {c R X φ}
       → Pf ((ps , c) ∷ R) X φ → Pf R X φ ⊎ Pfs R X ps
splits : ∀ {S} {ps : List S} {c R X qs}
       → Pfs ((ps , c) ∷ R) X qs → Pfs R X qs ⊎ Pfs R X ps
split (hyp x) = inl (hyp x)
split (app here qs) = inr (either (λ z → z) (λ z → z) (splits qs))
split (app (there i) qs) = either (λ z → inl (app i z)) inr (splits qs)
splits [] = inl []
splits (q ∷ qs) with split q | splits qs
... | inl x | inl y = inl (x ∷ y)
... | inr z | _ = inr z
... | inl _ | inr z = inr z
module _ {S : Set} (eq : DecEq S) where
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
decFFOL : ∀ {σ} (F : FFOL σ) Γ i → Dec (Pf (rules F) (_∈ Γ) i)
decFFOL F = dec eqFin (rules F)
```
