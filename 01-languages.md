# Languages

> Metalanguage remark. Each `theorem t : A := p` below is a theorem of
> Lean 4.37.0-rc2 (logic and language) in the theory of Mathlib at
> commit `d13cbaa0e93b` with the imports below; its proof is the term `p`.
> Imported: `Language α`, the sets of words over `α`;
> `RegularExpression`; `Language.IsRegular`, acceptance by an automaton
> with finitely many states; `ComputablePred`, decidability by a
> computable function.

## Finite languages and star-less expressions

```lean
import Mathlib.Computability.MyhillNerode
import Mathlib.Computability.RegularExpressions
import Mathlib.Computability.Halting
import Mathlib.Basic.Finite.Prod
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Data.Set.Finite.Powerset

open Set

namespace RegularExpression
variable {α : Type*}

/-- `star` does not occur in the expression. -/
def NoStar : RegularExpression α → Prop
  | plus P Q => P.NoStar ∧ Q.NoStar
  | comp P Q => P.NoStar ∧ Q.NoStar
  | star _ => False
  | _ => True

/-- The expression that matches exactly the word `w`. -/
def word : List α → RegularExpression α
  | [] => epsilon
  | a :: w => comp (char a) (word w)

theorem word_spec (w : List α) :
    (word w).NoStar ∧ (word w).matches' = ({w} : Set (List α)) := by
  induction w with
  | nil => exact ⟨trivial, rfl⟩
  | cons a w ih =>
    refine ⟨⟨trivial, ih.1⟩, ?_⟩
    simp only [word, matches', ih.2]
    exact image2_singleton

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
    | epsilon => exact finite_singleton _
    | char a => exact finite_singleton _
    | plus P Q hP hQ => exact (hP hr.1).union (hQ hr.2)
    | comp P Q hP hQ => exact (hP hr.1).image2 _ (hQ hr.2)
    | star P _ => exact hr.elim
```

## Star-free languages are regular

```lean
/-- Generated from the empty language, the empty word and the letters
by union, concatenation and complement. -/
inductive IsStarFree : Language α → Prop
  | zero : IsStarFree 0
  | one : IsStarFree 1
  | char (a : α) : IsStarFree {[a]}
  | add {K N : Language α} :
      IsStarFree K → IsStarFree N → IsStarFree (K + N)
  | mul {K N : Language α} :
      IsStarFree K → IsStarFree N → IsStarFree (K * N)
  | compl {K : Language α} : IsStarFree K → IsStarFree Kᶜ

theorem IsStarFree.of_iff (h : L.IsStarFree)
    (e : ∀ w, w ∈ M ↔ w ∈ L) : M.IsStarFree := by
  rwa [Language.ext e]

theorem IsStarFree.of_noStar (r : RegularExpression α) (hr : r.NoStar) :
    IsStarFree r.matches' := by
  induction r with
  | zero => exact .zero
  | epsilon => exact .one
  | char a => exact .char a
  | plus P Q hP hQ => exact .add (hP hr.1) (hQ hr.2)
  | comp P Q hP hQ => exact .mul (hP hr.1) (hQ hr.2)
  | star P _ => exact hr.elim

/-- Every finite language is star-free. -/
theorem IsStarFree.of_finite (h : Set.Finite L) : L.IsStarFree := by
  obtain ⟨r, hr, rfl⟩ := finite_iff_noStar.1 h
  exact .of_noStar r hr

theorem IsRegular.of_finite (h : Set.Finite L) : L.IsRegular := by
  rw [isRegular_iff_finite_range_leftQuotient]
  have hS : {v | ∃ u ∈ L, v <:+ u}.Finite := by
    refine (h.biUnion fun u _ => u.tails.finite_toSet).subset ?_
    rintro v ⟨u, hu, hv⟩
    exact mem_biUnion hu ((List.mem_tails v u).2 hv)
  refine hS.finite_subsets.subset ?_
  rintro _ ⟨x, rfl⟩ w hw
  exact ⟨x ++ w, hw, List.suffix_append x w⟩

/-- Regular languages are closed under concatenation. -/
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
  | one => exact .of_finite (finite_singleton _)
  | char a => exact .of_finite (finite_singleton _)
  | add _ _ hL hM => exact hL.add hM
  | mul _ _ hL hM => exact hL.mul hM
  | compl _ hL => exact hL.compl

end Language
```

## Decidable languages

```lean
theorem Set.Finite.primrecPred {β : Type*} [Primcodable β] {s : Set β}
    (h : s.Finite) : PrimrecPred (· ∈ s) := by
  classical
  induction s, h using Set.Finite.induction_on with
  | empty => exact ⟨inferInstance, (Primrec.const false).of_eq (by simp)⟩
  | @insert a s _ _ ih =>
    exact ((Primrec.eq.comp Primrec.id (Primrec.const a)).or ih).of_eq
      (by simp)

/-- All finite languages over a coded alphabet are decidable. -/
theorem Language.computablePred_of_finite {α : Type*} [Primcodable α]
    {L : Language α} (h : Set.Finite L) : ComputablePred (· ∈ L) :=
  h.primrecPred.computablePred

/-- Over a finite coded alphabet, regular languages are decidable. -/
theorem Language.IsRegular.computablePred {α : Type*} [Primcodable α]
    [Finite α] {L : Language α} (h : L.IsRegular) :
    ComputablePred (· ∈ L) := by
  obtain ⟨σ, _, M, rfl⟩ := h
  rw [← DFA.accepts_reindex M (Fintype.equivFin σ)]
  generalize DFA.reindex (Fintype.equivFin σ) M = N
  have h : Primrec N.eval :=
    Primrec.list_foldl Primrec.id (Primrec.const N.start)
      ((Primrec.dom_finite fun p : Fin _ × α => N.step p.1 p.2).comp
        Primrec.snd).to₂
  exact ((toFinite N.accept).primrecPred.comp h).computablePred
```
