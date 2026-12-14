# 08 Finite Curry-Howard correspondence

**System A8.** Logic and language: Agda 2.6.3, `--safe`. Theory: module
`08-finite-curry-howard` (imports `07-paraconsistent-theories`). **D**:
definition. **M**: theorem of A8, with its proof term.

**D8.1.** The correspondence, for a finite logic with rule instances `R` and
hypotheses `Γ`, and for a finite LP-structure `M` with assignment `e`:

| Logic                           | Type theory                     |
|---------------------------------|---------------------------------|
| sentence `φ` (proof side)       | type `Pf R (_∈ Γ) φ` (D3.1)     |
| proof of `φ`                    | term of that type               |
| hypothesis, rule instance       | constructors `hyp`, `app`       |
| substitution of proofs          | `bind` (M3.2)                   |
| soundness in a model            | evaluation `run` (M3.4)         |
| provability of `φ`              | inhabitation, decided by `dec`  |
| sentence `φ` (truth side)       | types `sat M φ`, `Fal M φ e`    |
| verification, falsification     | terms of these types (D7.1)     |
| `φ ⇒ ψ` verified, falsified     | sum, product of types           |
| `all φ` verified, falsified     | finite product, finite sum      |
| contradiction `θ`, `¬′ σ₀ θ`    | pair of terms `verθ`, `falθ`    |

**M8.2** (proofs `decVer`, `decFal`). On the truth side every type is
decidable: for every finite LP-structure, formula and assignment, a
verification or a refutation of its existence is computed, and likewise for
falsifications. The proof side is decidable by M3.5.

```agda
{-# OPTIONS --safe #-}
module 08-finite-curry-howard where
open import 07-paraconsistent-theories public
dec⊎ : {A B : Set} → Dec A → Dec B → Dec (A ⊎ B)
dec⊎ (yes x) _ = yes (inl x)
dec⊎ (no _) (yes y) = yes (inr y)
dec⊎ (no n) (no k) = no (either n k)
dec× : {A B : Set} → Dec A → Dec B → Dec (A × B)
dec× (yes x) (yes y) = yes (x , y)
dec× (no n) _ = no λ p → n (fst p)
dec× (yes _) (no k) = no λ p → k (snd p)
dec¬ : {A : Set} → Dec A → Dec (A → ⊥)
dec¬ (yes x) = no λ n → n x ; dec¬ (no n) = yes n
decΠ : ∀ {j} {P : Fin j → Set} → (∀ i → Dec (P i)) → Dec (∀ i → P i)
decΠ {zero} d = yes λ ()
decΠ {suc j} d with d zero | decΠ (λ i → d (suc i))
... | yes x | yes h = yes λ { zero → x ; (suc i) → h i }
... | no n | _ = no λ h → n (h zero)
... | yes _ | no k = no λ h → k (λ i → h (suc i))
decΣ : ∀ {j} {P : Fin j → Set} → (∀ i → Dec (P i)) → Dec (Σ _ P)
decΣ {zero} d = no λ { (() , _) }
decΣ {suc j} d with d zero | decΣ (λ i → d (suc i))
... | yes x | _ = yes (zero , x)
... | no _ | yes (i , y) = yes (suc i , y)
... | no n | no k = no λ { (zero , x) → n x ; (suc i , y) → k (i , y) }
dDes : ∀ v → Dec (Des v)
dDes tr = yes tt ; dDes bo = yes tt ; dDes fa = no λ z → z
dFls : ∀ v → Dec (Fls v)
dFls tr = no λ z → z ; dFls bo = yes tt ; dFls fa = yes tt
module _ {σ : Sig} (M : Str σ) where
  decVer : ∀ {k} (φ : Fm σ k) e → Dec (Ver M φ e)
  decFal : ∀ {k} (φ : Fm σ k) e → Dec (Fal M φ e)
  decVer (u ≐ w) e = eqFin _ _
  decVer (rel r us) e = dDes _
  decVer ⊥′ e = no λ z → z
  decVer (φ ⇒ ψ) e = dec⊎ (decFal φ e) (decVer ψ e)
  decVer (all φ) e = decΠ λ a → decVer φ (a ▸ e)
  decFal (u ≐ w) e = dec¬ (eqFin _ _)
  decFal (rel r us) e = dFls _
  decFal ⊥′ e = yes tt
  decFal (φ ⇒ ψ) e = dec× (decVer φ e) (decFal ψ e)
  decFal (all φ) e = decΣ λ a → decFal φ (a ▸ e)
```

**M8.3** (proof `interp`). The two sides are connected by evaluation (M3.4).
Let `F` be a finite first-order logic over a signature `σ` and `P` a family of
types over `Sent σ`. If every rule instance of `F` maps elements of `P` at the
sentences of its premises to an element of `P` at the sentence of its
conclusion, then every proof term of `F` computes an element of `P` at its
sentence from elements of `P` at its hypotheses. For `P = Prf σ Y` the
elements are proofs in `FOL σ` from `Y`; for `P = sat M` they are
verifications in a finite LP-structure `M`.

**M8.4** (proof `inessJ`). The contradictory theory `ThJ` (M7.7) is not finite
and has a reduction to a finite theory (D6.1).

```agda
interp : ∀ {σ} (F : FFOL σ) (P : Pred (Sent σ)) {X i}
       → Model (λ j → P (sent F j)) (rules F)
       → X ⊆ (λ j → P (sent F j))
       → Pf (rules F) X i → P (sent F i)
interp F P = run (λ j → P (sent F j))
inessJ : Σ (Listed ThJ → ⊥) λ _ → FinRed ThJ
inessJ = noFinLP ThJ (λ {φ} → thJ {φ})
       , fromDec (λ φ → decVer J φ (λ ()))
```
