# 07 Paraconsistent theories

**System A7.** Logic and language: Agda 2.6.3, `--safe`. Theory: module
`07-paraconsistent-theories` (imports `06-reductions`). **D**: definition.
**M**: theorem of A7, with its proof term. **T**: theorem of an object system
(D2.2). **R**: metalanguage remark.

**D7.1.** A finite LP-structure `M : Str σ` has the domain `Fin (suc (m M))`
and interprets each function symbol by a function and each predicate symbol by
a function into the values `tr` (true only), `bo` (both), `fa` (false only).
`Ver M φ e` is the type of verifications, `Fal M φ e` the type of
falsifications of `φ` in `M` under the assignment `e`. An atomic formula
`rel r us` is verified at `tr` and `bo` and falsified at `bo` and `fa`.
`all φ` is verified by a function from the elements to verifications of `φ`,
and falsified by an element with a falsification of `φ`.

**R7.2.** Metalanguage remark on D7.1. This is the relational semantics of the
logic of paradox, with `φ ⇒ ψ` as material implication, `⊥′` falsified only,
and two-valued equality.

```agda
{-# OPTIONS --safe #-}
module 07-paraconsistent-theories where
open import 06-reductions public
data V : Set where tr bo fa : V
Des Fls : V → Set
Des fa = ⊥ ; Des _ = ⊤
Fls tr = ⊥ ; Fls _ = ⊤
record Str (σ : Sig) : Set where
  field m  : Nat
        fI : (g : Fn σ) → Vec (Fin (suc m)) (arF σ g) → Fin (suc m)
        rI : (r : Pr σ) → Vec (Fin (suc m)) (arP σ r) → V
open Str public
module _ {σ : Sig} (M : Str σ) where
  D : Set
  D = Fin (suc (m M))
  ev  : ∀ {k} → (Fin k → D) → Tm σ k → D
  evs : ∀ {k j} → (Fin k → D) → Vec (Tm σ k) j → Vec D j
  ev e (var i) = e i
  ev e (fn g us) = fI M g (evs e us)
  evs e [] = [] ; evs e (u ∷ us) = ev e u ∷ evs e us
  Ver Fal : ∀ {k} → Fm σ k → (Fin k → D) → Set
  Ver (u ≐ w) e = ev e u ≡ ev e w
  Ver (rel r us) e = Des (rI M r (evs e us))
  Ver ⊥′ e = ⊥
  Ver (φ ⇒ ψ) e = Fal φ e ⊎ Ver ψ e
  Ver (all φ) e = ∀ a → Ver φ (a ▸ e)
  Fal (u ≐ w) e = ev e u ≡ ev e w → ⊥
  Fal (rel r us) e = Fls (rI M r (evs e us))
  Fal ⊥′ e = ⊤
  Fal (φ ⇒ ψ) e = Ver φ e × Fal ψ e
  Fal (all φ) e = Σ D λ a → Fal φ (a ▸ e)
```

**D7.3.** `sat M φ` is the type of verifications of the sentence `φ` in `M`.
`LPf σ` is the consequence system `Sem sat` (D2.7) of the finite LP-structures
over `σ`.

**M7.4** (proofs `kfLP`, `noFinLP`). Every sentence `kf σ n` (T4.5) has a
proof from `∅` in `LPf σ`. Hence no theory of `LPf σ` is finite, for every
signature `σ`.

```agda
sat : ∀ {σ} → Str σ → Pred (Sent σ)
sat M φ = Ver M φ (λ ())
LPf : (σ : Sig) → CS (Sent σ)
LPf σ = Sem sat
kfLP : ∀ {σ} n → C (LPf σ) ∅ (kf σ n)
kfLP zero M h = inl tt ; kfLP (suc n) M h = inr (inl tt)
noFinLP : ∀ {σ} (T : Pred (Sent σ)) → Theory (LPf σ) T → Listed T → ⊥
noFinLP {σ} = noFin σ (LPf σ) kfLP
```

**D7.5.** `σ₀` has the unary predicate symbols `n : Nat` and no function
symbol. `K v` is the LP-structure over `σ₀` with one element, at which each
predicate `n` has the value `v n`; `J` is `K (λ _ → bo)`. `q n` says that the
predicate `n` holds of every element, and `θ` is `q 0`. `ThJ` is the set of
sentences verified in `J`.

