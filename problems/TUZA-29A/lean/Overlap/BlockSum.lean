import Overlap.OwnerSum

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

theorem requests_apart : (↑(blocks G) : Set (Finset V)).PairwiseDisjoint m.ask := by
  intro U hu T ht ne
  exact disjoint_left.mpr fun _ h k => ne (tag_unique m.peak.cap hu ht
    (m.ask_tag hu h) (m.ask_tag ht k))

theorem requests_sum : (∑ U ∈ blocks G, (m.ask U).card) = m.calls.card :=
  (card_biUnion m.requests_apart).symm

theorem alarm_sum : m.alerts.card ≤ ∑ U ∈ blocks G, (m.risk U).card := by
  have sub : m.alerts ⊆ (blocks G).biUnion m.risk := by
    intro e he
    obtain ⟨U,hu,h,_⟩ := m.alert_info he
    exact mem_biUnion.mpr ⟨U,hu,h⟩
  exact (card_le_card sub).trans card_biUnion_le

theorem interior_sum :
    12 * (∑ U ∈ blocks G, m.n U) + 6 * m.alerts.card ≤
      24 * rankScore G P + 6 * tagScore G P + 6 * (allTagged G P).card + 6 * m.calls.card := by
  have z := sum_le_sum (s := blocks G) (fun U hu => (m.rules U hu).bill)
  simp only [sum_add_distrib,← mul_sum] at z
  rw [m.requests_sum] at z
  unfold rankScore tagScore
  have bound := m.seats
  have cost := m.alarm_sum
  omega

theorem allowance :
    12 * (plainSupport G P).card + 12 * (∑ U ∈ blocks G, m.n U) +
      12 * m.isolated.card + (pairedSlots m.scheme.triples).card ≤
      24 * score G P + 6 * m.scheme.spokes.card + 4 * m.scheme.high.card := by
  have u := m.exterior_sum
  have b := m.interior_sum
  have a := m.credits_bound
  unfold score
  omega

theorem ask_selected (sel : Finset (Finset V)) :
    (∑ U ∈ blocks G, (m.ask U ∩ sel).card) = (m.calls ∩ sel).card := by
  let S := fun U => m.ask U ∩ sel
  have d : (↑(blocks G) : Set (Finset V)).PairwiseDisjoint S :=
    fun _ hu _ hv n => Disjoint.mono inter_subset_left inter_subset_left (m.requests_apart hu hv n)
  have eq : (blocks G).biUnion S = m.calls ∩ sel := by
    ext e
    simp only [S,calls,mem_biUnion,mem_inter]
    constructor
    · rintro ⟨U,hu,a,h⟩
      exact ⟨⟨U,hu,a⟩,h⟩
    · rintro ⟨⟨U,hu,a⟩,h⟩
      exact ⟨U,hu,a,h⟩
  exact (card_biUnion d).symm.trans (congrArg Finset.card eq)

end Contract

end Tuza.Overlap
