import Overlap.CoverA

namespace Tuza.Overlap
open Finset Tuza.Campaign
set_option linter.unusedSectionVars false
universe u
variable {V : Type u} [DecidableEq V]
variable {F P Q : Finset (Finset V)} {s t e f g : Finset V}
variable [Fintype V] {G : SimpleGraph V}
variable {I J W Z X b c a k : Finset V} {D R M : Finset (Finset V)}
variable {x y z d d' : V}

variable {A B C U T Y L : Finset V} {S H N : Finset (Finset V)}

namespace Contract

variable (m : Contract G P)

/-- One owner in twelfths. o ordinary, t tagged, j page sides, r requests,
e assigned exceptional tags, a spokes, h high terminals, u pair slot
correction, w credit for an all-tag owner. -/
theorem owner_calc {o t j r e a h u w : ℕ} {on' : Prop}
    (sz : o + t = 3) (pg : j ≤ o) (req : r ≤ 1) (owns : 0 < r → 0 < t)
    (extra : 2 ≤ j → 2 ≤ e) (asked : 0 < j → r ≤ e)
    (active : on' ↔ (0 < j ∧ e ≤ r) ∨ (j = 0 ∧ 0 < r ∧ e = 0))
    (ar : (on' → a + j = o) ∧ (¬ on' → a = 0))
    (term : (¬ on' ∧ (j ≠ 0 ∨ 2 ≤ o) → h + j = o))
    (pair : u = 0 ∨ (¬ on' ∧ j = 0 ∧ o = 2 ∧ u = 2))
    (all : w = 0 ∨ (o = 0 ∧ r = 0 ∧ w = 6)) :
    12 * o + 6 * t + w + 6 * r + u ≤ 24 + 6 * e + 6 * a + 4 * h := by
  by_cases ac : on'
  · have p := active.mp ac
    have a' := ar.1 ac
    have uu := pair.resolve_right (fun n => n.1 ac)
    have jj : j ≤ 1 := by
      by_contra! n
      have le := extra (by omega)
      omega
    rcases p with ⟨pos,_⟩ | ⟨zero,need,n⟩
    · have le := asked pos
      omega
    omega
  have q := mt active.mpr ac
  by_cases ht : j ≠ 0 ∨ 2 ≤ o
  · have h' := term ⟨ac,ht⟩
    omega
  omega

noncomputable def pairCost (I : Finset V) :=
  if I ∈ m.slotted ∧ (ordinary G I).card = 2 then 2 else 0

noncomputable def allCost (G : SimpleGraph V) (P : Finset (Finset V)) (I : Finset V) :=
  if I ∈ allTagged G P then 6 else 0

theorem bill_owner (hi : I ∈ P) :
    12 * (ordinary G I).card + 6 * (tagged G I).card + allCost G P I +
        6 * (m.demand I).card + m.pairCost I ≤
      24 + 6 * (m.credits I).card + 6 * (m.arms I).card + 4 * (m.terminals I).card := by
  classical
  have sizes : (m.loose I).card + (m.pages I).card = (ordinary G I).card :=
    card_sdiff_add_card_eq_card (m.pages_plain _)
  refine owner_calc (on' := m.Live I) (m.ocard hi) (card_le_card (m.pages_plain I))
    (m.demand_le hi) ?_ m.many_pages ?_ Iff.rfl ?_ ?_ ?_ ?_
  · intro pos
    obtain ⟨e,h⟩ := card_pos.mp pos
    obtain ⟨ei,ec⟩ := mem_inter.mp h
    exact card_pos.mpr ⟨e,mem_inter.mpr ⟨ei,(m.call_tag ec).1⟩⟩
  · intro pos
    by_cases nil : m.demand I = ∅
    · simp [nil]
    obtain ⟨e,he⟩ := nonempty_of_ne_empty nil
    obtain ⟨b,hb⟩ := card_pos.mp pos
    obtain ⟨W,w⟩ := m.page_mem.mp hb
    exact (m.demand_le hi).trans ((m.requested_page w he).trans (card_le_card (m.page_credit w)))
  · constructor
    · intro h
      rwa [arms,if_pos h]
    intro n
    rw [arms,if_neg n,card_empty]
  · intro h
    rwa [terminals,if_pos h]
  · unfold pairCost
    split
    next h =>
      obtain ⟨_,n,emp,_⟩ := m.slot_iff.mp h.1
      exact Or.inr ⟨n,emp,h.2,rfl⟩
    exact Or.inl rfl
  · unfold allCost
    split
    next h =>
      have eq : ordinary G I = ∅ := sdiff_eq_empty_iff_subset.mpr (mem_filter.mp h).2
      have no : m.demand I = ∅ := by
        apply eq_empty_of_forall_notMem
        intro e he
        obtain ⟨ei,c⟩ := mem_inter.mp he
        obtain ⟨_,_,_,_,miss,_⟩ := m.call c
        exact miss (support_iff.mpr ⟨I,h,ei⟩)
      exact Or.inr ⟨card_eq_zero.mpr eq,card_eq_zero.mpr no,rfl⟩
    exact Or.inl rfl

end Contract

end Tuza.Overlap
