import Validity

open Set

/-! ## Star-free closure: finite unions, letter maps, rectangles -/

namespace Language
variable {α β : Type*} {K : Language α}

theorem IsStarFree.biUnion {ι : Type*} {A : Set ι} (hA : A.Finite)
    {K : ι → Language α} (h : ∀ i ∈ A, (K i).IsStarFree) :
    IsStarFree {w | ∃ i ∈ A, w ∈ K i} := by
  induction A, hA using Set.Finite.induction_on with
  | empty => exact IsStarFree.zero.of_iff fun w =>
    iff_of_false (fun ⟨_, h, _⟩ => h) id
  | @insert i A _ _ ih => exact ((h i (mem_insert i A)).add (ih fun j hj =>
      h j (mem_insert_of_mem i hj))).of_iff fun w => by simp; rfl

theorem IsStarFree.preimage [Finite β] (g : β → α) (h : K.IsStarFree) :
    IsStarFree {w : List β | w.map g ∈ K} := by
  induction h with
  | zero => exact .zero
  | one => exact IsStarFree.one.of_iff fun _ => List.map_eq_nil_iff
  | char a => exact .of_finite ((finite_range fun b : β => [b]).subset
      fun w h => (List.map_eq_singleton_iff.1 h).imp fun _ h => h.1.symm)
  | add _ _ hK hN => exact hK.add hN
  | compl _ hK => exact hK.compl
  | mul _ _ hK hN =>
    refine (hK.mul hN).of_iff fun w => ⟨fun ⟨x, hx, y, hy, e⟩ => ?_, ?_⟩
    · obtain ⟨x, y, rfl, rfl, rfl⟩ := List.map_eq_append_iff.1 e.symm
      exact ⟨x, hx, y, hy, rfl⟩
    · rintro ⟨x, hx, y, hy, rfl⟩
      exact ⟨_, hx, _, hy, (List.map_append ..).symm⟩

