import Overlap.BlockSum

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
variable {m : Contract G P}
variable {sel paid : Finset (Finset V)} {pay : Finset V → Finset (Finset V)}

variable (fin : m.Finished sel paid pay)
include fin

theorem Finished.use_selected (he : e ∈ sel) : e ∈ plainSupport G P ∨ e ∈ m.calls := by
  rcases mem_union.mp (fin.sol.allowed he) with h | h
  · exact Or.inl (mem_sdiff.mpr ⟨m.loose_packed h,m.loose_plain h⟩)
  obtain ⟨a,L,I,x,d,p,_⟩ := base_iff.mp h
  rcases p.hub.mode with r | r
  · exact Or.inl (mem_sdiff.mpr ⟨p.packed,
      (mem_sdiff.mp (m.pages_plain _ (m.page_mem.mpr ⟨_,r.page⟩))).2⟩)
  exact Or.inr (mem_inter.mp r.extra.2).2

theorem Finished.exterior_count :
    (plainSupport G P \ sel).card + sel.card ≤ (plainSupport G P).card + (m.calls ∩ sel).card := by
  have sub : sel \ plainSupport G P ⊆ m.calls ∩ sel := by
    intro e he
    obtain ⟨s,n⟩ := mem_sdiff.mp he
    exact mem_inter.mpr ⟨(fin.use_selected s).resolve_left n,s⟩
  have hs := card_le_card sub
  have eq := card_union_add_card_inter (plainSupport G P) sel
  have hp := card_le_card (inter_subset_right (s₁ := plainSupport G P) (s₂ := sel))
  have hq := card_le_card (inter_subset_left (s₁ := plainSupport G P) (s₂ := sel))
  rw [card_sdiff] at hs
  rw [card_sdiff,inter_comm]
  omega

theorem Finished.interior_count :
    ((blocks G).biUnion pay).card + (m.calls ∩ sel).card ≤ ∑ U ∈ blocks G, m.n U := by
  have eq := sum_le_sum (s := blocks G) (fun U hu => (fin.blocksPaid U hu).2.2)
  rw [sum_add_distrib,m.ask_selected] at eq
  exact (Nat.add_le_add_right card_biUnion_le _).trans eq

theorem Finished.cost (bound : R.card ≤ m.isolated.card) :
    (total G P sel paid R pay).card ≤ 2 * score G P := by
  have c₁ := fin.interior_count
  have c₂ := fin.exterior_count
  have a := m.allowance
  have savings := fin.sol.saves
  have u₁ := card_union_le (plainSupport G P \ sel) paid
  have u₂ := card_union_le (plainSupport G P \ sel ∪ paid) R
  have u₃ := card_union_le (plainSupport G P \ sel ∪ paid ∪ R) ((blocks G).biUnion pay)
  unfold total
  omega

theorem Finished.conclusion : TuzaBound G := by
  obtain ⟨R,zero,sz⟩ := m.zero_payment
  apply restore_fives m.peak.cap
  exact (tau_le_card (fin.cover zero)).trans
    ((fin.cost sz).trans (Nat.mul_le_mul_left _ m.peak.lower))

end Contract

/-- A direct proof via the combined optimum. This proof does not invoke
the stronger exterior-first allocation premise of ReductionA. -/
theorem theoremA : TheoremA.{u} := by
  intro V _ _ G cap
  obtain ⟨P,p⟩ := peak_exists cap
  obtain ⟨m⟩ := contract_exists p
  obtain ⟨sel,paid,sol⟩ := m.selected
  obtain ⟨pay,done⟩ := m.finish_exists sol
  exact done.conclusion

end Tuza.Overlap
