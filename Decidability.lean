import Validity

open Set FirstOrder Language Nat.Partrec

/-! ## An axiomatizable but undecidable classically valid theory -/

namespace Undecidable

def Lh : FirstOrder.Language.{0, 0} :=
  ⟨fun _ => PEmpty, fun | 0 => Code | _ + 1 => PEmpty⟩

def atom (c : Code) : Lh.Sentence :=
  Relations.boundedFormula (L := Lh) (n := 0) c finZeroElim

def H : Set Code := {c | (Code.eval c 0).Dom}

def T : Lh.Theory := Lh.Cn (atom '' H)

instance : Lh.Structure Unit where
  funMap f := PEmpty.elim f
  RelMap {n} r _ := match n, r with
    | 0, c => c ∈ H
    | _ + 1, r => PEmpty.elim r

instance : Theory.Model Unit (atom '' H) :=
  ⟨by rintro _ ⟨c, hc, rfl⟩; exact hc⟩

theorem atom_mem_T (c : Code) : atom c ∈ T ↔ c ∈ H :=
  ⟨fun h => Theory.models_sentence_iff.1 h (Theory.ModelType.of _ Unit),
   fun h => Lh.Cn.le_closure _ ⟨c, h, rfl⟩⟩

theorem axiomatizable_not_decidable :
    StdValid Lh T ∧ REPred (· ∈ H) ∧ T = Lh.Cn (atom '' H) ∧
      ¬ ComputablePred fun c => atom c ∈ T :=
  ⟨(stdValid_Cn_iff _).2 fun e => Theory.models_sentence_iff.1
    ((e : T = univ) ▸ mem_univ ⊥ :) (Theory.ModelType.of _ Unit),
    ComputablePred.halting_problem_re 0, rfl, by
    simpa only [atom_mem_T, H, mem_ofPred_eq] using
      ComputablePred.halting_problem 0⟩

/-! ## Padding: a decidable set of axioms for the same theory -/

def B : Set (Code × ℕ) := {p | (Code.evaln p.2 p.1 0).isSome}

def pad (c : Code) : ℕ → Lh.Sentence
  | 0 => atom c
  | n + 1 => ((pad c n).imp ⊥).imp ⊥

private theorem pad_inj :
    ∀ {c d : Code} {n m : ℕ}, pad c n = pad d m → c = d ∧ n = m
  | _, _, 0, 0, h => by cases h; exact ⟨rfl, rfl⟩
  | _, _, n + 1, m + 1, h => by
    simp only [pad, BoundedFormula.imp.injEq, and_true] at h
    exact (pad_inj h).imp_right (congrArg _)
  | _, _, 0, _ + 1, h | _, _, _ + 1, 0, h => by cases h

private theorem realize_pad {M : Type*} [Lh.Structure M] (c : Code) (n : ℕ) :
    (pad c n).Realize M ↔ (atom c).Realize M := by
  induction n with
  | zero => rfl
  | succ n ih => rw [← ih]; simp [pad, Sentence.Realize, Formula.Realize]

private theorem mem_H_iff (c : Code) : c ∈ H ↔ ∃ n, (c, n) ∈ B := by
  simp only [H, B, mem_ofPred_eq, Part.dom_iff_mem, Code.evaln_complete,
    Option.isSome_iff_exists]
  exact ⟨fun ⟨x, n, h⟩ => ⟨n, x, h⟩, fun ⟨n, x, h⟩ => ⟨x, n, h⟩⟩

theorem decidably_axiomatized :
    ComputablePred (· ∈ B) ∧
      Function.Injective (fun p : Code × ℕ => pad p.1 p.2) ∧
      T = Lh.Cn ((fun p : Code × ℕ => pad p.1 p.2) '' B) := by
  refine ⟨show ComputablePred fun p : Code × ℕ => _ = true from
    Computable.computablePred <| by
      simpa [B] using (Primrec.option_isSome.comp <| Code.primrec_evaln.comp
        ((Primrec.snd.pair Primrec.fst).pair (Primrec.const 0))).to_comp,
    fun _ _ h => Prod.ext (pad_inj h).1 (pad_inj h).2,
    le_antisymm (Lh.Cn.le_closure_iff.1 ?_) (Lh.Cn.le_closure_iff.1 ?_)⟩ <;>
    rintro _ ⟨p, hp, rfl⟩
  · obtain ⟨n, hn⟩ := (mem_H_iff p).1 hp
    exact Theory.models_sentence_iff.2 fun M => (realize_pad p n).1 <|
      Theory.realize_sentence_of_mem (L := Lh)
        ((fun q : Code × ℕ => pad q.1 q.2) '' B) ⟨(p, n), hn, rfl⟩
  · exact Theory.models_sentence_iff.2 fun M => (realize_pad _ _).2 <|
      Theory.realize_sentence_of_mem (L := Lh) (atom '' H) (φ := atom p.1)
        ⟨p.1, (mem_H_iff _).2 ⟨p.2, hp⟩, rfl⟩

end Undecidable

namespace FirstOrder.Language
variable {L : FirstOrder.Language.{u, v}} {T : L.Theory}

/-! ## Computable axiomatizations -/

theorem StdValid.exists_computable_axioms [Primcodable L.Sentence]
    (h : StdValid L T) (hc : ComputablePred (· ∈ T)) :
    ∃ A : L.Theory, ComputablePred (· ∈ A) ∧ L.Cn A = T :=
  ⟨T, hc, h.isClosed.closure_eq⟩

theorem FinAx.exists_computable_axioms [Primcodable L.Sentence]
    (h : L.Cn.FinAx T) :
    ∃ A : L.Theory, A.Finite ∧ ComputablePred (· ∈ A) ∧ L.Cn A = T :=
  let ⟨A, hA, e⟩ := h
  ⟨A, hA, hA.primrecPred.computablePred, e⟩

/-! ## Finite logics have finitely many theories, each a Finset -/

namespace FinFOL

theorem finite_theories (K : FinFOL L) :
    {T : Set K.sent | K.C.IsClosed T}.Finite :=
  have := K.finite.to_subtype
  toFinite _

theorem exists_finset_validIn (U : L.Theory) (hU : U.Finite) :
    ∃ (K : FinFOL L) (T : Set K.sent) (s : Finset K.sent),
      ValidIn K.C T ∧ Subtype.val '' T = U ∧ K.C.FinAx T ∧ ↑s = T :=
  let ⟨K, T, hc, hi, e⟩ := exists_theory U hU
  have := K.finite.to_subtype
  ⟨K, T, (toFinite T).toFinset, ⟨hc, hi⟩, e,
    K.C.finAx_of_finite hc (toFinite T), Finite.coe_toFinset _⟩

end FinFOL

end FirstOrder.Language
