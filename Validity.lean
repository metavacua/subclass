import FiniteTheories

open Set FirstOrder

/-! ## Validity relative to a closure operator -/

def ValidIn {S : Type*} (C : ClosureOperator (Set S)) (T : Set S) : Prop :=
  C.IsClosed T ∧ ¬ Inconsistent T

theorem validIn_empty_iff {S : Type*} (C : ClosureOperator (Set S)) :
    ValidIn C ∅ ↔ C ∅ = ∅ ∧ Nonempty S := by
  refine and_congr C.isClosed_iff ⟨fun h => ?_, fun ⟨x⟩ h => ?_⟩
  · exact not_isEmpty_iff.1 fun _ => h (eq_univ_of_forall isEmptyElim)
  · exact (h ▸ mem_univ x : x ∈ (∅ : Set S))

namespace FirstOrder.Language
variable {L : FirstOrder.Language.{u, v}} {T : L.Theory}

/-! ## Classical validity: the theory of a nonempty class of models -/

abbrev Mod := Theory.ModelType.{u, v, max u v} (∅ : L.Theory)

def thOf (K : Set (Mod (L := L))) : L.Theory :=
  {φ | ∀ M ∈ K, φ.Realize M}

def StdValid (L : FirstOrder.Language.{u, v}) (T : L.Theory) : Prop :=
  ∃ K : Set (Mod (L := L)), K.Nonempty ∧ T = thOf K

theorem StdValid.isClosed (h : StdValid L T) : L.Cn.IsClosed T := by
  obtain ⟨K, -, rfl⟩ := h
  refine L.Cn.isClosed_iff.2 (subset_antisymm (fun φ hφ M hM => ?_)
    (L.Cn.le_closure _))
  have : Theory.Model M (thOf K) := ⟨fun ψ hψ => hψ M hM⟩
  exact Theory.models_sentence_iff.1 hφ (Theory.ModelType.of _ M)

theorem StdValid.not_inconsistent (h : StdValid L T) : ¬ Inconsistent T := by
  obtain ⟨K, ⟨M, hM⟩, rfl⟩ := h
  exact fun e => by simpa [Sentence.Realize] using (e ▸ mem_univ ⊥ :) M hM

theorem stdValid_iff_validIn : StdValid L T ↔ ValidIn L.Cn T := by
  refine ⟨fun h => ⟨h.isClosed, h.not_inconsistent⟩, fun ⟨hc, hi⟩ => ?_⟩
  by_cases hm : Nonempty (Theory.ModelType.{u, v, max u v} T)
  · obtain ⟨M₀⟩ := hm
    refine ⟨{M | Theory.Model M T}, ⟨Theory.ModelType.of ∅ M₀, M₀.is_model⟩,
      Set.ext fun φ => ⟨fun hφ M (hM : Theory.Model M T) =>
        Theory.realize_sentence_of_mem T hφ, fun hφ => ?_⟩⟩
    rw [← hc.closure_eq]
    exact Theory.models_sentence_iff.2 fun M =>
      hφ (Theory.ModelType.of ∅ M) M.is_model
  · exact (hi (eq_univ_of_forall fun φ => hc.closure_eq ▸
      Theory.models_sentence_iff.2 fun M => (hm ⟨M⟩).elim)).elim

theorem stdValid_Cn_iff (X : L.Theory) :
    StdValid L (L.Cn X) ↔ ¬ Inconsistent (L.Cn X) :=
  stdValid_iff_validIn.trans (and_iff_right (L.Cn.isClosed_closure X))

theorem not_stdValid_of_finite (hf : T.Finite) : ¬ StdValid L T :=
  fun h => infinite_of_isClosed h.isClosed hf

theorem not_stdValid_univ : ¬ StdValid L univ :=
  fun h => h.not_inconsistent rfl

theorem not_stdValid_empty : ¬ StdValid L ∅ :=
  not_stdValid_of_finite finite_empty

/-! ## Finite paraconsistent first-order theories -/

