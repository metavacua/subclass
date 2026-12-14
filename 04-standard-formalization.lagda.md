# 04 Standard formalization

**System A4.** Logic and language: Agda 2.6.3, `--safe`. Theory: module
`04-standard-formalization` (imports `02-consequence-systems`). **D**:
definition. **M**: theorem of A4, with its proof term. **T**: theorem of an
object system (D2.2). **R**: metalanguage remark.

**D4.1.** A signature `σ` has a type `Fn σ` of function symbols and a type
`Pr σ` of predicate symbols, each symbol with an arity. Terms `Tm σ n` and
formulas `Fm σ n` have their free variables among `n` variables. Formulas are
equations `u ≐ w`, atomic formulas `rel r us`, `⊥′`, implications `φ ⇒ ψ` and
generalizations `all φ`. The language of `σ` is `Sent σ`, the formulas without
free variables.

**R4.2.** Metalanguage remark on D4.1. The symbols of `σ` are the non-logical
constants. [TMR53]: "the set of constants is either finite or denumerable. The
constants are divided into logical and non-logical ones." D4.1 puts no
condition on `Fn σ` and `Pr σ`: they may be finite or infinite, with or
without decidable equality.

**D4.3.** `subF s φ` substitutes the terms `s i` for the variables `i` of `φ`;
`φ [ u ]` substitutes `u` for variable 0; `shift φ` adds one to every
variable.

```agda
{-# OPTIONS --safe #-}
module 04-standard-formalization where
open import 02-consequence-systems public
record Sig : Set₁ where
  field Fn Pr : Set
        arF   : Fn → Nat
        arP   : Pr → Nat
open Sig public
data Vec (A : Set) : Nat → Set where
  []  : Vec A zero
  _∷_ : ∀ {n} → A → Vec A n → Vec A (suc n)
module _ (σ : Sig) where
  infixr 6 _⇒_ ; infix 7 _≐_
  data Tm (n : Nat) : Set where
    var : Fin n → Tm n
    fn  : (g : Fn σ) → Vec (Tm n) (arF σ g) → Tm n
  data Fm (n : Nat) : Set where
    _≐_ : Tm n → Tm n → Fm n
    rel : (r : Pr σ) → Vec (Tm n) (arP σ r) → Fm n
    ⊥′  : Fm n
    _⇒_ : Fm n → Fm n → Fm n
    all : Fm (suc n) → Fm n
  Sent : Set
  Sent = Fm zero
  ¬′ : ∀ {n} → Fm n → Fm n
  ¬′ φ = φ ⇒ ⊥′
  ren  : ∀ {n m} → (Fin n → Fin m) → Tm n → Tm m
  rens : ∀ {n m j} → (Fin n → Fin m) → Vec (Tm n) j → Vec (Tm m) j
  ren ρ (var i) = var (ρ i)
  ren ρ (fn g us) = fn g (rens ρ us)
  rens ρ [] = [] ; rens ρ (u ∷ us) = ren ρ u ∷ rens ρ us
  up : ∀ {n m} → (Fin n → Tm m) → Fin (suc n) → Tm (suc m)
  up s zero = var zero ; up s (suc i) = ren suc (s i)
  sub  : ∀ {n m} → (Fin n → Tm m) → Tm n → Tm m
  subs : ∀ {n m j} → (Fin n → Tm m) → Vec (Tm n) j → Vec (Tm m) j
  sub s (var i) = s i
  sub s (fn g us) = fn g (subs s us)
  subs s [] = [] ; subs s (u ∷ us) = sub s u ∷ subs s us
  subF : ∀ {n m} → (Fin n → Tm m) → Fm n → Fm m
  subF s (u ≐ w) = sub s u ≐ sub s w
  subF s (rel r us) = rel r (subs s us)
  subF s ⊥′ = ⊥′
  subF s (φ ⇒ ψ) = subF s φ ⇒ subF s ψ
  subF s (all φ) = all (subF (up s) φ)
  _[_] : ∀ {n} → Fm (suc n) → Tm n → Fm n
  φ [ u ] = subF (u ▸ var) φ
  shift : ∀ {n} → Fm n → Fm (suc n)
  shift = subF (λ i → var (suc i))
```

**D4.4.** The logical axioms `Ax` are the propositional axioms `axK`, `axS`,
`axN`, the quantifier axioms `axI`, `axD`, `axV`, `axW`, the equality axioms
`axR`, `axE`, and every generalization of an axiom (`gen`). A proof in
`Prf X φ` of a sentence `φ` from a set `X` of sentences is a hypothesis, a
logical axiom, or an application of modus ponens. `FOL σ` is the consequence
system of these proofs: classical first-order predicate logic with equality
over `σ`. A theory in standard formalization over `σ` is a theory of `FOL σ`:
`Std σ T`. Adequacy of this calculus for two-valued semantics is the unproved
proposition U9.1.

