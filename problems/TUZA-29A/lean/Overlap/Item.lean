import Overlap.Forced

/-! A counting simplification of the preliminary matching in Lemma 2.
For a family L of restrictions a sufficient reserve is
6 times its size minus twice the number of distinct variables touched.
Shortening an overlapping triple can only reduce the required reserve. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α]
variable {G : SimpleGraph α} {U R S T C : Finset α} {x y z w : α}
variable {L K : Finset (Finset α)}

theorem binary_or_ternary_size (arity : SmallRows U L) (le : ∀ T ∈ L, T.card ≠ 3) :
    (touched L).card ≤ 2 * L.card := by
  have eq : ∀ T ∈ L, T.card = 2 := fun T h => ((arity _ h).2).resolve_right (le T h)
  unfold touched
  refine card_biUnion_le.trans ?_
  change (∑ T ∈ L, T.card) ≤ 2 * L.card
  rw [sum_congr rfl eq,sum_const,smul_eq_mul,mul_comm]

theorem touched_sub {A : Finset (Finset α)} (ha : A ⊆ L) : touched A ⊆ touched L := by
  intro v hv
  obtain ⟨T,ht,hh⟩ := mem_biUnion.mp hv
  exact mem_biUnion.mpr ⟨T,ha ht,hh⟩

def itemSize (L : Finset (Finset α)) := ∑ T ∈ L, T.card

