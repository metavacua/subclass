import Mathlib.Computability.MyhillNerode
import Mathlib.Computability.RegularExpressions
import Mathlib.Computability.Halting
import Mathlib.Computability.Reduce
import Mathlib.Data.Set.Finite.Lemmas
import Mathlib.ModelTheory.Satisfiability

/-!
Metalanguage remark. Each `theorem t : A := p` below is a theorem of
Lean 4.37.0-rc2 in the theory of Mathlib at commit
`d13cbaa0e93b11069dfc3646e04aa9e004ab2e54` with the imports above; its
proof is the term `p`. Section `n` is stated in the note `0n-*.md`.
-/

open Set

/-! ## 1 Languages -/

namespace RegularExpression
variable {α : Type*}

def NoStar : RegularExpression α → Prop
  | plus P Q | comp P Q => P.NoStar ∧ Q.NoStar
  | star _ => False
  | _ => True

def word : List α → RegularExpression α
  | [] => epsilon
  | a :: w => comp (char a) (word w)

theorem word_spec (w : List α) :
    (word w).NoStar ∧ (word w).matches' = ({w} : Set (List α)) := by
  induction w with
  | nil => exact ⟨trivial, rfl⟩
  | cons a w ih => exact ⟨⟨trivial, ih.1⟩,
    (congrArg ((char a).matches' * ·) ih.2).trans image2_singleton⟩

end RegularExpression

namespace Language
variable {α : Type*} {L M : Language α}
open RegularExpression

theorem finite_iff_noStar :
    Set.Finite L ↔ ∃ r : RegularExpression α, r.NoStar ∧ r.matches' = L := by
  constructor
  · intro h
    induction L, h using Set.Finite.induction_on with
    | empty => exact ⟨zero, trivial, rfl⟩
    | @insert w s _ _ ih =>
      obtain ⟨r, hr, rfl⟩ := ih
      refine ⟨plus (word w) r, ⟨(word_spec w).1, hr⟩, ?_⟩
      simp only [matches', (word_spec w).2]
      exact singleton_union
  · rintro ⟨r, hr, rfl⟩
    induction r with
    | zero => exact finite_empty
    | epsilon | char _ => exact finite_singleton _
    | plus P Q hP hQ => exact (hP hr.1).union (hQ hr.2)
    | comp P Q hP hQ => exact (hP hr.1).image2 _ (hQ hr.2)
    | star => exact hr.elim

inductive IsStarFree : Language α → Prop
  | zero : IsStarFree 0
  | one : IsStarFree 1
  | char (a : α) : IsStarFree {[a]}
  | add {K N} : IsStarFree K → IsStarFree N → IsStarFree (K + N)
  | mul {K N} : IsStarFree K → IsStarFree N → IsStarFree (K * N)
  | compl {K} : IsStarFree K → IsStarFree Kᶜ

theorem IsStarFree.of_iff (h : L.IsStarFree) (e : ∀ w, w ∈ M ↔ w ∈ L) :
    M.IsStarFree :=
  Language.ext e ▸ h

theorem IsStarFree.of_noStar (r : RegularExpression α) (hr : r.NoStar) :
    IsStarFree r.matches' := by
  induction r with
  | zero => exact .zero
  | epsilon => exact .one
  | char a => exact .char a
  | plus P Q hP hQ => exact .add (hP hr.1) (hQ hr.2)
  | comp P Q hP hQ => exact .mul (hP hr.1) (hQ hr.2)
  | star => exact hr.elim

theorem IsStarFree.of_finite (h : Set.Finite L) : L.IsStarFree :=
  (finite_iff_noStar.1 h).elim fun r ⟨hr, e⟩ => e ▸ .of_noStar r hr

theorem IsRegular.of_finite (h : Set.Finite L) : L.IsRegular := by
  rw [isRegular_iff_finite_range_leftQuotient]
  refine (h.biUnion fun u _ => u.tails.finite_toSet).finite_subsets.subset ?_
  rintro _ ⟨x, rfl⟩ w hw
  exact mem_biUnion hw ((List.mem_tails w _).2 (List.suffix_append x w))

theorem IsRegular.mul (hL : L.IsRegular) (hM : M.IsRegular) :
    (L * M).IsRegular := by
  rw [isRegular_iff_finite_range_leftQuotient] at *
  refine (hL.image2 (fun A S => A * M + sSup S)
    hM.finite_subsets).subset ?_
  rintro _ ⟨x, rfl⟩
  refine ⟨_, ⟨x, rfl⟩,
    {N | ∃ y z, y ++ z = x ∧ y ∈ L ∧ M.leftQuotient z = N}, ?_, ?_⟩
  · rintro _ ⟨y, z, -, -, rfl⟩
    exact ⟨z, rfl⟩
  · ext w
    simp only [mem_leftQuotient, mem_mul, mem_add]
    constructor
    · rintro (⟨c, hc, v, hv, rfl⟩ | ⟨_, ⟨y, z, rfl, hy, rfl⟩, hw⟩)
      · exact ⟨x ++ c, hc, v, hv, by simp⟩
      · exact ⟨y, hy, z ++ w, hw, by simp⟩
    · rintro ⟨u, hu, v, hv, h⟩
      rcases List.append_eq_append_iff.1 h with
        ⟨a, rfl, rfl⟩ | ⟨c, rfl, rfl⟩
      · exact Or.inr ⟨_, ⟨u, a, rfl, hu, rfl⟩, hv⟩
      · exact Or.inl ⟨c, hu, v, hv, rfl⟩

theorem IsStarFree.isRegular (h : L.IsStarFree) : L.IsRegular := by
  induction h with
  | zero => exact .of_finite finite_empty
  | one | char _ => exact .of_finite (finite_singleton _)
  | add _ _ hL hM => exact hL.add hM
  | mul _ _ hL hM => exact hL.mul hM
  | compl _ hL => exact hL.compl

theorem IsStarFree.inf (hL : L.IsStarFree) (hM : M.IsStarFree) :
    (L ⊓ M).IsStarFree :=
  (hL.compl.add hM.compl).compl.of_iff fun w => by
    simp only [mem_inf]
    exact (not_or.trans (and_congr not_not not_not)).symm

theorem IsStarFree.has (a : α) : IsStarFree {w : List α | a ∈ w} :=
  ((IsStarFree.zero.compl.mul (.char a)).mul IsStarFree.zero.compl).of_iff
    fun w => by
      simp only [mem_mul]
      constructor
      · intro h
        obtain ⟨s, t, rfl⟩ := List.mem_iff_append.1 h
        exact ⟨s ++ [a], ⟨s, id, [a], rfl, rfl⟩, t, id, by simp⟩
      · rintro ⟨_, ⟨s, -, _, rfl, rfl⟩, t, -, rfl⟩
        exact List.mem_iff_append.2 ⟨s, t, by simp⟩

theorem IsStarFree.biInter {ι : Type*} {A : Set ι} (hA : A.Finite)
    {K : ι → Language α} (h : ∀ i, (K i).IsStarFree) :
    IsStarFree {w | ∀ i ∈ A, w ∈ K i} := by
  induction A, hA using Set.Finite.induction_on with
  | empty => exact IsStarFree.zero.compl.of_iff fun w =>
    iff_of_true (fun _ h => (notMem_empty _ h).elim) (notMem_zero w)
  | @insert i A _ _ ih =>
    exact ((h i).inf ih).of_iff fun w => forall_eq_or_imp

theorem IsStarFree.of_content [Finite α] (P : Set α → Prop) :
    IsStarFree {w : List α | P {a | a ∈ w}} := by
  have hE (X : Set α) : IsStarFree {w : List α | {a | a ∈ w} = X} := by
    refine (IsStarFree.biInter (toFinite univ)
      (K := fun a => {w : List α | a ∈ w ↔ a ∈ X}) fun a => ?_).of_iff
        fun w => Set.ext_iff.trans
          (forall_congr' fun a => (imp_iff_right (mem_univ a)).symm)
    by_cases h : a ∈ X
    · exact (IsStarFree.has a).of_iff fun w => iff_true_right h
    · exact (IsStarFree.has a).compl.of_iff fun w => iff_false_right h
  exact (IsStarFree.biInter (toFinite {X | ¬ P X})
    fun X => (hE X).compl).of_iff fun w =>
      ⟨fun h X hX e => hX (e ▸ h), fun h => by_contra fun hn => h _ hn rfl⟩

theorem _root_.Set.Finite.primrecPred {β : Type*} [Primcodable β]
    {s : Set β} (h : s.Finite) : PrimrecPred (· ∈ s) := by
  classical
  induction s, h using Set.Finite.induction_on with
  | empty => exact ⟨inferInstance, (Primrec.const false).of_eq (by simp)⟩
  | @insert a s _ _ ih =>
    exact ((Primrec.eq.comp Primrec.id (Primrec.const a)).or ih).of_eq
      (by simp)

theorem computablePred_of_finite [Primcodable α] (h : Set.Finite L) :
    ComputablePred (· ∈ L) :=
  h.primrecPred.computablePred

theorem IsRegular.computablePred [Primcodable α] [Finite α]
    (h : L.IsRegular) : ComputablePred (· ∈ L) := by
  obtain ⟨σ, _, M, rfl⟩ := h
  rw [← DFA.accepts_reindex M (Fintype.equivFin σ)]
  generalize DFA.reindex (Fintype.equivFin σ) M = N
  have h : Primrec N.eval :=
    Primrec.list_foldl Primrec.id (Primrec.const N.start)
      ((Primrec.dom_finite fun p : Fin _ × α => N.step p.1 p.2).comp
        Primrec.snd).to₂
  exact ((toFinite N.accept).primrecPred.comp h).computablePred

end Language

/-! ## 2 Logics and theories -/

section
variable {S : Type*} {T : Set S}

def Inconsistent (T : Set S) : Prop := T = univ

def Contradictory (N : S → S → Prop) (T : Set S) : Prop :=
  ∃ φ ψ, N φ ψ ∧ φ ∈ T ∧ ψ ∈ T

theorem contradictory_of_inconsistent {N : S → S → Prop}
    (h : Inconsistent T) (hN : ∃ φ ψ, N φ ψ) : Contradictory N T :=
  let ⟨φ, ψ, hN⟩ := hN
  ⟨φ, ψ, hN, h ▸ mem_univ φ, h ▸ mem_univ ψ⟩

theorem computablePred_of_inconsistent [Primcodable S]
    (h : Inconsistent T) : ComputablePred (· ∈ T) :=
  h ▸ ⟨inferInstance, Computable.const true⟩

theorem finite_image_encode {Γ : Type*} (e : Computability.Encoding S Γ) :
    (e.encode '' T).Finite ↔ T.Finite :=
  finite_image_iff e.encode_injective.injOn

namespace ClosureOperator
variable (C : ClosureOperator (Set S))

def FinAx (T : Set S) : Prop := ∃ X : Set S, X.Finite ∧ C X = T

def Explosive (N : S → S → Prop) : Prop :=
  ∀ X φ ψ, N φ ψ → φ ∈ C X → ψ ∈ C X → C X = univ

def Implicative (imp : S → S → S) : Prop :=
  ∀ X φ ψ, imp φ ψ ∈ C X ↔ ψ ∈ C (insert φ X)

def Adjunctive (conj : S → S → S) : Prop := ∀ φ ψ, conj φ ψ ∈ C {φ, ψ}

def restrict (F : Set S) : ClosureOperator (Set F) :=
  .mk' (fun X => Subtype.val ⁻¹' C (Subtype.val '' X))
    (fun _ _ h => preimage_mono (C.monotone (image_mono h)))
    (fun _ x hx => C.le_closure _ ⟨x, hx, rfl⟩)
    (fun _ => preimage_mono
      (C.closure_min (image_preimage_subset _ _) (C.isClosed_closure _)))

theorem isClosed_of_inconsistent (h : Inconsistent T) : C.IsClosed T :=
  h ▸ C.isClosed_iff.2 C.closure_top

theorem inconsistent_of_contradictory {N : S → S → Prop}
    (hC : C.Explosive N) (hT : C.IsClosed T) (h : Contradictory N T) :
    Inconsistent T :=
  let ⟨φ, ψ, hN, hφ, hψ⟩ := h
  hT.closure_eq ▸ hC T φ ψ hN (C.le_closure T hφ) (C.le_closure T hψ)

theorem finAx_of_finite (hT : C.IsClosed T) (h : T.Finite) : C.FinAx T :=
  ⟨T, h, hT.closure_eq⟩

theorem infinite_of_implicative {imp : S → S → S} (h : C.Implicative imp)
    (hi : (range fun φ => imp φ φ).Infinite) (hT : C.IsClosed T) :
    T.Infinite :=
  hi.mono <| by
    rintro _ ⟨φ, rfl⟩
    exact hT.closure_eq ▸ (h T φ φ).2 (C.le_closure _ (mem_insert φ T))

theorem infinite_of_adjunctive {conj : S → S → S} (h : C.Adjunctive conj)
    (μ : S → ℕ) (hμ : ∀ φ, μ φ < μ (conj φ φ)) (hT : C.IsClosed T)
    (hne : T.Nonempty) : T.Infinite := fun hf => by
  obtain ⟨φ, hφ, hm⟩ := exists_max_image T μ hf hne
  refine (hμ φ).not_ge (hm _ (hT.closure_eq ▸ C.monotone ?_ (h φ φ)))
  simpa using hφ

theorem not_explosive_of_finite [Infinite S] {N : S → S → Prop}
    (hT : C.IsClosed T) (hf : T.Finite) (h : Contradictory N T) :
    ¬ C.Explosive N :=
  fun hC => infinite_univ (C.inconsistent_of_contradictory hC hT h ▸ hf)

/-! ## 3 The automaton of a logic -/

def toDFA (A : Set (Set S)) : DFA S (Set S) where
  step T a := C (insert a T)
  start := C ∅
  accept := A

theorem eval_toDFA (A : Set (Set S)) (w : List S) :
    (C.toDFA A).eval w = C {a | a ∈ w} := by
  induction w using List.reverseRecOn with
  | nil => simp [toDFA, DFA.eval]
  | append_singleton w a ih =>
    rw [DFA.eval_append_singleton, ih]
    exact (C.closure_sup_closure_right {a} _).trans
      (congrArg C (Set.ext fun b => by simp [or_comm]))

def sequents (φ : S) : Language S := {w | φ ∈ C {a | a ∈ w}}

theorem accepts_toDFA (φ : S) :
    (C.toDFA {T | φ ∈ T}).accepts = C.sequents φ := by
  ext w
  rw [DFA.mem_accepts, eval_toDFA]
  rfl

theorem isRegular_sequents [Finite S] (φ : S) : (C.sequents φ).IsRegular :=
  have := Fintype.ofFinite (Set S)
  Language.isRegular_iff.2 ⟨Set S, this, _, C.accepts_toDFA φ⟩

theorem isStarFree_sequents [Finite S] (φ : S) :
    (C.sequents φ).IsStarFree :=
  Language.IsStarFree.of_content fun X => φ ∈ C X

theorem computablePred_sequents [Primcodable S] [Finite S] (φ : S) :
    ComputablePred (· ∈ C.sequents φ) :=
  (C.isRegular_sequents φ).computablePred

theorem exists_eval_eq_iff (A : Set (Set S)) (T : Set S) :
    (∃ w, (C.toDFA A).eval w = T) ↔ C.FinAx T := by
  simp only [eval_toDFA]
  exact ⟨fun ⟨w, e⟩ => ⟨_, w.finite_toSet, e⟩,
    fun ⟨X, hX, e⟩ => ⟨hX.toFinset.toList, by simpa using e⟩⟩

theorem exists_eval_eq_iff_isClosed [Finite S] (A : Set (Set S))
    (T : Set S) : (∃ w, (C.toDFA A).eval w = T) ↔ C.IsClosed T := by
  rw [exists_eval_eq_iff]
  exact ⟨fun ⟨X, _, e⟩ => e ▸ C.isClosed_closure X,
    fun h => C.finAx_of_finite h (toFinite T)⟩

def axiomatizations (T : Set S) : Language S := {w | C {a | a ∈ w} = T}

theorem isStarFree_axiomatizations [Finite S] (T : Set S) :
    (C.axiomatizations T).IsStarFree :=
  Language.IsStarFree.of_content fun X => C X = T

end ClosureOperator

/-! ## 4 Sequents, proof terms and proof search -/

structure Rule (S : Type*) where
  prem : List S
  concl : S
deriving DecidableEq

inductive Pf (R : List (Rule S)) (Γ : List S) : S → Type _
  | hyp {φ} : φ ∈ Γ → Pf R Γ φ
  | app (r : Rule S) : r ∈ R → (∀ ψ ∈ r.prem, Pf R Γ ψ) → Pf R Γ r.concl

namespace Pf
variable {R R' : List (Rule S)} {Γ Δ : List S}

def bind (σ : ∀ ψ ∈ Γ, Pf R Δ ψ) : ∀ {φ}, Pf R Γ φ → Pf R Δ φ
  | _, hyp h => σ _ h
  | _, app r hr ps => app r hr fun ψ hψ => bind σ (ps ψ hψ)

def mono (h : R ⊆ R') : ∀ {φ}, Pf R Γ φ → Pf R' Γ φ
  | _, hyp hφ => hyp hφ
  | _, app r hr ps => app r (h hr) fun ψ hψ => mono h (ps ψ hψ)

end Pf

def ruleLogic (R : List (Rule S)) : ClosureOperator (Set S) :=
  .ofCompletePred (fun T => ∀ r ∈ R, (∀ ψ ∈ r.prem, ψ ∈ T) → r.concl ∈ T)
    fun _ h r hr hp => mem_sInter.2 fun T hT =>
      h T hT r hr fun ψ hψ => mem_sInter.1 (hp ψ hψ) T hT

theorem nonempty_pf_iff (R : List (Rule S)) (Γ : List S) (φ : S) :
    Nonempty (Pf R Γ φ) ↔ Γ ∈ (ruleLogic R).sequents φ := by
  constructor
  · rintro ⟨p⟩
    induction p with
    | hyp h => exact (ruleLogic R).le_closure _ h
    | app r hr _ ih => exact (ruleLogic R).isClosed_closure _ r hr ih
  · exact fun h => (ruleLogic R).closure_min
      (y := {φ | Nonempty (Pf R Γ φ)}) (fun ψ hψ => ⟨.hyp hψ⟩)
      (fun r hr hp => ⟨.app r hr fun ψ hψ => (hp ψ hψ).some⟩) h

theorem Pf.split [DecidableEq S] {R : List (Rule S)} {Γ : List S}
    (r : Rule S) : ∀ {φ}, Pf R Γ φ → Nonempty (Pf (R.erase r) Γ φ) ∨
      ∀ ψ ∈ r.prem, Nonempty (Pf (R.erase r) Γ ψ)
  | _, .hyp h => .inl ⟨.hyp h⟩
  | _, .app r' hr' ps => by
    by_cases hall : ∀ ψ ∈ r'.prem, Nonempty (Pf (R.erase r) Γ ψ)
    · by_cases e : r' = r
      · exact .inr fun ψ hψ => hall ψ (e ▸ hψ)
      · exact .inl ⟨.app r' ((List.mem_erase_of_ne e).2 hr')
          fun ψ hψ => (hall ψ hψ).some⟩
    · obtain ⟨ψ, hψ, hn⟩ := not_forall₂.1 hall
      exact .inr ((Pf.split r (ps ψ hψ)).resolve_left hn)

def search [DecidableEq S] (R : List (Rule S)) (Γ : List S) (φ : S) :
    Bool :=
  decide (φ ∈ Γ) || R.attach.any fun r =>
    decide (r.1.concl = φ) &&
      r.1.prem.all fun ψ => search (R.erase r.1) Γ ψ
termination_by R.length
decreasing_by
  rw [List.length_erase_of_mem r.2]
  exact Nat.pred_lt (List.length_pos_of_mem r.2).ne'

theorem search_iff [DecidableEq S] (R : List (Rule S)) (Γ : List S)
    (φ : S) : search R Γ φ = true ↔ Nonempty (Pf R Γ φ) := by
  fun_induction search R Γ φ with
  | case1 R φ ih =>
    simp only [Bool.or_eq_true, decide_eq_true_eq, List.any_eq_true,
      List.mem_attach, true_and, Bool.and_eq_true, List.all_eq_true,
      Subtype.exists]
    constructor
    · rintro (h | ⟨r, hr, rfl, hp⟩)
      · exact ⟨.hyp h⟩
      · exact ⟨.app r hr fun ψ hψ =>
          (((ih ⟨r, hr⟩ ψ).1 (hp ψ hψ)).some).mono List.erase_subset⟩
    · rintro ⟨h | ⟨r, hr, ps⟩⟩
      · exact .inl h
      · exact .inr ⟨r, hr, rfl, fun ψ hψ =>
          (ih ⟨r, hr⟩ ψ).2 ((Pf.split r (ps ψ hψ)).elim id (· ψ hψ))⟩

instance decidable_nonempty_pf [DecidableEq S] (R : List (Rule S))
    (Γ : List S) (φ : S) : Decidable (Nonempty (Pf R Γ φ)) :=
  decidable_of_iff _ (search_iff R Γ φ)

theorem finite_ruleLogic (R : List (Rule S)) {X : Set S} (hX : X.Finite) :
    (ruleLogic R X).Finite :=
  (hX.union (R.map Rule.concl).finite_toSet).subset <|
    (ruleLogic R).closure_min subset_union_left
      fun _ hr _ => Or.inr (List.mem_map_of_mem hr)

theorem not_inconsistent_of_finAx [Infinite S] (R : List (Rule S))
    (h : (ruleLogic R).FinAx T) : ¬ Inconsistent T := by
  obtain ⟨X, hX, rfl⟩ := h
  exact fun e => infinite_univ (e ▸ finite_ruleLogic R hX)

theorem exists_ruleLogic_eq [Finite S] (C : ClosureOperator (Set S)) :
    ∃ R : List (Rule S), ruleLogic R = C := by
  classical
  have := Fintype.ofFinite S
  refine ⟨(Finset.univ.filter fun p : Finset S × S =>
    p.2 ∈ C (p.1 : Set S)).toList.map fun p => ⟨p.1.toList, p.2⟩,
    ClosureOperator.ext _ _ fun X => subset_antisymm ?_ fun φ hφ => ?_⟩
  · refine (ruleLogic _).closure_min (C.le_closure X) fun r hr hp => ?_
    obtain ⟨⟨Y, φ⟩, hY, rfl⟩ := List.mem_map.1 hr
    exact C.closure_min (fun ψ hψ => hp ψ (Finset.mem_toList.2 hψ))
      (C.isClosed_closure X) (Finset.mem_filter.1 (Finset.mem_toList.1 hY)).2
  · refine (ruleLogic _).isClosed_closure X ⟨X.toFinset.toList, φ⟩
      (List.mem_map.2 ⟨(X.toFinset, φ), ?_, rfl⟩) fun ψ hψ => ?_
    · exact Finset.mem_toList.2 (Finset.mem_filter.2
        ⟨Finset.mem_univ _, by simpa using hφ⟩)
    · exact (ruleLogic _).le_closure X (by simpa using hψ)

theorem exists_pf_iff [Finite S] (C : ClosureOperator (Set S)) :
    ∃ R : List (Rule S), ∀ Γ φ, Nonempty (Pf R Γ φ) ↔ Γ ∈ C.sequents φ :=
  let ⟨R, e⟩ := exists_ruleLogic_eq C
  ⟨R, e ▸ nonempty_pf_iff R⟩

/-! ## 5 Reductions to finite theories -/

variable [Primcodable S]

def InessInf (T : Set S) : Prop :=
  ∃ (n : ℕ) (D : ClosureOperator (Set (Fin n))) (F : Set (Fin n)),
    D.IsClosed F ∧ (· ∈ T) ≤₀ (· ∈ F)

theorem inessInf_iff : InessInf T ↔ ComputablePred (· ∈ T) := by
  refine ⟨fun ⟨_, _, F, _, h⟩ => .computable_of_manyOneReducible h
    (toFinite F).primrecPred.computablePred, fun h => ?_⟩
  classical
  refine ⟨2, .id _, {1}, (ClosureOperator.id _).isClosed_iff.2 rfl,
    fun a => if a ∈ T then 1 else 0, ?_, fun a => ?_⟩
  · exact (Computable.cond h.decide (Computable.const 1)
      (Computable.const 0)).of_eq fun a => by by_cases a ∈ T <;> simp [*]
  · by_cases a ∈ T <;> simp [*]

theorem inessInf_of_inconsistent (h : Inconsistent T) : InessInf T :=
  inessInf_iff.2 (computablePred_of_inconsistent h)

end

open Nat.Partrec in
theorem exists_contradictory_not_inessInf :
    ∃ (C : ClosureOperator (Set (Code ⊕ Code))) (T : Set (Code ⊕ Code)),
      C.IsClosed T ∧ Contradictory (fun φ ψ => ψ = φ.swap) T ∧
        ¬ Inconsistent T ∧ ¬ InessInf T := by
  let T : Set (Code ⊕ Code) := {x | ∀ c, x = .inl c → (c.eval 0).Dom}
  have hT : ¬ InessInf T := fun h =>
    ComputablePred.halting_problem 0
      (ComputablePred.computable_of_manyOneReducible
        ⟨Sum.inl, Computable.sumInl, fun c => by simp [T]⟩
        (inessInf_iff.1 h))
  exact ⟨.id _, T, (ClosureOperator.id _).isClosed_iff.2 rfl,
    ⟨.inl .zero, _, rfl, by simp [T, Code.eval, pure, PFun.pure],
      by simp [T]⟩,
    fun h => hT (inessInf_of_inconsistent h), hT⟩

/-! ## 6 Theories in standard formalization -/

open FirstOrder

namespace FirstOrder.Language
variable (L : FirstOrder.Language)

def Cn : ClosureOperator (Set L.Sentence) :=
  .mk₂ (fun T => {φ | T ⊨ᵇ φ})
    (fun _ _ h => Theory.models_sentence_of_mem h)
    (fun _ _ h _ hφ => Theory.models_of_models_theory h hφ)

theorem imp_self_injective :
    Function.Injective fun φ : L.Sentence => φ.imp φ :=
  fun _ _ h => by injection h

instance infinite_sentence : Infinite L.Sentence :=
  not_finite_iff_infinite.1 fun _ => by
    obtain ⟨φ, h⟩ :=
      (Finite.injective_iff_surjective.1 L.imp_self_injective) .falsum
    cases h

theorem infinite_Cn (T : L.Theory) : (L.Cn T).Infinite :=
  (infinite_range_of_injective L.imp_self_injective).mono <| by
    rintro _ ⟨φ, rfl⟩
    exact Theory.models_sentence_iff.2 fun _ => (Sentence.realize_imp _).2 id

variable {L} {T : L.Theory}

theorem infinite_of_isClosed (hT : L.Cn.IsClosed T) : T.Infinite :=
  hT.closure_eq ▸ L.infinite_Cn T

theorem infinite_of_finAx (hT : L.Cn.FinAx T) : T.Infinite :=
  hT.elim fun X h => h.2 ▸ L.infinite_Cn X

theorem infinite_image_encode {Γ : Type*}
    (e : Computability.Encoding L.Sentence Γ) (hT : L.Cn.IsClosed T) :
    (e.encode '' T).Infinite :=
  mt (finite_image_encode e).1 (infinite_of_isClosed hT)

theorem ne_Cn_of_finite {C : ClosureOperator (Set L.Sentence)}
    (hT : C.IsClosed T) (h : T.Finite) : C ≠ L.Cn :=
  fun e => infinite_of_isClosed (e ▸ hT) h

theorem explosive_Cn : L.Cn.Explosive fun φ ψ => ψ = φ.not := by
  rintro X φ _ rfl hφ hψ
  refine eq_univ_of_forall fun χ => Theory.models_sentence_iff.2 fun M => ?_
  exact absurd (Theory.models_sentence_iff.1 hφ M)
    ((Sentence.realize_not _).1 (Theory.models_sentence_iff.1 hψ M))

theorem contradictory_iff_inconsistent (hT : L.Cn.IsClosed T) :
    Contradictory (fun φ ψ : L.Sentence => ψ = φ.not) T ↔ Inconsistent T :=
  ⟨L.Cn.inconsistent_of_contradictory explosive_Cn hT,
    fun h => contradictory_of_inconsistent h ⟨⊥, _, rfl⟩⟩

/-! ## 7 Finite first-order logics -/

structure FinFOL (L : FirstOrder.Language) where
  sent : Set L.Sentence
  finite : sent.Finite
  C : ClosureOperator (Set sent)

namespace FinFOL

def fragment (F : Set L.Sentence) (hF : F.Finite) : FinFOL L :=
  ⟨F, hF, L.Cn.restrict F⟩

def discrete (F : Set L.Sentence) (hF : F.Finite) : FinFOL L :=
  ⟨F, hF, .id _⟩

theorem exists_valid_notMem (K : FinFOL L) : ∃ φ ∈ L.Cn ∅, φ ∉ K.sent :=
  not_subset.1 fun h => L.infinite_Cn ∅ (K.finite.subset h)

theorem exists_theorems_ne (F : Set L.Sentence) (hF : F.Finite)
    (h : ∃ φ ∈ L.Cn ∅, φ ∈ F) :
    (discrete F hF).C ∅ ≠ (fragment F hF).C ∅ := fun e => by
  obtain ⟨φ, hφ, hF'⟩ := h
  have : (⟨φ, hF'⟩ : F) ∈ (fragment F hF).C ∅ :=
    L.Cn.monotone (empty_subset _) hφ
  exact (e ▸ this : (⟨φ, hF'⟩ : F) ∈ (discrete F hF).C ∅)

theorem exists_theory (U : Set L.Sentence) (hU : U.Finite) :
    ∃ (K : FinFOL L) (T : Set K.sent), K.C.IsClosed T ∧
      ¬ Inconsistent T ∧ Subtype.val '' T = U := by
  obtain ⟨χ, -, hχ⟩ := (discrete U hU).exists_valid_notMem
  refine ⟨discrete (insert χ U) (hU.insert χ), {x | x.1 ∈ U},
    (ClosureOperator.id _).isClosed_iff.2 rfl, fun h => ?_, ?_⟩
  · exact hχ (eq_univ_iff_forall.1 h ⟨χ, mem_insert χ U⟩)
  · exact (Subtype.image_preimage_coe _ U).trans (inter_eq_right.2
      (subset_insert χ U))

theorem exists_pf_iff (K : FinFOL L) :
    ∃ R : List (Rule K.sent), ∀ Γ φ,
      Nonempty (Pf R Γ φ) ↔ Γ ∈ K.C.sequents φ :=
  have := K.finite.to_subtype
  _root_.exists_pf_iff K.C

end FinFOL

theorem ruleLogic_ne_Cn (R : List (Rule L.Sentence)) : ruleLogic R ≠ L.Cn :=
  ne_Cn_of_finite ((ruleLogic R).isClosed_closure ∅)
    (finite_ruleLogic R finite_empty)

theorem contradictory_not_inconsistent (R : List (Rule L.Sentence))
    (θ : L.Sentence) :
    Contradictory (fun φ ψ => ψ = φ.not) (ruleLogic R {θ, θ.not}) ∧
      ¬ Inconsistent (ruleLogic R {θ, θ.not}) :=
  ⟨⟨θ, θ.not, rfl, (ruleLogic R).le_closure _ (mem_insert _ _),
      (ruleLogic R).le_closure _ (mem_insert_of_mem _ rfl)⟩,
    not_inconsistent_of_finAx R ⟨_, toFinite _, rfl⟩⟩

/-! ## 8 Connectives -/

variable {C : ClosureOperator (Set L.Sentence)}

theorem sizeOf_lt_inf (φ : L.Sentence) : sizeOf φ < sizeOf (φ ⊓ φ) := by
  show sizeOf φ < sizeOf ((φ.imp (φ.imp ⊥)).imp ⊥)
  simp
  omega

theorem not_implicative_of_finite (hT : C.IsClosed T) (hf : T.Finite) :
    ¬ C.Implicative (·.imp ·) := fun h =>
  C.infinite_of_implicative h
    (infinite_range_of_injective L.imp_self_injective) hT hf

theorem not_adjunctive_of_finite (hT : C.IsClosed T) (hf : T.Finite)
    (hne : T.Nonempty) : ¬ C.Adjunctive (· ⊓ ·) := fun h =>
  C.infinite_of_adjunctive h sizeOf sizeOf_lt_inf hT hne hf

def spine {α n} : L.BoundedFormula α n → Set (L.BoundedFormula α n)
  | .imp φ ψ => insert (φ.imp ψ) (spine ψ)
  | φ => {φ}

theorem spine_spec {α n} (χ : L.BoundedFormula α n) : χ ∈ spine χ ∧
    (spine χ).Finite ∧
      ∀ φ ψ : L.BoundedFormula α n, φ.imp ψ ∈ spine χ → ψ ∈ spine χ := by
  induction χ with
  | imp χ₁ χ₂ _ ih =>
    refine ⟨mem_insert _ _, ih.2.1.insert _, fun φ ψ h => ?_⟩
    rcases h with h | h
    · cases h
      exact mem_insert_of_mem _ ih.1
    · exact mem_insert_of_mem _ (ih.2.2 φ ψ h)
  | _ => simp [spine]

def mpLogic (L : FirstOrder.Language) : ClosureOperator (Set L.Sentence) :=
  .ofCompletePred (fun T => ∀ φ ψ, φ ∈ T → φ.imp ψ ∈ T → ψ ∈ T)
    fun _ h φ ψ hφ hψ => mem_sInter.2 fun T hT =>
      h T hT φ ψ (mem_sInter.1 hφ T hT) (mem_sInter.1 hψ T hT)

theorem mpLogic_spec :
    (∀ φ ψ : L.Sentence, ψ ∈ L.mpLogic {φ, φ.imp ψ}) ∧
      ∀ X : L.Theory, X.Finite → (L.mpLogic X).Finite := by
  refine ⟨fun φ ψ => L.mpLogic.isClosed_closure _ φ ψ
    (L.mpLogic.le_closure _ (mem_insert _ _))
    (L.mpLogic.le_closure _ (mem_insert_of_mem _ rfl)), fun X hX => ?_⟩
  refine (hX.biUnion fun χ _ => (spine_spec χ).2.1).subset
    (L.mpLogic.closure_min (fun χ hχ => mem_biUnion hχ (spine_spec χ).1) ?_)
  intro φ ψ _ h
  obtain ⟨χ, hχ, h⟩ := mem_iUnion₂.1 h
  exact mem_biUnion hχ ((spine_spec χ).2.2 φ ψ h)

/-! ## 9 Words as models of finite theories -/

inductive WordRel (α : Type) : ℕ → Type
  | letter : α → WordRel α 1
  | lt : WordRel α 2

def wordSig (α : Type) : FirstOrder.Language := ⟨fun _ => Empty, WordRel α⟩

variable {α : Type}

@[instance_reducible]
def wordStr (w : List α) : (wordSig α).Structure (Fin w.length) where
  funMap := fun f => f.elim
  RelMap := fun r x => match r, x with
    | .letter a, x => w.get (x 0) = a
    | .lt, x => x 0 < x 1

def wordModels (φ : (wordSig α).Sentence) : _root_.Language α :=
  {w | @Sentence.Realize _ (Fin w.length) (wordStr w) φ}

def wordModelsOf (T : (wordSig α).Theory) : _root_.Language α :=
  {w | ∀ φ ∈ T, w ∈ wordModels φ}

theorem wordModels_not (φ : (wordSig α).Sentence) :
    wordModels φ.not = (wordModels φ)ᶜ := by
  ext w
  exact @Sentence.realize_not _ (Fin w.length) (wordStr w) φ

theorem wordModels_inf (φ ψ : (wordSig α).Sentence) :
    wordModels (φ ⊓ ψ) = wordModels φ ⊓ wordModels ψ := by
  ext w
  exact @Sentence.realize_inf _ (Fin w.length) (wordStr w) φ ψ

theorem exists_wordModels_eq {T : (wordSig α).Theory} (h : T.Finite) :
    ∃ φ, wordModels φ = wordModelsOf T :=
  have := h.to_subtype
  ⟨.iInf ((↑) : T → _), _root_.Language.ext fun w =>
    letI := wordStr w
    BoundedFormula.realize_iInf.trans Subtype.forall⟩

def FODefinable (L : _root_.Language α) : Prop :=
  ∃ T : (wordSig α).Theory, T.Finite ∧ wordModelsOf T = L

def StarFreeCorrespondence (α : Type) [Finite α] : Prop :=
  ∀ L : _root_.Language α, L.IsStarFree ↔ FODefinable L

end FirstOrder.Language