theorem finite_validIn_contradictory (R : List (Rule L.Sentence))
    (θ : L.Sentence) : (ruleLogic R {θ, θ.not}).Finite ∧
      ValidIn (ruleLogic R) (ruleLogic R {θ, θ.not}) ∧
      Contradictory (fun φ ψ => ψ = φ.not) (ruleLogic R {θ, θ.not}) :=
  let h := contradictory_not_inconsistent R θ
  ⟨finite_ruleLogic R (toFinite _),
    ⟨(ruleLogic R).isClosed_closure _, h.2⟩, h.1⟩

/-! ## Classical validity versus validity in a finite fragment -/

theorem eq_univ_of_bot_mem (hT : L.Cn.IsClosed T)
    (h : (⊥ : L.Sentence) ∈ T) : T = univ :=
  eq_univ_of_forall fun _ => hT.closure_eq ▸
    Theory.models_sentence_iff.2 fun M => absurd
      (Theory.models_sentence_iff.1 (L.Cn.le_closure T h) M)
      (by simp [Sentence.Realize])

section
variable {F : Set L.Sentence} (hF : F.Finite)

theorem Cn_image_fragment (A : Set F) :
    L.Cn (Subtype.val '' ((FinFOL.fragment F hF).C A)) =
      L.Cn (Subtype.val '' A) :=
  subset_antisymm
    (L.Cn.closure_min (image_preimage_subset _ _) (L.Cn.isClosed_closure _))
    (L.Cn.monotone (image_mono ((FinFOL.fragment F hF).C.le_closure A)))

variable (hb : (⊥ : L.Sentence) ∈ F)
include hb

theorem inconsistent_fragment_iff (A : Set F) :
    Inconsistent ((FinFOL.fragment F hF).C A) ↔
      Inconsistent (L.Cn (Subtype.val '' A)) :=
  ⟨fun h => eq_univ_of_bot_mem (L.Cn.isClosed_closure _)
    (eq_univ_iff_forall.1 h ⟨⊥, hb⟩),
    fun h => eq_univ_of_forall fun x => (h ▸ mem_univ x.1 :)⟩