theorem item_selection {U : Finset α} {L : Finset (Finset α)} (deg : LowDegree G U 2) (arity : SmallRows U L) :
    ∃ S ⊆ U, Stable G S ∧ Respects L S ∧
      4 * U.card + 2 * (touched L).card ≤ 12 * S.card + 6 * L.card := by
  classical
  by_cases sep : Apart L
  · have free : FreeSlots G U L := fun T ht =>
      ⟨(arity T ht).1,fun x hx => deg x ((arity T ht).1 hx)⟩
    have d3 : LowDegree G U 3 := fun x hx => (deg x hx).trans (by decide)
    have empty : fullDegree G U = ∅ := by
      apply eq_empty_of_forall_notMem
      intro x hx
      obtain ⟨hu,le⟩ := mem_filter.mp hx
      have h := deg x hu
      omega
    obtain ⟨S,ss,st,res,sz⟩ := apart_bound d3 free sep arity
    rw [empty,card_empty,add_zero] at sz
    exact ⟨S,ss,st,res,sz⟩
  by_cases reducible : ∃ T ∈ L, T.card = 3 ∧ ∃ C ∈ L, C ≠ T ∧ ¬ Disjoint T C
  · obtain ⟨T,ht,three,C,hc,ne,meet⟩ := reducible
    obtain ⟨x,xt,xc⟩ := not_disjoint_iff.mp meet
    let K := insert (T.erase x) (L.erase T)
    have two : (T.erase x).card = 2 := by rw [card_erase_of_mem xt,three]
    have ar : SmallRows U K := by
      intro A ha
      rcases mem_insert.mp ha with eq | h
      · subst A
        exact ⟨(erase_subset _ _).trans (arity _ ht).1,Or.inl two⟩
      · exact arity _ (mem_erase.mp h).2
    have smaller : itemSize K < itemSize L := by
      unfold itemSize K
      have eq := add_sum_erase L card ht
      by_cases old : T.erase x ∈ L.erase T
      · rw [insert_eq_of_mem old]
        omega
      · rw [sum_insert old]
        omega
    obtain ⟨S,ss,st,res,sz⟩ := item_selection deg ar
    have count := card_insert_le (T.erase x) (L.erase T)
    rw [card_erase_of_mem ht] at count
    have pos := card_pos.mpr (show L.Nonempty from ⟨T,ht⟩)
    have le : K.card ≤ L.card := by unfold K; omega
    have sub : touched L ⊆ touched K := by
      intro v hv
      obtain ⟨A,ha,hm⟩ := mem_biUnion.mp hv
      by_cases eq : A = T
      · subst A
        by_cases vx : v = x
        · subst v
          exact mem_biUnion.mpr ⟨C,mem_insert.mpr (Or.inr (mem_erase.mpr ⟨ne,hc⟩)),xc⟩
        exact mem_biUnion.mpr ⟨_,mem_insert_self _ _,mem_erase.mpr ⟨vx,hm⟩⟩
      · exact mem_biUnion.mpr ⟨A,mem_insert.mpr (Or.inr (mem_erase.mpr ⟨eq,ha⟩)),hm⟩
    have le' := card_le_card sub
    refine ⟨S,ss,st,?_,by omega⟩
    intro A ha asub
    by_cases eq : A = T
    · subst A
      exact res _ (mem_insert_self _ _) ((erase_subset _ _).trans asub)
    · exact res A (mem_insert.mpr (Or.inr (mem_erase.mpr ⟨eq,ha⟩))) asub
  unfold Apart at sep
  push Not at sep
  obtain ⟨T,ht,C,hc,ne,meet⟩ := sep
  obtain ⟨x,xt,xc⟩ := not_disjoint_iff.mp meet
  let B := L.filter (fun A => x ∈ A)
  have sub : B ⊆ L := filter_subset _ _
  have tb : T ∈ B := mem_filter.mpr ⟨ht,xt⟩
  have cb : C ∈ B := mem_filter.mpr ⟨hc,xc⟩
  have count : 2 ≤ B.card := by
    rw [← card_pair ne]
    exact card_le_card (insert_subset tb (singleton_subset_iff.mpr cb))
  have pairs : ∀ A ∈ B, A.card ≠ 3 := by
    intro A ha three
    by_cases eq : A = T
    · subst A
      exact reducible ⟨T,ht,three,C,hc,ne.symm,not_disjoint_iff.mpr ⟨x,xt,xc⟩⟩
    · exact reducible ⟨A,sub ha,three,T,ht,Ne.symm eq,
        not_disjoint_iff.mpr ⟨x,(mem_filter.mp ha).2,xt⟩⟩
  have cap := binary_or_ternary_size (show SmallRows U B from fun _ h => arity _ (sub h)) pairs
  have hx := (arity T ht).1 xt
  have ar : SmallRows (U.erase x) (L \ B) := by
    intro A ha
    obtain ⟨h,hn⟩ := mem_sdiff.mp ha
    refine ⟨?_,(arity _ h).2⟩
    intro v hv
    exact mem_erase.mpr ⟨fun eq => hn (mem_filter.mpr ⟨h,eq ▸ hv⟩),(arity _ h).1 hv⟩
  have smaller : itemSize (L \ B) < itemSize L := by
    unfold itemSize
    have eq := sum_sdiff sub (f := card)
    have pos : 0 < ∑ A ∈ B, A.card := sum_pos (fun A ha => by
      rcases (arity A (sub ha)).2 with h | h <;> omega) ⟨T,tb⟩
    omega
  obtain ⟨S,ss,st,res,sz⟩ := item_selection (deg.shrink (erase_subset _ _)) ar
  have cover : touched L ⊆ touched B ∪ touched (L \ B) := by
    intro v hv
    obtain ⟨A,ha,hv⟩ := mem_biUnion.mp hv
    by_cases ab : A ∈ B
    · exact mem_union_left _ (mem_biUnion.mpr ⟨A,ab,hv⟩)
    · exact mem_union_right _ (mem_biUnion.mpr ⟨A,mem_sdiff.mpr ⟨ha,ab⟩,hv⟩)
  have le := (card_le_card cover).trans (card_union_le _ _)
  have eq := card_sdiff_add_card_eq_card sub
  rw [card_erase_of_mem hx] at sz
  refine ⟨S,ss.trans (erase_subset _ _),st,?_,by omega⟩
  intro A ha asub
  by_cases ab : A ∈ B
  · exact notMem_erase x U (ss (asub (mem_filter.mp ab).2))
  exact res A (mem_sdiff.mpr ⟨ha,ab⟩) asub
termination_by itemSize L
decreasing_by all_goals assumption

end Tuza.Overlap
