import Overlap.OwnerBill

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

include m in
theorem owner_sum (f : Finset V → Finset (Finset V)) (sub : ∀ I, f I ⊆ edges I) :
    (∑ I ∈ P, (f I).card) = (P.biUnion f).card :=
  (card_biUnion (show (↑P : Set (Finset V)).PairwiseDisjoint f from
    fun I hi J hj n => Disjoint.mono (sub I) (sub J) (m.peak.pk.2 _ hi _ hj n))).symm

include m in
theorem ordinary_sum : (∑ I ∈ P, (ordinary G I).card) = (plainSupport G P).card := by
  rw [m.owner_sum (ordinary G) (fun _ => sdiff_subset)]
  congr 1
  ext e
  constructor
  · intro h
    obtain ⟨I,hi,ei⟩ := mem_biUnion.mp h
    obtain ⟨mem,n⟩ := mem_sdiff.mp ei
    exact mem_sdiff.mpr ⟨support_iff.mpr ⟨I,hi,mem⟩,n⟩
  intro h
  obtain ⟨ep,n⟩ := mem_sdiff.mp h
  obtain ⟨I,hi,ei⟩ := support_iff.mp ep
  exact mem_biUnion.mpr ⟨I,hi,mem_sdiff.mpr ⟨ei,n⟩⟩

theorem demand_sum : (∑ I ∈ P, (m.demand I).card) = m.calls.card := by
  rw [m.owner_sum m.demand (fun _ => inter_subset_left)]
  congr 1
  ext e
  constructor
  · intro h
    obtain ⟨_,_,he⟩ := mem_biUnion.mp h
    exact (mem_inter.mp he).2
  intro h
  obtain ⟨I,hi,ei⟩ := support_iff.mp (m.call_tag h).2
  exact mem_biUnion.mpr ⟨I,hi,mem_inter.mpr ⟨ei,h⟩⟩

theorem all_sum : (∑ I ∈ P, allCost G P I) = 6 * (allTagged G P).card := by
  have eq : P.filter (fun I => I ∈ allTagged G P) = allTagged G P := by
    ext I
    exact ⟨fun h => (mem_filter.mp h).2,fun h => mem_filter.mpr ⟨(mem_filter.mp h).1,h⟩⟩
  unfold allCost
  rw [← sum_filter,eq,sum_const,smul_eq_mul,mul_comm]

theorem pair_sum : (pairedSlots m.scheme.triples).card ≤ ∑ I ∈ P, m.pairCost I := by
  classical
  let f (I : Finset V) := if I ∈ m.slotted ∧ (ordinary G I).card = 2 then ordinary G I else ∅
  have sub : pairedSlots m.scheme.triples ⊆ P.biUnion f := by
    intro e he
    obtain ⟨T,ht,et⟩ := mem_biUnion.mp he
    obtain ⟨ht,k⟩ := mem_filter.mp ht
    obtain ⟨I,hi,rfl⟩ := mem_image.mp ht
    exact mem_biUnion.mpr ⟨I,(m.slot_iff.mp hi).1,by simpa [f,hi,k] using et⟩
  have eq : ∀ I ∈ P, (f I).card = m.pairCost I := by
    intro I _
    unfold f pairCost
    split
    next h => exact h.2
    exact card_empty
  exact (card_le_card sub).trans (card_biUnion_le.trans (sum_congr rfl eq).le)

theorem exterior_sum :
    12 * (plainSupport G P).card + 6 * tagScore G P + 6 * (allTagged G P).card +
      6 * m.calls.card + (pairedSlots m.scheme.triples).card ≤
    24 * P.card + 6 * (∑ I ∈ P, (m.credits I).card) +
      6 * m.scheme.spokes.card + 4 * m.scheme.high.card := by
  have z := sum_le_sum (s := P) (fun I hi => m.bill_owner hi)
  simp only [sum_add_distrib,← mul_sum,sum_const,smul_eq_mul] at z
  rw [m.ordinary_sum,← tag_score m.peak.cap m.peak.pk,all_sum,m.demand_sum,
    m.owner_sum m.arms m.arm_sub,m.owner_sum m.terminals m.high_sub,mul_comm P.card] at z
  exact (Nat.add_le_add_left m.pair_sum _).trans z

end Contract

end Tuza.Overlap
