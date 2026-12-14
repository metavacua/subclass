# 02 Consequence systems

**System A2.** Logic and language: Agda 2.6.3, `--safe`. Theory: module
`02-consequence-systems` (imports `01-languages`). **D**: definition. **M**:
theorem of A2, with its proof term.

**D2.1.** A consequence system `L : CS S` on a language `S` is an operator
`C L` on sets of sentences that is extensive, monotone and idempotent. The
elements of `C L X φ` are the proofs of `φ` from `X` in `L`. A set `T` is a
theory of `L` when `C L T ⊆ T`.

**D2.2.** A theorem of the theory `T` in the logic `L` over the language `S`
is an element `φ by p` of `Thm L T`: a sentence `φ` of `S` with a proof `p` of
`φ` from `T` in `L`.

**D2.3.** `T` is inconsistent when it contains every sentence. For a negation
`¬_` on `S`, `T` is contradictory when it contains `φ` and `¬ φ` for some `φ`.

**M2.4** (proofs `decInc`, `incContra`). Every inconsistent theory of every
consequence system is decidable. For every negation, an inconsistent set of
sentences of a non-empty language is contradictory.

```agda
{-# OPTIONS --safe #-}
module 02-consequence-systems where
open import 01-languages public
record CS (S : Set) : Set₁ where
  field C    : Pred S → Pred S
        ext  : ∀ {X} → X ⊆ C X
        mono : ∀ {X Y} → X ⊆ Y → C X ⊆ C Y
        idem : ∀ {X} → C (C X) ⊆ C X
open CS public
∅ : {S : Set} → Pred S
∅ _ = ⊥
Theory : {S : Set} → CS S → Pred S → Set
Theory L T = C L T ⊆ T
record Thm {S : Set} (L : CS S) (T : Pred S) : Set where
  constructor _by_
  field sentence : S
        proof    : C L T sentence
Inconsistent : {S : Set} → Pred S → Set
Inconsistent T = ∀ φ → T φ
Contradictory : {S : Set} → (S → S) → Pred S → Set
Contradictory ¬_ T = Σ _ λ φ → T φ × T (¬ φ)
decInc : {S : Set} (L : CS S) (T : Pred S) → Theory L T
       → Inconsistent T → Decidable T
decInc L T th i φ = yes (i φ)
incContra : {S : Set} (¬_ : S → S) (T : Pred S) → S → Inconsistent T
          → Contradictory ¬_ T
incContra ¬_ T φ i = φ , i φ , i (¬ φ)
```

**D2.5.** `L` is explosive for `¬_` when, for every `φ`, every sentence has a
proof in `L` from the set `Pair φ` of `φ` and `¬ φ`.

**M2.6** (proofs `expl→`, `expl←`). For every consequence system `L` and every
negation `¬_` on its language, `L` is explosive for `¬_` iff every
contradictory theory of `L` is inconsistent.

```agda
module _ {S : Set} (L : CS S) (¬_ : S → S) where
  Pair : S → Pred S
  Pair φ χ = (χ ≡ φ) ⊎ (χ ≡ ¬ φ)
  Explosive : Set
  Explosive = ∀ φ ψ → C L (Pair φ) ψ
  ContraInc : Set₁
  ContraInc = ∀ T → Theory L T → Contradictory ¬_ T → Inconsistent T
  expl→ : Explosive → ContraInc
  expl→ e T th (φ , x , nx) ψ =
    th (mono L (λ { (inl refl) → x ; (inr refl) → nx }) (e φ ψ))
  expl← : ContraInc → Explosive
  expl← c φ = c (C L (Pair φ)) (idem L)
    (φ , ext L (inl refl) , ext L (inr refl))
```

**D2.7.** A type `Mod` of models with a satisfaction relation `sat` defines
the consequence system `Sem sat`: a proof of `φ` from `X` maps every model
that satisfies `X` to its satisfaction of `φ`.

**M2.8** (proof `finAx`). `FinAx L T`: `T` is the closure in `L` of the set of
members of a list, that is, `T` is finitely axiomatizable in `L`. Every finite
theory of every consequence system `L` is finitely axiomatizable in `L`.

```agda
Sem : {S Mod : Set} → (Mod → Pred S) → CS S
Sem sat = record
  { C    = λ X φ → ∀ M → (X ⊆ sat M) → sat M φ
  ; ext  = λ x M h → h x
  ; mono = λ g c M h → c M (λ x → h (g x))
  ; idem = λ c M h → c M (λ k → k M h) }
FinAx : {S : Set} → CS S → Pred S → Set
FinAx L T = Σ (List _) λ l → (T ⊆ C L (_∈ l)) × (C L (_∈ l) ⊆ T)
finAx : {S : Set} (L : CS S) (T : Pred S) → Theory L T → Listed T
      → FinAx L T
finAx L T th (l , i , o) =
  l , (λ x → ext L (i x)) , (λ c → th (mono L o c))
```