theorem IsStarFree.rect (hK : K.IsStarFree) (c : α) :
    ∃ S : Set (Language α × Language α), S.Finite ∧
      (∀ p ∈ S, p.1.IsStarFree ∧ p.2.IsStarFree) ∧
      ∀ x y, x ++ c :: y ∈ K ↔ ∃ p ∈ S, x ∈ p.1 ∧ y ∈ p.2 := by
  induction hK with
  | zero => exact ⟨∅, finite_empty, by simp, by simp [notMem_zero]⟩
  | one => exact ⟨∅, finite_empty, by simp, by simp [mem_one]⟩
  | char a =>
    refine ⟨{p | p = (1, 1) ∧ a = c}, (finite_singleton _).subset
      fun p h => h.1, fun p h => h.1 ▸ ⟨.one, .one⟩, fun x y => ?_⟩
    show x ++ c :: y = [a] ↔ _
    cases x <;> simp [mem_one, eq_comm]
  | add _ _ ih ih' =>
    obtain ⟨⟨S, hS, hS', e⟩, T, hT, hT', e'⟩ := And.intro ih ih'
    exact ⟨S ∪ T, hS.union hT, fun p h => h.elim (hS' p) (hT' p),
      fun x y => by simp [mem_add, e, e', or_and_right, exists_or]⟩
  | @mul K N hK hN ih ih' =>
    obtain ⟨⟨S, hS, hS', e⟩, T, hT, hT', e'⟩ := And.intro ih ih'
    refine ⟨(fun p => (p.1, p.2 * N)) '' S ∪ (fun p => (K * p.1, p.2)) '' T,
      (hS.image _).union (hT.image _), ?_, fun x y => ⟨?_, ?_⟩⟩
    · rintro _ (⟨p, hp, rfl⟩ | ⟨p, hp, rfl⟩)
      exacts [⟨(hS' p hp).1, (hS' p hp).2.mul hN⟩,
        ⟨hK.mul (hT' p hp).1, (hT' p hp).2⟩]
    · rintro ⟨u, hu, v, hv, h⟩
      rcases List.append_eq_append_iff.1 h with
        ⟨a, rfl, rfl⟩ | ⟨_ | ⟨d, z⟩, rfl, h'⟩
      · obtain ⟨p, hp, hx, hy⟩ := (e' _ _).1 hv
        exact ⟨_, .inr ⟨p, hp, rfl⟩, ⟨u, hu, a, hx, rfl⟩, hy⟩
      · obtain ⟨p, hp, hx, hy⟩ := (e' [] y).1 (h' ▸ hv)
        exact ⟨_, .inr ⟨p, hp, rfl⟩, ⟨x, by simpa using hu, [], hx, by simp⟩,
          hy⟩
      · obtain ⟨rfl, rfl⟩ := List.cons_eq_cons.1 h'
        obtain ⟨p, hp, hx, hy⟩ := (e _ _).1 hu
        exact ⟨_, .inl ⟨p, hp, rfl⟩, hx, z, hy, v, hv, rfl⟩
    · rintro ⟨_, ⟨p, hp, rfl⟩ | ⟨p, hp, rfl⟩, hx, hy⟩
      · obtain ⟨z, hz, w, hw, rfl⟩ := hy
        exact ⟨_, (e _ _).2 ⟨p, hp, hx, hz⟩, w, hw, by simp⟩
      · obtain ⟨z, hz, w, hw, rfl⟩ := hx
        exact ⟨z, hz, _, (e' _ _).2 ⟨p, hp, hw, hy⟩, by simp⟩
  | compl _ ih =>
    obtain ⟨S, hS, hS', e⟩ := ih
    refine ⟨(fun T => ({x | ∃ p ∈ T, x ∈ p.1}ᶜ,
      {y | ∃ p ∈ S \ T, y ∈ p.2}ᶜ)) '' S.powerset, hS.powerset.image _,
      ?_, fun x y => (not_congr (e x y)).trans ⟨fun h => ?_, ?_⟩⟩
    · rintro _ ⟨T, hT, rfl⟩
      exact ⟨(biUnion (hS.subset hT) fun p hp => (hS' p (hT hp)).1).compl,
        (biUnion hS.sdiff fun p hp => (hS' p hp.1).2).compl⟩
    · exact ⟨_, ⟨{p ∈ S | x ∉ p.1}, fun p hp => hp.1, rfl⟩,
        fun ⟨p, hp, hx⟩ => hp.2 hx, fun ⟨p, hp, hy⟩ =>
          h ⟨p, hp.1, not_not.1 fun hx => hp.2 ⟨hp.1, hx⟩, hy⟩⟩
    · rintro ⟨_, ⟨T, hT, rfl⟩, hx, hy⟩ ⟨p, hp, hpx, hpy⟩
      by_cases hpT : p ∈ T
      exacts [hx ⟨p, hpT, hpx⟩, hy ⟨p, ⟨hp, hpT⟩, hpy⟩]

end Language
open Language (IsStarFree notMem_zero)

namespace FirstOrder.Language
variable {α β : Type} {n : ℕ}

/-! ## Star-free languages are FO[<]-definable -/

private def wordLt (a b : β) : (wordSig α).Formula β :=
  Relations.formula₂ (L := wordSig α) .lt (.var a) (.var b)

private def wordLetter (c : α) (a : β) : (wordSig α).Formula β :=
  Relations.formula₁ (L := wordSig α) (.letter c) (.var a)

private theorem realize_wordLt (w : List α) (a b : β) (v : β → Fin w.length) :
    @Formula.Realize _ _ (wordStr w) _ (wordLt a b) v ↔ v a < v b := Iff.rfl

private theorem realize_wordLetter (w : List α) (c : α) (a : β) (v) :
    @Formula.Realize _ _ (wordStr w) _ (wordLetter c a) v ↔
      w.get (v a) = c := Iff.rfl

private theorem exists_wordConst (p : Prop) :
    ∃ c : (wordSig α).Formula β,
      ∀ w v, @Formula.Realize _ _ (wordStr w) _ c v ↔ p :=
  (em p).elim (fun h => ⟨⊤, fun _ _ => iff_of_true id h⟩)
    fun h => ⟨⊥, fun _ _ => iff_of_false id h⟩

private theorem factor_mem_mul {K N : _root_.Language α} {w : List α} {x y : ℕ}
    (hxy : x ≤ y) (hy : y < w.length) :
    (w.drop x).take (y + 1 - x) ∈ K * N ↔
      ([] ∈ K ∧ (w.drop x).take (y + 1 - x) ∈ N) ∨
      ([] ∈ N ∧ (w.drop x).take (y + 1 - x) ∈ K) ∨
      ∃ z, x ≤ z ∧ z < y ∧ (w.drop x).take (z + 1 - x) ∈ K ∧
        (w.drop (z + 1)).take (y + 1 - (z + 1)) ∈ N := by
  simp only [_root_.Language.mem_mul]
  constructor
  · rintro ⟨u, hu, v, hv, e⟩
    rcases eq_or_ne u [] with rfl | hu0
    · exact .inl ⟨hu, e ▸ hv⟩
    rcases eq_or_ne v [] with rfl | hv0
    · exact .inr (.inl ⟨hv, by simpa [← e] using hu⟩)
    have hl := congrArg List.length e
    have e1 := congrArg (List.take u.length) e
    have e2 := congrArg (List.drop u.length) e
    simp [List.take_take, List.drop_take] at hl e1 e2
    have := List.length_pos_of_ne_nil hu0
    have := List.length_pos_of_ne_nil hv0
    refine .inr (.inr ⟨x + u.length - 1, by omega, by omega, ?_, ?_⟩)
    · rw [show x + u.length - 1 + 1 - x = u.length by omega]
      rwa [e1, min_eq_left (by omega)] at hu
    · rw [show x + u.length - 1 + 1 = x + u.length by omega]
      rwa [e2, show y + 1 - x - u.length = y + 1 - (x + u.length) by omega]
        at hv
  · rintro (⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨z, h1, h2, h3, h4⟩)
    · exact ⟨[], h1, _, h2, rfl⟩
    · exact ⟨_, h2, [], h1, List.append_nil _⟩
    · refine ⟨_, h3, _, h4, ?_⟩
      rw [show y + 1 - x = z + 1 - x + (y + 1 - (z + 1)) by omega,
        List.take_add, List.drop_drop, show x + (z + 1 - x) = z + 1 by omega]

private theorem exists_factor_formula {K : _root_.Language α}
    (h : K.IsStarFree) :
    ∃ φ : (wordSig α).Formula (Fin 2), ∀ (w : List α) v, v 0 ≤ v 1 →
      (@Formula.Realize _ _ (wordStr w) _ φ v ↔
        (w.drop (v 0)).take (v 1 + 1 - v 0) ∈ K) := by
  induction h with
  | zero => exact ⟨⊥, fun _ _ _ => iff_of_false id (notMem_zero _)⟩
  | one => exact ⟨⊥, fun _ _ h => iff_of_false id fun e => by
    simp [_root_.Language.mem_one] at e; omega⟩
  | char a =>
    refine ⟨wordLetter a 0 ⊓ (wordLt 0 1).not, fun w v h => ?_⟩
    let _ := wordStr w
    simp only [Formula.realize_inf, Formula.realize_not, realize_wordLt,
      realize_wordLetter]
    show _ ↔ _ = [a]
    rcases h.lt_or_eq with h | e
    · refine iff_of_false (fun h' => h'.2 h) fun e => ?_
      have := congrArg List.length e
      simp at this
      omega
    · simp [← e, List.drop_eq_getElem_cons (v 0).2, -List.getElem_cons_drop]
  | add _ _ hK hN =>
    obtain ⟨⟨φ, hφ⟩, ψ, hψ⟩ := And.intro hK hN
    exact ⟨φ ⊔ ψ, fun w v h => letI := wordStr w
      Formula.realize_sup.trans (or_congr (hφ w v h) (hψ w v h))⟩
  | compl _ hK =>
    obtain ⟨φ, hφ⟩ := hK
    exact ⟨φ.not, fun w v h => letI := wordStr w
      Formula.realize_not.trans (not_congr (hφ w v h))⟩
  | @mul K N _ _ hK hN =>
    obtain ⟨⟨φ, hφ⟩, ψ, hψ⟩ := And.intro hK hN
    obtain ⟨cK, hcK⟩ := exists_wordConst (α := α) (β := Fin 2) ([] ∈ K)
    obtain ⟨cN, hcN⟩ := exists_wordConst (α := α) (β := Fin 2) ([] ∈ N)
    refine ⟨cK ⊓ ψ ⊔ (cN ⊓ φ ⊔ Formula.iExs (Fin 2)
      ((wordLt (.inr 0) (.inl 0)).not ⊓ wordLt (.inr 0) (.inr 1) ⊓
        (wordLt (.inl 1) (.inr 1)).not ⊓ Formula.iAlls Unit
          (wordLt (.inl (.inr 0)) (.inr ()) ⊓
            wordLt (.inr ()) (.inl (.inr 1))).not ⊓
        φ.relabel ![.inl 0, .inr 0] ⊓ ψ.relabel ![.inr 1, .inl 1])),
      fun w v h => ?_⟩
    let _ := wordStr w
    rw [factor_mem_mul h (v 1).2]
    simp only [Formula.realize_sup, Formula.realize_inf, Formula.realize_not,
      Formula.realize_iExs, Formula.realize_iAlls, Formula.realize_relabel,
      hcK, hcN, hφ w v h, hψ w v h, realize_wordLt, Sum.elim_inl,
      Sum.elim_inr]
    refine or_congr_right (or_congr_right ⟨?_, ?_⟩)
    · rintro ⟨i, ⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩
      have e : (i 1 : ℕ) = i 0 + 1 := by
        by_contra hne
        exact h4 (fun _ => ⟨i 0 + 1, by omega⟩)
          ⟨Fin.lt_def.2 (by simp), Fin.lt_def.2 (by simp; omega)⟩
      exact ⟨i 0, by omega, by omega, (hφ w _ (le_of_not_gt h1)).1 h5,
        e ▸ (hψ w _ (le_of_not_gt h3)).1 h6⟩
    · rintro ⟨z, h1, h2, h3, h4⟩
      refine ⟨![⟨z, by omega⟩, ⟨z + 1, by omega⟩],
        ⟨⟨⟨⟨?_, ?_⟩, ?_⟩, ?_⟩, (hφ w _ ?_).2 h3⟩, (hψ w _ ?_).2 h4⟩
      all_goals simp [Fin.lt_def, Fin.le_def]
      all_goals omega

theorem fODefinable_of_isStarFree {L : _root_.Language α}
    (h : L.IsStarFree) : FODefinable L := by
  obtain ⟨φ, hφ⟩ := exists_factor_formula h
  obtain ⟨c, hc⟩ := exists_wordConst (α := α) (β := Empty) ([] ∈ L)
  refine ⟨{c ⊓ (⊥ : (wordSig α).BoundedFormula Empty 1).all ⊔
    Formula.iExs (Fin 2) (Formula.iAlls Unit
      ((wordLt (.inr ()) (.inl (.inr 0))).not ⊓
        (wordLt (.inl (.inr 1)) (.inr ())).not) ⊓ φ.relabel Sum.inr)},
    finite_singleton _, _root_.Language.ext fun w => forall_eq.trans ?_⟩
  let _ := wordStr w
  change Formula.Realize _ default ↔ _
  simp only [Formula.realize_sup, Formula.realize_inf, hc,
    Formula.realize_iExs, Formula.realize_iAlls, Formula.realize_not,
    realize_wordLt, Formula.realize_relabel, Sum.elim_inl, Sum.elim_inr,
    Sum.elim_comp_inr]
  simp only [Formula.Realize, BoundedFormula.realize_all,
    BoundedFormula.realize_bot]
  rcases Nat.eq_zero_or_pos w.length with h0 | hp
  · have e := List.length_eq_zero_iff.1 h0
    refine ⟨?_, fun hw => .inl ⟨e ▸ hw, fun a => (h0 ▸ a).elim0⟩⟩
    rintro (⟨h1, -⟩ | ⟨i, -⟩)
    exacts [e ▸ h1, absurd (i 0).2 (by omega)]
  refine ⟨?_, fun hw => .inr ⟨![⟨0, hp⟩, ⟨w.length - 1, by omega⟩],
    fun t => ?_, (hφ w _ ?_).2 ?_⟩⟩
  · rintro (⟨-, h⟩ | ⟨i, h1, h2⟩)
    · exact (h ⟨0, hp⟩).elim
    have a0 := (h1 fun _ => ⟨0, hp⟩).1
    have a1 := (h1 fun _ => ⟨w.length - 1, by omega⟩).2
    have := (i 1).2
    simp only [Fin.lt_def] at a0 a1
    simpa [show (i 0 : ℕ) = 0 by omega,
      show (i 1 : ℕ) = w.length - 1 by omega, Nat.sub_add_cancel hp]
      using (hφ w i (Fin.le_def.2 (by omega))).1 h2
  · have := (t ()).2
    simp [Fin.lt_def]
    omega
  · simp [Fin.le_def]
  · simpa [Nat.sub_add_cancel hp] using hw

/-! ## FO[<]-definable languages are star-free -/

private abbrev Marked (α : Type) (n : ℕ) : Type := α × (Fin n → Bool)

private def markWord (u : List α) (v : Fin n → Fin u.length) :
    List (Marked α n) :=
  List.ofFn fun k => (u.get k, fun i => decide (v i = k))

private def markBit (t : Bool) (b : Marked α n) : Marked α (n + 1) :=
  (b.1, Fin.snoc b.2 t)

private theorem markWord_snoc {u : List α} {v : Fin n → Fin u.length} {x y b}
    (k : Fin u.length) (h : markWord u v = x ++ b :: y)
    (hk : x.length = (k : ℕ)) : markWord u (Fin.snoc v k) =
      x.map (markBit false) ++ markBit true b :: y.map (markBit false) := by
  have hl := congrArg List.length h
  simp [markWord] at hl
  refine List.ext_getElem (by simp [markWord]; omega) fun p h1 h2 => ?_
  have e := List.getElem_of_eq h (i := p) (by simpa [markWord] using h1)
  simp only [markWord, List.getElem_ofFn, List.getElem_append,
    List.getElem_cons, List.getElem_map, List.length_map] at e ⊢
  split_ifs at e ⊢ <;> rw [← e] <;>
    refine Prod.ext rfl (funext fun i => ?_) <;>
    cases i using Fin.lastCases <;> simp [markBit, Fin.ext_iff] <;> omega

private theorem markWord_mem_mul {u : List α} {v : Fin n → Fin u.length}
    (i j : Fin n) : (∃ x, (∃ b ∈ x, b.2 i) ∧ ∃ y, (∃ b ∈ y, b.2 j) ∧
      x ++ y = markWord u v) ↔ v i < v j := by
  constructor
  · rintro ⟨x, ⟨b, hb, hbi⟩, y, ⟨c, hc, hcj⟩, h⟩
    obtain ⟨p, hp, rfl⟩ := List.mem_iff_getElem.1 hb
    obtain ⟨q, hq, rfl⟩ := List.mem_iff_getElem.1 hc
    have e1 := List.getElem_of_eq h (i := p) (by simp; omega)
    have e2 := List.getElem_of_eq h (i := x.length + q) (by simp; omega)
    simp [markWord, hp] at e1 e2
    rw [e1] at hbi
    rw [e2] at hcj
    simp [Fin.ext_iff] at hbi hcj
    rw [Fin.lt_def]
    omega
  · intro hlt
    rw [Fin.lt_def] at hlt
    have h1 : (v i : ℕ) < ((markWord u v).take (v j)).length := by
      simp [markWord]; omega
    have h2 : 0 < ((markWord u v).drop (v j)).length := by simp [markWord]
    exact ⟨_, ⟨_, List.getElem_mem h1, by simp [markWord]⟩, _,
      ⟨_, List.getElem_mem h2, by simp [markWord]⟩, List.take_append_drop ..⟩

private theorem exists_markWord_snoc [Finite α]
    {K' : _root_.Language (Marked α (n + 1))} (h : K'.IsStarFree) :
    ∃ K : _root_.Language (Marked α n), K.IsStarFree ∧
      ∀ u (v : Fin n → Fin u.length),
        markWord u v ∈ K ↔ ∃ k, markWord u (Fin.snoc v k) ∈ K' := by
  choose S hS hS' e using h.rect
  refine ⟨_, IsStarFree.biUnion (toFinite univ) fun b _ =>
    .biUnion (hS (markBit true b)) fun p hp =>
      (((hS' _ p hp).1.preimage (markBit false)).mul (.char b)).mul
        ((hS' _ p hp).2.preimage (markBit false)), fun u v => ⟨?_, ?_⟩⟩
  · rintro ⟨b, -, p, hp, _, ⟨x, hx, _, rfl, rfl⟩, y, hy, h⟩
    have hl := congrArg List.length h
    simp [markWord] at hl
    refine ⟨⟨x.length, by omega⟩, ?_⟩
    rw [markWord_snoc _ (by simpa using h.symm) rfl]
    exact (e _ _ _).2 ⟨p, hp, hx, hy⟩
  · rintro ⟨k, hk⟩
    have h := (List.take_append_drop k (markWord u v)).symm
    rw [List.drop_eq_getElem_cons (by simp [markWord])] at h
    rw [markWord_snoc k h (by simp [markWord])] at hk
    obtain ⟨p, hp, hx, hy⟩ := (e _ _ _).1 hk
    exact ⟨_, trivial, p, hp, _, ⟨_, hx, _, rfl, rfl⟩, _, hy, by simp⟩

private theorem exists_eq_var (t : (wordSig α).Term (Empty ⊕ Fin n)) :
    ∃ i, t = Term.var (Sum.inr i) := by
  rcases t with (e | i) | ⟨f, _⟩
  exacts [e.elim, ⟨i, rfl⟩, f.elim]

private theorem exists_markWord_realize [Finite α] :
    ∀ {n} (φ : (wordSig α).BoundedFormula Empty n),
      ∃ K : _root_.Language (Marked α n), K.IsStarFree ∧
        ∀ u (v : Fin n → Fin u.length), markWord u v ∈ K ↔
          @BoundedFormula.Realize _ _ (wordStr u) _ _ φ default v
  | _, .falsum => ⟨0, .zero, fun _ _ => iff_of_false (notMem_zero _) id⟩
  | _, .equal t₁ t₂ => by
    obtain ⟨i, rfl⟩ := exists_eq_var t₁
    obtain ⟨j, rfl⟩ := exists_eq_var t₂
    refine ⟨_, IsStarFree.of_content fun X => ∃ b ∈ X, b.2 i ∧ b.2 j,
      fun u v => ?_⟩
    change (∃ b ∈ markWord u v, _) ↔ _
    simp [markWord, BoundedFormula.Realize]
    exact eq_comm
  | _, .rel R ts => by
    cases R with
    | letter a =>
      obtain ⟨i, hi⟩ := exists_eq_var (ts 0)
      refine ⟨_, IsStarFree.of_content fun X => ∃ b ∈ X, b.1 = a ∧ b.2 i,
        fun u v => ?_⟩
      let _ := wordStr u
      change (∃ b ∈ markWord u v, _) ↔
        u.get ((ts 0).realize (Sum.elim default v)) = a
      simp [markWord, hi]
    | lt =>
      obtain ⟨i, hi⟩ := exists_eq_var (ts 0)
      obtain ⟨j, hj⟩ := exists_eq_var (ts 1)
      refine ⟨_, (IsStarFree.of_content fun X => ∃ b ∈ X, b.2 i).mul
        (IsStarFree.of_content fun X => ∃ b ∈ X, b.2 j),
        fun u v => ?_⟩
      refine (markWord_mem_mul i j).trans ?_
      let _ := wordStr u
      change _ ↔ (ts 0).realize (Sum.elim default v) <
        (ts 1).realize (Sum.elim default v)
      rw [hi, hj]
      rfl
  | _, .imp φ ψ => by
    obtain ⟨K, hK, e⟩ := exists_markWord_realize φ
    obtain ⟨N, hN, e'⟩ := exists_markWord_realize ψ
    exact ⟨Kᶜ + N, hK.compl.add hN, fun u v => (or_congr (not_congr (e u v))
      (e' u v)).trans imp_iff_not_or.symm⟩
  | _, .all φ => by
    obtain ⟨K', hK', e⟩ := exists_markWord_realize φ
    obtain ⟨K, hK, e'⟩ := exists_markWord_snoc hK'.compl
    exact ⟨Kᶜ, hK.compl, fun u v => (not_congr (e' u v)).trans
      (not_exists_not.trans (forall_congr' fun k => e u _))⟩

theorem isStarFree_of_fODefinable [Finite α] {L : _root_.Language α}
    (h : FODefinable L) : L.IsStarFree := by
  obtain ⟨T, hT, rfl⟩ := h
  obtain ⟨φ, e⟩ := exists_wordModels_eq hT
  obtain ⟨K, hK, hφ⟩ := exists_markWord_realize φ
  rw [← e]
  refine (hK.preimage fun a => (a, finZeroElim)).of_iff fun u => ?_
  have : u.map (fun a => (a, finZeroElim)) = markWord u default :=
    List.ext_getElem (by simp [markWord]) fun p _ _ => by
      simp [markWord]
      exact funext fun i => i.elim0
  exact (hφ u default).symm.trans (this ▸ Iff.rfl)

theorem starFreeCorrespondence (α : Type) [Finite α] :
    StarFreeCorrespondence α :=
  fun _ => ⟨fODefinable_of_isStarFree, isStarFree_of_fODefinable⟩

/-! ## Word models of theories -/

theorem wordModelsOf_Cn (X : (wordSig α).Theory) :
    wordModelsOf ((wordSig α).Cn X) = wordModelsOf X \ {[]} := by
  ext w
  refine ⟨fun h => ⟨fun φ hφ => h φ ((wordSig α).Cn.le_closure X hφ),
    fun e => ?_⟩, fun ⟨hw, hne⟩ φ hφ => ?_⟩
  · subst e
    exact h (∀' (⊥ : (wordSig α).BoundedFormula Empty 1)).not
      ((wordSig α).Cn.monotone (empty_subset X) (Theory.models_sentence_iff.2
        fun M h => M.nonempty'.elim h)) Fin.elim0
  · let _ := wordStr w
    have : X.Model (Fin w.length) := ⟨fun ψ hψ => hw ψ hψ⟩
    have : Nonempty (Fin w.length) := ⟨⟨0, List.length_pos_iff.2 hne⟩⟩
    exact Theory.models_sentence_iff.1 hφ (Theory.ModelType.of X _)

theorem nil_notMem_wordModelsOf {T : (wordSig α).Theory}
    (hT : (wordSig α).Cn.IsClosed T) : [] ∉ wordModelsOf T := fun h => by
  rw [← hT.closure_eq, wordModelsOf_Cn] at h
  exact h.2 rfl

theorem not_exists_stdValid_of_nil {K : _root_.Language α} (h : [] ∈ K) :
    ¬ ∃ T, StdValid (wordSig α) T ∧ wordModelsOf T = K :=
  fun ⟨_, hT, e⟩ => nil_notMem_wordModelsOf hT.isClosed (e ▸ h)

theorem exists_isClosed_wordModelsOf_iff (K : _root_.Language α) :
    (∃ T, (wordSig α).Cn.IsClosed T ∧ wordModelsOf T = K) ↔ [] ∉ K := by
  refine ⟨fun ⟨_, hT, e⟩ => e ▸ nil_notMem_wordModelsOf hT, fun h =>
    ⟨_, (wordSig α).Cn.isClosed_closure {φ | K ≤ wordModels φ}, ?_⟩⟩
  have e : wordModelsOf {φ | K ≤ wordModels φ} = K := by
    refine le_antisymm (fun w hw => by_contra fun hK => ?_)
      fun w hw φ hφ => hφ hw
    obtain ⟨X, hX, e⟩ := fODefinable_of_isStarFree
      (Language.IsStarFree.of_finite (finite_singleton w)).compl
    obtain ⟨φ, hφ⟩ := exists_wordModels_eq hX
    rw [e] at hφ
    exact (hφ ▸ hw φ (hφ ▸ fun u hu e' => hK (e' ▸ hu) : K ≤ wordModels φ)
      : w ∈ ({w}ᶜ : Set (List α))) rfl
  rw [wordModelsOf_Cn, e]
  exact sdiff_singleton_eq_self h

/-! ## Finitely axiomatizable theories over words -/

theorem isStarFree_wordModelsOf [Finite α] {T : (wordSig α).Theory}
    (hT : (wordSig α).Cn.FinAx T) : (wordModelsOf T).IsStarFree := by
  obtain ⟨X, hX, rfl⟩ := hT
  rw [wordModelsOf_Cn]
  exact ((isStarFree_of_fODefinable ⟨X, hX, rfl⟩).inf
    IsStarFree.one.compl).of_iff fun w => Iff.rfl

theorem finite_leftQuotient_wordModelsOf [Finite α]
    {T : (wordSig α).Theory} (hT : (wordSig α).Cn.FinAx T) :
    (range (wordModelsOf T).leftQuotient).Finite :=
  (isStarFree_wordModelsOf hT).isRegular.finite_range_leftQuotient

theorem exists_finAx_stdValid_iff [Finite α] (K : _root_.Language α) :
    (∃ T : (wordSig α).Theory, StdValid (wordSig α) T ∧
      (wordSig α).Cn.FinAx T ∧ wordModelsOf T = K) ↔
        K.IsStarFree ∧ [] ∉ K := by
  refine ⟨fun ⟨T, hT, hF, hK⟩ => hK ▸ ⟨isStarFree_wordModelsOf hF,
    nil_notMem_wordModelsOf hT.isClosed⟩, fun ⟨h, hn⟩ => ?_⟩
  obtain ⟨X, hX, e⟩ := fODefinable_of_isStarFree h
  obtain ⟨χ, hχ⟩ := exists_wordModels_eq hX
  let φ : (wordSig α).Sentence :=
    χ ⊔ (Relations.boundedFormula₂ (L := wordSig α) .lt (&0) (&0)).ex
  let _ : (wordSig α).Structure Unit := ⟨Empty.elim, fun _ _ => True⟩
  have : Theory.Model Unit ({φ} : (wordSig α).Theory) := ⟨fun _ h => h ▸
    (Sentence.realize_sup _).2 (.inr (BoundedFormula.realize_ex.2 ⟨(), ⟨⟩⟩))⟩
  refine ⟨_, (stdValid_Cn_iff _).2 fun e' =>
    Theory.models_sentence_iff.1 (e' ▸ mem_univ ⊥ : ⊥ ∈ (wordSig α).Cn {φ})
      (Theory.ModelType.of _ Unit), ⟨_, finite_singleton φ, rfl⟩, ?_⟩
  rw [wordModelsOf_Cn, ← sdiff_singleton_eq_self hn, ← e, ← hχ]
  refine congrArg (· \ _) (Set.ext fun w => forall_eq.trans ?_)
  let _ := wordStr w
  refine (Sentence.realize_sup _).trans (or_iff_left fun h => ?_)
  obtain ⟨x, h⟩ := BoundedFormula.realize_ex.1 h
  exact lt_irrefl x h

end FirstOrder.Language
