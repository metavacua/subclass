# Standard formalization

> Metalanguage remark. Role: defines classical first-order predicate logic
> with equality and its theories, and proves that none of these theories is
> finite and that for them inconsistent and contradictory coincide
> (objectives 3, 5 and 6 of the [README](README.md#objective)). System A5:
> logic and language, Agda 2.6.3 with `--safe`; theory, the module
> `05-standard-formalization`, which imports
> [02](02-consequence-systems.lagda.md) and
> [04](04-first-order-languages.lagda.md). A heading `A5 ⊢ p: s` states
> that the term `p` proves `s` in A5. A heading "Theorem `t` of `L`" states
> a theorem `t` of the object logic `L`.

## Definition: logical axioms

The propositional axioms `axK`, `axS`, `axN`, the quantifier axioms `axI`,
`axD`, `axV`, `axW`, the equality axioms `axR`, `axE`, and every
generalization `gen` of an axiom.

```agda
{-# OPTIONS --safe #-}
module 05-standard-formalization where
open import 02-consequence-systems public
open import 04-first-order-languages public
data Ax {σ : Sig} : ∀ {n} → Fm σ n → Set where
  axK : ∀ {n} (φ ψ : Fm σ n) → Ax (φ ⇒ ψ ⇒ φ)
  axS : ∀ {n} (φ ψ χ : Fm σ n) → Ax ((φ ⇒ ψ ⇒ χ) ⇒ (φ ⇒ ψ) ⇒ φ ⇒ χ)
  axN : ∀ {n} (φ : Fm σ n) → Ax (¬′ (¬′ φ) ⇒ φ)
  axI : ∀ {n} (φ : Fm σ (suc n)) (u : Tm σ n) → Ax (all φ ⇒ φ [ u ])
  axD : ∀ {n} (φ ψ : Fm σ (suc n)) → Ax (all (φ ⇒ ψ) ⇒ all φ ⇒ all ψ)
  axV : ∀ {n} (φ : Fm σ n) → Ax (φ ⇒ all (shift φ))
  axW : ∀ {n} (φ : Fm σ n) → Ax (all (shift φ) ⇒ φ)
  axR : ∀ {n} (u : Tm σ n) → Ax (u ≐ u)
  axE : ∀ {n} (φ : Fm σ (suc n)) (u w : Tm σ n)
      → Ax (u ≐ w ⇒ φ [ u ] ⇒ φ [ w ])
  gen : ∀ {n} {φ : Fm σ (suc n)} → Ax φ → Ax (all φ)
```

## Definition: proofs, `FOL σ`, theories in standard formalization

A proof of a sentence from a set `X` of sentences is a hypothesis, a
logical axiom, or an application of modus ponens. `FOL σ` is classical
first-order predicate logic with equality over the signature `σ`; its
adequacy is the unproved proposition of [09](09-unproved.md). A theory in
standard formalization over `σ` is a theory of `FOL σ`: `Std T`.

```agda
data Prf {σ : Sig} (X : Pred (Sent σ)) : Sent σ → Set where
  hyp : ∀ {φ} → X φ → Prf X φ
  ax  : ∀ {φ} → Ax φ → Prf X φ
  mp  : ∀ {φ ψ} → Prf X (φ ⇒ ψ) → Prf X φ → Prf X ψ
bnd : ∀ {σ} {X Y : Pred (Sent σ)} → X ⊆ Prf Y → Prf X ⊆ Prf Y
bnd s (hyp x) = s x
bnd s (ax a) = ax a
bnd s (mp p q) = mp (bnd s p) (bnd s q)
FOL : (σ : Sig) → CS (Sent σ)
FOL σ = record
  { C    = Prf
  ; ext  = hyp
  ; mono = λ g → bnd (λ x → hyp (g x))
  ; idem = bnd (λ p → p) }
Std : ∀ {σ} → Pred (Sent σ) → Set
Std {σ} = Theory (FOL σ)
```

## Theorem `kfT σ n` of `FOL σ`

For every signature `σ` and number `n`:

- Logic: `FOL σ`.
- Language: `Sent σ`.
- Theory: `C (FOL σ) ∅`.
- Sentence: `kf n`.
- Proof: `kfP n`.

```agda
kfP : ∀ {σ} n → Prf {σ} ∅ (kf n)
kfP zero = ax (axK ⊥′ ⊥′)
kfP (suc n) = ax (axK (kf n) ⊥′)
kfT : ∀ σ → Nat → Thm (FOL σ) ∅
kfT σ n = kf n by kfP n
```

## A5 ⊢ `noFinFOL`: no theory in standard formalization is finite

Every such theory contains every theorem `kf n`.

```agda
noFinFOL : ∀ {σ} (T : Pred (Sent σ)) → Std T → Listed T → ⊥
noFinFOL {σ} T th (l , i , _) =
  unlisted μ kf (μkf σ) T (λ n → th (bnd (λ ()) (kfP n))) l i
```

## A5 ⊢ `finAxInf`: no finitely axiomatizable theory of `FOL σ` is finite

```agda
finAxInf : ∀ {σ} (T : Pred (Sent σ)) → FinAx (FOL σ) T → Listed T → ⊥
finAxInf {σ} T (l , i , o) =
  noFinFOL T (λ p → o (idem (FOL σ) (mono (FOL σ) i p)))
```

## A5 ⊢ `stdIff`: in standard formalization, inconsistent iff contradictory

Lemma `explFOL`: `FOL σ` is explosive.

```agda
efq : ∀ {σ} {X : Pred (Sent σ)} ψ → Prf X ⊥′ → Prf X ψ
efq ψ p = mp (ax (axN ψ)) (mp (ax (axK ⊥′ (¬′ ψ))) p)
explFOL : ∀ σ → Explosive (FOL σ) IsNeg
explFOL σ refl χ = efq χ (mp (hyp (inr refl)) (hyp (inl refl)))
stdIff : ∀ {σ} (T : Pred (Sent σ)) → Std T
       → Inconsistent T ⇔ Contradictory IsNeg T
stdIff {σ} T th =
  incContra IsNeg T {⊥′} refl , explode (FOL σ) IsNeg (explFOL σ) T th
```
