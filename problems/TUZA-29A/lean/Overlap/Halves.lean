import Overlap.OddCore

/-! Sharp bounds for an odd core after up to two or four exclusions.
The four-exclusion bound is used when two choices are both selected. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α]
variable {G : SimpleGraph α} {U R S T C : Finset α} {x y z w : α}
variable {L K : Finset (Finset α)}

variable {A H D : Finset α} {wt : α → ℕ}
variable {β : Type*} [DecidableEq β] {B : Finset (Finset β)} {owner : β → α}

theorem colors_half (cols : TwoColors G U) : ∃ S ⊆ U, Stable G S ∧ U.card ≤ 2 * S.card := by
  obtain ⟨c,hc⟩ := cols
  let D := U.filter fun a => c a = true
  have ss : D ⊆ U := filter_subset _ _
  have s : Stable G D := by
    intro a ha b hb e
    exact hc a (ss ha) b (ss hb) e ((mem_filter.mp ha).2.trans (mem_filter.mp hb).2.symm)
  have t : Stable G (U \ D) := by
    intro a ha b hb e
    obtain ⟨au,na⟩ := mem_sdiff.mp ha
    obtain ⟨bu,nb⟩ := mem_sdiff.mp hb
    have an : c a ≠ true := fun h => na (mem_filter.mpr ⟨au,h⟩)
    have bn : c b ≠ true := fun h => nb (mem_filter.mpr ⟨bu,h⟩)
    exact hc _ au _ bu e (bool_chain an bn.symm)
  have count := card_sdiff_add_card_eq_card ss
  by_cases le : U.card ≤ 2 * D.card
  · exact ⟨D,ss,s,le⟩
  exact ⟨_,sdiff_subset,t,by omega⟩

theorem OddCore.stable_bound (o : OddCore G C) (ss : S ⊆ C) (st : Stable G S) :
    2 * S.card < C.card := by
  have full : ∀ a ∈ S, (neighbors G (C \ S) a).card = 2 := by
    intro a ha
    have eq : neighbors G S a = ∅ := by
      apply eq_empty_of_forall_notMem
      intro b hb
      exact st _ ha _ (neighbor_iff.mp hb).1 (neighbor_iff.mp hb).2
    have sz := neighbor_split ss G a
    rw [o.full (ss ha),eq,card_empty,add_zero] at sz
    exact sz
  have cap : ∀ b ∈ C \ S, (neighbors G S b).card ≤ 2 := by
    intro b hb
    exact (card_le_card (neighbor_mono _ _ ss)).trans (o.deg _ (mem_sdiff.mp hb).1)
  have h := sum_le_sum cap
  rw [← neighbor_sum,sum_congr rfl full,sum_const,sum_const,smul_eq_mul,smul_eq_mul] at h
  have count := card_sdiff_add_card_eq_card ss
  by_contra n
  have eq : (∑ b ∈ C \ S, (neighbors G S b).card) = ∑ _b ∈ C \ S, 2 := by
    rw [← neighbor_sum,sum_congr rfl full,sum_const,sum_const,smul_eq_mul,smul_eq_mul]
    omega
  have other := (sum_eq_sum_iff_of_le cap).mp eq
  apply o.bad
  refine ⟨fun a => decide (a ∈ S),?_⟩
  intro a ha b hb e
  by_cases as' : a ∈ S
  · have bs : b ∉ S := fun k => st _ as' _ k e
    simp [as',bs]
  by_cases bs : b ∈ S
  · simp [as',bs]
  have size := neighbor_split ss G a
  rw [other _ (mem_sdiff.mpr ⟨ha,as'⟩),o.full ha] at size
  have pos : 0 < (neighbors G (C \ S) a).card :=
    card_pos.mpr ⟨b,neighbor_iff.mpr ⟨mem_sdiff.mpr ⟨hb,bs⟩,e⟩⟩
  omega

theorem OddCore.oddSize (o : OddCore G C) : ∃ k : ℕ, C.card = 2 * k + 1 := by
  obtain ⟨x,hx⟩ := o.some
  obtain ⟨S,ss,st,le⟩ := colors_half (o.color hx)
  have hi := o.stable_bound (ss.trans (erase_subset _ _)) st
  rw [card_erase_of_mem hx] at le
  exact ⟨S.card,by omega⟩

/-- A set of at most 2m prescribed purchases loses at most m-1
selections from a maximum stable set of the odd cycle. -/
theorem OddCore.avoid (o : OddCore G C) (sub : D ⊆ C) {m : ℕ} (pos : 0 < m)
    (size : D.card ≤ 2 * m) :
    ∃ S ⊆ C, Stable G S ∧ Disjoint D S ∧ C.card + 1 ≤ 2 * S.card + 2 * m := by
  obtain ⟨k,sz⟩ := o.oddSize
  by_cases empty : D = ∅
  · subst D
    obtain ⟨x,hx⟩ := o.some
    obtain ⟨S,ss,st,le⟩ := colors_half (o.color hx)
    rw [card_erase_of_mem hx] at le
    exact ⟨S,ss.trans (erase_subset _ _),st,by simp,by omega⟩
  obtain ⟨x,hx⟩ := nonempty_iff_ne_empty.mpr empty
  have ne : C \ D ≠ C := fun eq => (mem_sdiff.mp (show x ∈ C \ D by rw [eq]; exact sub hx)).2 hx
  obtain ⟨S,ss,st,le⟩ := colors_half (o.small _ sdiff_subset ne)
  have count := card_sdiff_add_card_eq_card sub
  exact ⟨S,ss.trans sdiff_subset,st,disjoint_sdiff_self_right.mono_right ss,by omega⟩

theorem OddCore.adjacent (o : OddCore G C) (ss : S ⊆ C) (size : C.card ≤ 2 * S.card) :
    ∃ x ∈ S, ∃ y ∈ S, G.Adj x y := by
  by_contra! n
  exact (o.stable_bound ss n).not_ge size

end Tuza.Overlap