theorem StdValid.validIn_fragment (h : StdValid L T) :
    ValidIn (FinFOL.fragment F hF).C (Subtype.val ⁻¹' T) := by
  refine ⟨(FinFOL.fragment F hF).C.isClosed_iff.2 (subset_antisymm
    (preimage_mono ?_) ((FinFOL.fragment F hF).C.le_closure _)),
    fun e => h.not_inconsistent (eq_univ_of_bot_mem h.isClosed ?_)⟩
  · exact L.Cn.closure_min (image_preimage_subset _ _) h.isClosed
  · exact (eq_univ_iff_forall.1 e ⟨⊥, hb⟩ :)

theorem stdValid_Cn_iff_validIn_fragment (A : Set F) :
    StdValid L (L.Cn (Subtype.val '' A)) ↔
      ValidIn (FinFOL.fragment F hF).C ((FinFOL.fragment F hF).C A) :=
  (stdValid_Cn_iff _).trans <| (not_congr
    (inconsistent_fragment_iff hF hb A).symm).trans
    (and_iff_right ((FinFOL.fragment F hF).C.isClosed_closure A)).symm

end

theorem stdValid_Cn_iff_exists_fragment {A : L.Theory} (hA : A.Finite) :
    StdValid L (L.Cn A) ↔ ∃ (F : Set L.Sentence) (hF : F.Finite)
      (T : Set F), ValidIn (FinFOL.fragment F hF).C T ∧
        A ⊆ Subtype.val '' T ∧ L.Cn (Subtype.val '' T) = L.Cn A ∧
        (⊥ : L.Sentence) ∈ F := by
  refine ⟨fun h => ?_, fun ⟨F, hF, T, hT, _, e, hb⟩ => ?_⟩
  · obtain ⟨F, hF, hb, hAF⟩ : ∃ F : L.Theory, F.Finite ∧ ⊥ ∈ F ∧ A ⊆ F :=
      ⟨_, hA.insert ⊥, mem_insert _ _, subset_insert _ _⟩
    have hs : Subtype.val '' (Subtype.val ⁻¹' A : Set F) = A :=
      (Subtype.image_preimage_coe _ A).trans (inter_eq_right.2 hAF)
    refine ⟨F, hF, (FinFOL.fragment F hF).C (Subtype.val ⁻¹' A : Set F),
      (stdValid_Cn_iff_validIn_fragment hF hb _).1 (by rw [hs]; exact h),
      hs.superset.trans (image_mono ((FinFOL.fragment F hF).C.le_closure _)),
      (Cn_image_fragment hF _).trans (by rw [hs]), hb⟩
  · rwa [← e, stdValid_Cn_iff_validIn_fragment hF hb T, hT.1.closure_eq]

theorem exists_validIn_not_stdValid : ∃ (K : FinFOL L) (T : Set K.sent),
    ValidIn K.C T ∧ {⊥} ⊆ Subtype.val '' T ∧
      L.Cn (Subtype.val '' T) = L.Cn {⊥} ∧ (⊥ : L.Sentence) ∈ K.sent ∧
      ¬ StdValid L (L.Cn {⊥}) := by
  refine ⟨FinFOL.discrete {⊥, ⊤} (toFinite _), {⟨⊥, mem_insert _ _⟩},
    ⟨(ClosureOperator.id _).isClosed_iff.2 rfl, fun e => ?_⟩, by simp,
    by simp, mem_insert _ _, fun h => h.not_inconsistent
      (eq_univ_of_bot_mem (L.Cn.isClosed_closure _) (L.Cn.le_closure _ rfl))⟩
  have := (e ▸ mem_univ _ : (⟨⊤, mem_insert_of_mem _ rfl⟩ :
    ({⊥, ⊤} : L.Theory)) ∈ ({⟨⊥, mem_insert _ _⟩} : Set _))
  cases this

end FirstOrder.Language

/-! ## Strong Kleene logic K3 on propositional syntax -/

namespace KleeneProp

inductive Form (P : Type*)
  | var : P → Form P
  | neg : Form P → Form P
  | conj : Form P → Form P → Form P
  | disj : Form P → Form P → Form P

variable {P : Type*}
open Form

def eval (v : P → Option Bool) : Form P → Bool × Bool
  | var p => (v p == some true, v p == some false)
  | neg φ => ((eval v φ).2, (eval v φ).1)
  | conj φ ψ => ((eval v φ).1 && (eval v ψ).1, (eval v φ).2 || (eval v ψ).2)
  | disj φ ψ => ((eval v φ).1 || (eval v ψ).1, (eval v φ).2 && (eval v ψ).2)

def K3 : ClosureOperator (Set (Form P)) :=
  .mk₂ (fun X => {φ | ∀ v, (∀ ψ ∈ X, (eval v ψ).1) → (eval v φ).1})
    (fun _ _ hφ _ hX => hX _ hφ)
    (fun _ _ h _ hφ v hY => hφ v fun _ hψ => h hψ v hY)

theorem K3_empty : K3 (P := P) ∅ = ∅ :=
  eq_empty_of_forall_notMem fun φ hφ => by
    have : ∀ ψ : Form P, eval (fun _ => none) ψ = (false, false) := by
      intro ψ; induction ψ <;> simp_all [eval]
    simpa [this] using hφ (fun _ => none) (by simp)

theorem validIn_K3_empty [Nonempty P] : ValidIn (K3 (P := P)) ∅ :=
  (validIn_empty_iff _).2 ⟨K3_empty, ⟨var (Classical.arbitrary P)⟩⟩

theorem var_notMem_K3 [DecidableEq P] {p q : P} (h : p ≠ q) :
    var q ∉ K3 {var p} := fun hq => by
  simpa [eval, Ne.symm h] using
    hq (fun r => if r = p then some true else none) (by simp [eval])

theorem eq_empty_of_isClosed_K3 {T : Set (Form P)} (hT : K3.IsClosed T)
    (hf : T.Finite) : T = ∅ :=
  not_nonempty_iff_eq_empty.1 fun hne =>
    K3.infinite_of_adjunctive (conj := conj) (fun φ ψ v hX => by
      simp [eval, hX φ (mem_insert _ _), hX ψ (mem_insert_of_mem _ rfl)])
    sizeOf (fun φ => by simp) hT hne hf

end KleeneProp
