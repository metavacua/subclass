# 06 Reductions to finite theories

**System A6.** Logic and language: Agda 2.6.3, `--safe`. Theory: module
`06-reductions` (imports `05-finite-first-order-logics`). **D**: definition.
**M**: theorem of A6, with its proof term.

**D6.1.** A reduction `r : FinRed T` of a set `T` of sentences of a language
`S` to a finite theory consists of a finite logic `RL (R r)` on a language
`Fin (n r)`, a finite theory `F r` of it, and a map `ρ r` from `S` with
`T φ ⇔ F r (ρ r φ)` for every `φ`. For a consequence system `L` on `S`, `r` is
conservative when, for every set `X` of further hypotheses, a sentence follows
from `T ∪ X` in `L` iff its image follows from `F r` and the image of `X`.

```agda
{-# OPTIONS --safe #-}
module 06-reductions where
open import 05-finite-first-order-logics public
_∪_ : {S : Set} → Pred S → Pred S → Pred S
(X ∪ Y) φ = X φ ⊎ Y φ
Im : {S S′ : Set} → (S → S′) → Pred S → Pred S′
Im ρ X ψ = Σ _ λ φ → X φ × (ρ φ ≡ ψ)
record FinRed {S : Set} (T : Pred S) : Set₁ where
  field n   : Nat
        R   : List (Rule (Fin n))
        F   : Pred (Fin n)
        thF : Theory (RL R) F
        fin : Listed F
        ρ   : S → Fin n
        red : ∀ φ → T φ ⇔ F (ρ φ)
open FinRed public
Conservative : {S : Set} (L : CS S) (T : Pred S) → FinRed T → Set₁
Conservative L T r = ∀ X φ →
  C L (T ∪ X) φ ⇔ Pf (R r) (F r ∪ Im (ρ r) X) (ρ r φ)
```

**M6.2** (proofs `one`, `conj`). For every consequence system `L` and theory
`T` of `L`, let `i` be a proof that `T` is inconsistent. Then `one T i` is a
conservative reduction of `T` to a finite theory: to the theory that contains
the one sentence of the logic `RL []` on `Fin 1`.

**M6.3** (proof `inessFOL`). For every signature `σ` and theory `T` in
standard formalization over `σ`, let `i` be a proof that `T` is inconsistent.
Then `T` is not finite, and `one T i` is a conservative reduction of `T` to a
finite theory.

**M6.4** (proofs `toDec`, `fromDec`). For every language `S`, a set of
sentences of `S` has a reduction to a finite theory iff it is decidable.

```agda
one : {S : Set} (T : Pred S) → Inconsistent T → FinRed T
one T i = record
  { n = 1 ; R = [] ; F = λ _ → ⊤ ; thF = λ _ → tt ; ρ = λ _ → zero
  ; fin = (zero ∷ []) , (λ { {zero} _ → here }) , (λ _ → tt)
  ; red = λ φ → (λ _ → tt) , (λ _ → i φ) }
conj : {S : Set} (L : CS S) (T : Pred S) → Theory L T
     → (i : Inconsistent T) → Conservative L T (one T i)
conj L T th i X φ = (λ _ → hyp (inl tt)) , (λ _ → ext L (inl (i φ)))
inessFOL : ∀ {σ} (T : Pred (Sent σ)) (th : Std σ T)
         → (i : Inconsistent T)
         → Σ (Listed T → ⊥) λ _ → Conservative (FOL σ) T (one T i)
inessFOL {σ} T th i = noFinFOL σ T th , conj (FOL σ) T th i
toDec : {S : Set} {T : Pred S} → FinRed T → Decidable T
toDec r φ = dm (red r φ) (decListed eqFin (F r) (fin r) (ρ r φ))
ch : {A : Set} → Dec A → Σ (Fin 2) λ x → A ⇔ (x ≡ zero)
ch (yes y) = zero , (λ _ → refl) , (λ _ → y)
ch (no k) = suc zero , (λ y → absurd (k y)) , (λ ())
fromDec : {S : Set} {T : Pred S} → Decidable T → FinRed T
fromDec d = record
  { n = 2 ; R = [] ; F = _≡ zero ; thF = idTh _
  ; fin = (zero ∷ []) , (λ { refl → here }) , (λ { here → refl })
  ; ρ = λ φ → fst (ch (d φ)) ; red = λ φ → snd (ch (d φ)) }
```
