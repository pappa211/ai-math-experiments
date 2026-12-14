import Overlap.Labels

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

noncomputable def loose (I : Finset V) := ordinary G I \ m.pages I

noncomputable def arms (I : Finset V) : Finset (Finset V) := by
  classical
  exact if m.Live I then m.loose I else ∅

noncomputable def terminals (I : Finset V) : Finset (Finset V) := by
  classical
  exact if ¬ m.Live I ∧ ((m.pages I).card ≠ 0 ∨ 2 ≤ (ordinary G I).card) then m.loose I else ∅

def Needs (I : Finset V) :=
  ¬ m.Live I ∧ (m.pages I).card = 0 ∧ 2 ≤ (ordinary G I).card

noncomputable def slotted : Finset (Finset V) := by
  classical
  exact P.filter m.Needs

noncomputable def clauses : Finset (Finset (Finset V)) :=
  (m.rows.filter (fun X => 2 ≤ (contact P X).card)).image (contact P)

noncomputable def scheme : Scheme (Finset V) where
  spokes := P.biUnion m.arms
  high := P.biUnion m.terminals
  bases := m.bases
  triples := m.slotted.image (ordinary G)
  clauses := m.clauses
  mark := m.label

theorem slot_iff : I ∈ m.slotted ↔ I ∈ P ∧ m.Needs I := by
  classical
  exact mem_filter

theorem arm_iff : a ∈ m.arms I ↔ m.Live I ∧ a ∈ m.loose I := by
  classical
  by_cases h : m.Live I <;> simp [arms,h]

theorem high_iff : a ∈ m.terminals I ↔
    (¬ m.Live I ∧ ((m.pages I).card ≠ 0 ∨ 2 ≤ (ordinary G I).card)) ∧ a ∈ m.loose I := by
  classical
  unfold terminals
  split <;> simp_all

theorem slot_high (hs : I ∈ m.slotted) : ordinary G I ⊆ m.scheme.high := by
  obtain ⟨hi,n,emp,le⟩ := m.slot_iff.mp hs
  intro e he
  refine mem_biUnion.mpr ⟨I,hi,m.high_iff.mpr ⟨⟨n,Or.inr le⟩,?_⟩⟩
  rwa [loose,card_eq_zero.mp emp,sdiff_empty]

theorem arm_sp (hi : I ∈ P) (ha : a ∈ m.arms I) : ∃ b, m.Sp I b a := by
  obtain ⟨h,g⟩ := m.arm_iff.mp ha
  obtain ⟨o,n⟩ := mem_sdiff.mp g
  have h0 := h
  unfold Live at h0
  rcases h0 with ⟨pos,_⟩ | ⟨zero,pos,_⟩
  · obtain ⟨b,hb⟩ := card_pos.mp pos
    exact ⟨b,hi,h,o,n,Or.inl hb⟩
  obtain ⟨b,hb⟩ := card_pos.mp pos
  exact ⟨b,hi,h,o,n,Or.inr ⟨card_eq_zero.mp zero,hb⟩⟩

theorem spoke_iff : a ∈ m.scheme.spokes ↔ ∃ I b, m.Sp I b a := by
  constructor
  · intro h
    obtain ⟨I,hi,ha⟩ := mem_biUnion.mp h
    exact ⟨I,m.arm_sp hi ha⟩
  rintro ⟨I,b,s⟩
  exact mem_biUnion.mpr ⟨I,s.owner,m.arm_iff.mpr ⟨s.live,mem_sdiff.mpr ⟨s.plain,s.other⟩⟩⟩

theorem loose_sub (I : Finset V) : m.loose I ⊆ edges I := sdiff_subset.trans sdiff_subset
theorem arm_sub (I : Finset V) : m.arms I ⊆ edges I :=
  fun _ h => m.loose_sub I (m.arm_iff.mp h).2
theorem high_sub (I : Finset V) : m.terminals I ⊆ edges I :=
  fun _ h => m.loose_sub I (m.high_iff.mp h).2

theorem loose_var (he : e ∈ m.scheme.spokes ∪ m.scheme.high) :
    ∃ I ∈ P, e ∈ m.loose I := by
  rcases mem_union.mp he with h | h
  · obtain ⟨I,hi,he⟩ := mem_biUnion.mp h
    exact ⟨I,hi,(m.arm_iff.mp he).2⟩
  obtain ⟨I,hi,he⟩ := mem_biUnion.mp h
  exact ⟨I,hi,(m.high_iff.mp he).2⟩

theorem loose_packed (he : e ∈ m.scheme.spokes ∪ m.scheme.high) : e ∈ support P := by
  obtain ⟨I,hi,h⟩ := m.loose_var he
  exact support_iff.mpr ⟨I,hi,m.loose_sub _ h⟩

theorem loose_plain (he : e ∈ m.scheme.spokes ∪ m.scheme.high) : e ∉ tags G := by
  obtain ⟨I,_,h⟩ := m.loose_var he
  exact (mem_sdiff.mp (mem_sdiff.mp h).1).2

theorem loose_no_page (w : Page m.rows P I b W) : b ∉ m.scheme.spokes ∪ m.scheme.high := by
  intro he
  obtain ⟨J,hj,g⟩ := m.loose_var he
  have eq := same_owner m.peak.pk.2 hj w.owner (m.loose_sub _ g) w.side
  subst J
  exact (mem_sdiff.mp g).2 (m.page_mem.mpr ⟨_,w⟩)

theorem kinds : Disjoint m.scheme.spokes m.scheme.high ∧
    Disjoint (m.scheme.spokes ∪ m.scheme.high) m.scheme.bases := by
  constructor <;> apply disjoint_left.mpr
  · intro a ha hb
    obtain ⟨I,b,s⟩ := m.spoke_iff.mp ha
    obtain ⟨J,hj,h⟩ := mem_biUnion.mp hb
    have eq := same_owner m.peak.pk.2 hj s.owner (m.high_sub _ h) s.side
    subst J
    exact (m.high_iff.mp h).1.1 s.live
  intro b h g
  obtain ⟨a,L,I,x,d,p,_⟩ := base_iff.mp g
  rcases p.hub.mode with w | w
  · exact m.loose_no_page w.page h
  exact m.loose_plain h (m.call_tag (mem_inter.mp w.extra.2).2).1

theorem slots (h : H ∈ m.scheme.triples) : H ⊆ m.scheme.high ∧ (H.card = 2 ∨ H.card = 3) := by
  obtain ⟨I,hi,rfl⟩ := mem_image.mp h
  have le := (m.slot_iff.mp hi).2.2.2
  have eq := m.ocard (m.slot_iff.mp hi).1
  exact ⟨m.slot_high hi,by omega⟩

theorem apart : Apart m.scheme.triples := by
  intro S hs T ht ne
  obtain ⟨I,hi,rfl⟩ := mem_image.mp hs
  obtain ⟨J,hj,rfl⟩ := mem_image.mp ht
  exact Disjoint.mono sdiff_subset sdiff_subset (m.peak.pk.2 _ (m.slot_iff.mp hi).1 _
    (m.slot_iff.mp hj).1 (fun eq => ne (congrArg (ordinary G) eq)))

end Contract

end Tuza.Overlap