```agda
  data Ax : ∀ {n} → Fm n → Set where
    axK : ∀ {n} (φ ψ : Fm n) → Ax (φ ⇒ ψ ⇒ φ)
    axS : ∀ {n} (φ ψ χ : Fm n)
        → Ax ((φ ⇒ ψ ⇒ χ) ⇒ (φ ⇒ ψ) ⇒ φ ⇒ χ)
    axN : ∀ {n} (φ : Fm n) → Ax (¬′ (¬′ φ) ⇒ φ)
    axI : ∀ {n} (φ : Fm (suc n)) (u : Tm n) → Ax (all φ ⇒ φ [ u ])
    axD : ∀ {n} (φ ψ : Fm (suc n))
        → Ax (all (φ ⇒ ψ) ⇒ all φ ⇒ all ψ)
    axV : ∀ {n} (φ : Fm n) → Ax (φ ⇒ all (shift φ))
    axW : ∀ {n} (φ : Fm n) → Ax (all (shift φ) ⇒ φ)
    axR : ∀ {n} (u : Tm n) → Ax (u ≐ u)
    axE : ∀ {n} (φ : Fm (suc n)) (u w : Tm n)
        → Ax (u ≐ w ⇒ φ [ u ] ⇒ φ [ w ])
    gen : ∀ {n} {φ : Fm (suc n)} → Ax φ → Ax (all φ)
  data Prf (X : Pred Sent) : Sent → Set where
    hyp : ∀ {φ} → X φ → Prf X φ
    ax  : ∀ {φ} → Ax φ → Prf X φ
    mp  : ∀ {φ ψ} → Prf X (φ ⇒ ψ) → Prf X φ → Prf X ψ
  bnd : ∀ {X Y} → X ⊆ Prf Y → Prf X ⊆ Prf Y
  bnd s (hyp x) = s x
  bnd s (ax a) = ax a
  bnd s (mp p q) = mp (bnd s p) (bnd s q)
  FOL : CS Sent
  FOL = record { C = Prf ; ext = hyp ; idem = bnd (λ p → p)
               ; mono = λ g → bnd (λ x → hyp (g x)) }
  Std : Pred Sent → Set
  Std = Theory FOL
```

**T4.5** (logic `FOL σ`; language `Sent σ`; theory `∅`; proof `kfP n`). Let
`kf 0` be `⊥′ ⇒ ⊥′ ⇒ ⊥′` and `kf (suc n)` be `kf n ⇒ ⊥′ ⇒ kf n`. For every `n`
the sentence `kf n` is a theorem: `kfT n`.

**M4.6** (proofs `μkf`, `infLang`). Let `μ (φ ⇒ ψ)` be `suc (μ φ)`, and let
`μ φ` be `zero` for every other sentence `φ`. Then `μ (kf n)` is `suc n`, and
for every signature `σ` the language `Sent σ` is not finite.

**M4.7** (proofs `noFin`, `noFinFOL`, `axInf`). Let `L` be a consequence
system on `Sent σ` in which every `kf n` has a proof from `∅`. Then no theory
of `L` is finite. Hence, for every signature, no theory in standard
formalization is finite, and the closure in `FOL σ` of a set of axioms, finite
or not, is not finite.

**M4.8** (proofs `explFOL`, `contraFOL`). For every signature `σ`, `FOL σ` is
explosive for `¬′`. Hence every contradictory theory in standard formalization
is inconsistent.

```agda
  kf : Nat → Sent
  kf zero = ⊥′ ⇒ ⊥′ ⇒ ⊥′ ; kf (suc n) = kf n ⇒ ⊥′ ⇒ kf n
  kfP : ∀ n → Prf ∅ (kf n)
  kfP zero = ax (axK ⊥′ ⊥′) ; kfP (suc n) = ax (axK (kf n) ⊥′)
  kfT : Nat → Thm FOL ∅
  kfT n = kf n by kfP n
  μ : Sent → Nat
  μ (φ ⇒ _) = suc (μ φ) ; μ _ = zero
  μkf : ∀ n → μ (kf n) ≡ suc n
  μkf zero = refl ; μkf (suc n) rewrite μkf n = refl
  infLang : Finite Sent → ⊥
  infLang (l , a) = unlisted μ kf μkf (λ _ → ⊤) (λ _ → tt)
    (l , (λ _ → a _) , (λ _ → tt))
  noFin : (L : CS Sent) → (∀ n → C L ∅ (kf n)) → (T : Pred Sent)
        → Theory L T → Listed T → ⊥
  noFin L h T th =
    unlisted μ kf μkf T (λ n → th (mono L (λ ()) (h n)))
  noFinFOL : (T : Pred Sent) → Std T → Listed T → ⊥
  noFinFOL = noFin FOL kfP
  axInf : (X : Pred Sent) → Listed (Prf X) → ⊥
  axInf X = noFinFOL (Prf X) (idem FOL)
  efq : ∀ {X} ψ → Prf X ⊥′ → Prf X ψ
  efq ψ p = mp (ax (axN ψ)) (mp (ax (axK ⊥′ (¬′ ψ))) p)
  explFOL : Explosive FOL ¬′
  explFOL φ ψ = efq ψ (mp (hyp (inr refl)) (hyp (inl refl)))
  contraFOL : ∀ T → Std T → Contradictory ¬′ T → Inconsistent T
  contraFOL = expl→ FOL ¬′ explFOL
```