**T7.6** (logic `LPf σ₀`; language `Sent σ₀`; theory `ThJ`; proofs
`λ M h → h {θ} verθ` and `λ M h → h {¬′ σ₀ θ} falθ`). The sentences `θ` and
`¬′ σ₀ θ` are theorems: `thmθ`, `thm¬θ`.

**M7.7** (proofs `sepLP`, `notExpl`). `ThJ` is a theory of `LPf σ₀` that is
contradictory and not inconsistent: `⊥′` is not in `ThJ`. `LPf σ₀` is not
explosive for `¬′ σ₀`.

**D7.8.** `off k n` is `fa` if `k` and `n` are equal, and `bo` otherwise. For
a set `A` of numbers, `TA A` is the set of sentences verified in `J` and in
every structure `K (off (suc n))` with `A n`.

**M7.9** (proofs `thA`, `sepA`, `redA`). For every set `A` of numbers, `TA A`
is a theory of `LPf σ₀` that is contradictory and not inconsistent, and every
reduction of `TA A` to a finite theory (D6.1) computes, for every `n`, a
decision of `A n → ⊥`.

```agda
σ₀ : Sig
σ₀ = record { Fn = ⊥ ; Pr = Nat ; arF = λ () ; arP = λ _ → 1 }
K : (Nat → V) → Str σ₀
K v = record { m = 0 ; fI = λ () ; rI = λ r _ → v r }
J : Str σ₀
J = K (λ _ → bo)
q : Nat → Sent σ₀
q n = all (rel n (var zero ∷ []))
θ : Sent σ₀
θ = q 0
ThJ : Pred (Sent σ₀)
ThJ = sat J
verθ : ThJ θ
verθ a = tt
falθ : ThJ (¬′ σ₀ θ)
falθ = inl (zero , tt)
thmθ thm¬θ : Thm (LPf σ₀) ThJ
thmθ = θ by (λ M h → h {θ} verθ)
thm¬θ = ¬′ σ₀ θ by (λ M h → h {¬′ σ₀ θ} falθ)
thJ : Theory (LPf σ₀) ThJ
thJ c = c J (λ x → x)
sepLP : Theory (LPf σ₀) ThJ × Contradictory (¬′ σ₀) ThJ
      × (Inconsistent ThJ → ⊥)
sepLP = (λ {φ} → thJ {φ}) , (θ , verθ , falθ) , (λ i → i ⊥′)
notExpl : Explosive (LPf σ₀) (¬′ σ₀) → ⊥
notExpl e = e θ ⊥′ J (λ { (inl refl) → verθ ; (inr refl) → falθ })
off : Nat → Nat → V
off zero zero = fa ; off (suc k) (suc n) = off k n ; off _ _ = bo
offD : ∀ n → Des (off n n) → ⊥
offD zero d = d ; offD (suc n) = offD n
offN : ∀ k n → (k ≡ n → ⊥) → Des (off k n)
offN zero zero h = h refl ; offN zero (suc _) h = tt
offN (suc _) zero h = tt
offN (suc k) (suc n) h = offN k n λ { refl → h refl }
module _ (A : Pred Nat) where
  TA : Pred (Sent σ₀)
  TA φ = ThJ φ × (∀ n → A n → sat (K (off (suc n))) φ)
  thA : Theory (LPf σ₀) TA
  thA c = c J fst , λ n a → c (K (off (suc n))) (λ x → snd x n a)
  sepA : Contradictory (¬′ σ₀) TA × (Inconsistent TA → ⊥)
  sepA = (θ , (verθ , λ _ _ _ → tt) , (falθ , λ _ _ → inl (zero , tt)))
       , (λ i → fst (i ⊥′))
  redA : FinRed TA → ∀ n → Dec (A n → ⊥)
  redA r n with toDec r (q (suc n))
  ... | yes (_ , h) = yes λ a → offD n (h n a zero)
  ... | no k = no λ na → k ((λ _ → tt)
    , λ j aj _ → offN j n (λ { refl → na aj }))
```
