import Overlap.Release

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

variable {sel paid : Finset (Finset V)} {pay : Finset V → Finset (Finset V)}

theorem selected_bare (sol : m.scheme.ASolution sel paid) (hi : I ∈ P)
    (nil : (m.pages I).card = 0) (off : ¬ m.Live I)
    (ha : a ∈ ordinary G I) (hs : a ∈ sel) : I ∈ m.slotted := by
  have ai := (mem_sdiff.mp ha).1
  rcases mem_union.mp (sol.allowed hs) with h | h
  · rcases mem_union.mp h with s | t
    · obtain ⟨J,b,sp⟩ := m.spoke_iff.mp s
      have eq := same_owner m.peak.pk.2 hi sp.owner ai sp.side
      subst J
      exact (off sp.live).elim
    obtain ⟨J,hj,h⟩ := mem_biUnion.mp t
    have eq := same_owner m.peak.pk.2 hi hj ai (m.high_sub _ h)
    subst J
    exact m.slot_iff.mpr ⟨hi,off,nil,((m.high_iff.mp h).1.2.resolve_left (fun z => z nil))⟩
  obtain ⟨_,_,J,_,_,p,_⟩ := base_iff.mp h
  have eq := same_owner m.peak.pk.2 hi p.hub.sp.owner ai p.hub.sp.base
  subst J
  exact (off p.hub.sp.live).elim

variable {m} (fin : m.Finished sel paid pay)
include fin

theorem Finished.owner (hi : I ∈ P) :
    (∃ a ∈ ordinary G I, a ∉ sel) ∨ (∃ e ∈ (blocks G).biUnion pay, e ∈ edges I) := by
  by_cases h : I ∈ allTagged G P
  · exact Or.inr (fin.keep_all h)
  have non : ¬ edges I ⊆ tags G := fun he => h (mem_filter.mpr ⟨hi,he⟩)
  obtain ⟨a,ai,at'⟩ := not_subset.mp non
  have oa : a ∈ ordinary G I := mem_sdiff.mpr ⟨ai,at'⟩
  by_cases has : (m.pages I).card = 0
  · by_cases on' : m.Live I
    · unfold Live at on'
      have need := on'.resolve_left (fun w => by omega)
      obtain ⟨b,hb⟩ := card_pos.mp need.2.1
      obtain ⟨bi,c⟩ := mem_inter.mp hb
      by_cases omitB : b ∈ sel
      · obtain ⟨J,f,x,d,v,n,_⟩ := m.selected_call fin.sol c omitB
        have eq := same_owner m.peak.pk.2 hi v.sp.owner bi v.sp.base
        subst J
        exact Or.inl ⟨_,v.sp.plain,n⟩
      exact Or.inr ⟨_,fin.keep_call c omitB,bi⟩
    by_cases omitA : a ∈ sel
    · have slot := m.selected_bare fin.sol hi has on' oa omitA
      exact Or.inl (not_subset.mp (fin.sol.bare _ (mem_image.mpr ⟨_,slot,rfl⟩)))
    exact Or.inl ⟨a,oa,omitA⟩
  obtain ⟨b,hb⟩ := card_pos.mp (Nat.pos_of_ne_zero has)
  obtain ⟨W,w⟩ := m.page_mem.mp hb
  by_cases skip : b ∈ sel
  · exact Or.inl (m.selected_page fin.sol w skip).1
  exact Or.inl ⟨b,m.pages_plain _ hb,skip⟩

theorem Finished.cover (zero : Covers m.isolated R) :
    Covers (rest G) (total G P sel paid R pay) := by
  have paidIn : paid ⊆ total G P sel paid R pay :=
    subset_union_right.trans (subset_union_left.trans subset_union_left)
  have blocksIn : (blocks G).biUnion pay ⊆ total G P sel paid R pay := subset_union_right
  have via : ∀ e ∈ support P, e ∉ tags G → e ∉ sel → e ∈ total G P sel paid R pay :=
    fun _ hp n h => mem_union_left _ (mem_union_left _ (mem_union_left _
      (mem_sdiff.mpr ⟨mem_sdiff.mpr ⟨hp,n⟩,h⟩)))
  rw [residual_partition m.peak.cap]
  intro X hx
  rcases mem_union.mp hx with row | inside
  · by_cases own : X ∈ P
    · rcases fin.owner own with ⟨a,ha,n⟩ | ⟨e,he,ex⟩
      · obtain ⟨ax,o⟩ := mem_sdiff.mp ha
        exact ⟨a,via _ (support_iff.mpr ⟨X,own,ax⟩) o n,ax⟩
      exact ⟨e,blocksIn he,ex⟩
    by_cases fixed : Disjoint (edges X) m.prepay
    · have rx : X ∈ m.rows := mem_filter.mpr ⟨mem_sdiff.mpr ⟨row,own⟩,fixed⟩
      by_cases nil : contact P X = ∅
      · obtain ⟨e,he,ex⟩ := zero X (mem_filter.mpr ⟨rx,nil⟩)
        exact ⟨e,mem_union_left _ (mem_union_right _ he),ex⟩
      by_cases two : 2 ≤ (contact P X).card
      · have hc := m.clause_iff.mpr ⟨X,rx,two,rfl⟩
        obtain ⟨e,he,n⟩ := not_subset.mp (fin.sol.hits _ hc)
        exact ⟨e,via _ (mem_contact.mp he).2 (m.contact_ordinary rx he) n,(mem_contact.mp he).1⟩
      obtain ⟨e,he⟩ := nonempty_of_ne_empty nil
      obtain ⟨ex,ep⟩ := mem_contact.mp he
      obtain ⟨I,hi,ei⟩ := support_iff.mp ep
      have w : Page m.rows P I e X := ⟨hi,ei,rx,own,ex,fun _ fx fp =>
        card_le_one_iff.mp (show (contact P X).card ≤ 1 by omega) (mem_contact.mpr ⟨fx,fp⟩) he⟩
      by_cases skip : e ∈ sel
      · obtain ⟨f,hf,fx⟩ := (m.selected_page fin.sol w skip).2
        exact ⟨f,paidIn hf,fx⟩
      exact ⟨e,via _ ep (m.contact_ordinary rx he) skip,ex⟩
    obtain ⟨e,ex,he⟩ := not_disjoint_iff.mp fixed
    exact ⟨e,blocksIn (fin.keep_fixed he),ex⟩
  obtain ⟨U,hu,inside⟩ := mem_biUnion.mp inside
  obtain ⟨e,he,ex⟩ := (fin.blocksPaid _ hu).1 X inside
  refine ⟨e,?_,ex⟩
  exact (mem_union.mp he).elim (fun h => blocksIn (mem_biUnion.mpr ⟨U,hu,h⟩)) (paidIn ·)

end Contract

end Tuza.Overlap
