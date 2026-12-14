import Overlap.Attachments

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

noncomputable def isolated := m.rows.filter (fun t => contact P t = ∅)

noncomputable def recipient (P : Finset (Finset V)) (X : Finset V) : Finset V := by
  classical
  exact if h : ∃ I ∈ P, Linked I X then h.choose else ∅

theorem sent (hx : contact P X ≠ ∅) :
    recipient P X ∈ P ∧ Linked (recipient P X) X := by
  classical
  obtain ⟨e,he⟩ := nonempty_of_ne_empty hx
  obtain ⟨ex,ep⟩ := mem_contact.mp he
  obtain ⟨i,hi,ei⟩ := support_iff.mp ep
  have h : ∃ I ∈ P, Linked I X := ⟨i,hi,e,ei,ex⟩
  rw [recipient,dif_pos h]
  exact h.choose_spec

noncomputable def invoices (I : Finset V) :=
  m.rows.filter (fun X => contact P X ≠ ∅ ∧ recipient P X = I)

noncomputable def credits (I : Finset V) := (m.invoices I).biUnion m.danger

theorem page_invoice (w : Page m.rows P I b W) : W ∈ m.invoices I := by
  have n : contact P W ≠ ∅ := by rw [w.single_contact]; simp
  obtain ⟨hi,a,ai,aw⟩ := sent n
  have eq := w.only _ aw (support_iff.mpr ⟨_,hi,ai⟩)
  exact mem_filter.mpr ⟨w.row,n,same_owner m.peak.pk.2 hi w.owner ai (eq.symm ▸ w.side)⟩

theorem row_credit (h : X ∈ m.invoices I) : m.danger X ⊆ m.credits I :=
  fun _ he => mem_biUnion.mpr ⟨X,h,he⟩

theorem page_credit (w : Page m.rows P I b W) : m.danger W ⊆ m.credits I :=
  m.row_credit (m.page_invoice w)

theorem danger_unique (h : X ∈ m.rows) (k : Y ∈ m.rows) (a : e ∈ m.danger X)
    (b : e ∈ m.danger Y) : X = Y :=
  m.unique h k (mem_inter.mp a).1 (mem_inter.mp b).1 (m.alarm (mem_inter.mp a).2).1

theorem credits_bound :
    2 * m.isolated.card + ∑ I ∈ P, (m.credits I).card ≤ m.alerts.card := by
  have sep : (↑P : Set (Finset V)).PairwiseDisjoint m.credits := by
    intro I _ J _ ne
    apply disjoint_left.mpr
    intro e a b
    obtain ⟨X,hx,ex⟩ := mem_biUnion.mp a
    obtain ⟨Y,hy,ey⟩ := mem_biUnion.mp b
    obtain ⟨rx,_,ix⟩ := mem_filter.mp hx
    obtain ⟨ry,_,jy⟩ := mem_filter.mp hy
    have eq := m.danger_unique rx ry ex ey
    subst Y
    exact ne (ix.symm.trans jy)
  have sep' : (↑m.isolated : Set (Finset V)).PairwiseDisjoint m.danger :=
    fun _ hx _ hy n => disjoint_left.mpr fun _ a b => n
      (m.danger_unique (mem_filter.mp hx).1 (mem_filter.mp hy).1 a b)
  have dis : Disjoint (m.isolated.biUnion m.danger) (P.biUnion m.credits) := by
    apply disjoint_left.mpr
    intro e a b
    obtain ⟨X,hx,ex⟩ := mem_biUnion.mp a
    obtain ⟨I,_,hi⟩ := mem_biUnion.mp b
    obtain ⟨Y,hy,ey⟩ := mem_biUnion.mp hi
    obtain ⟨rx,z⟩ := mem_filter.mp hx
    obtain ⟨ry,n,_⟩ := mem_filter.mp hy
    have eq := m.danger_unique rx ry ex ey
    exact n (eq ▸ z)
  have sub : (m.isolated.biUnion m.danger) ∪ (P.biUnion m.credits) ⊆ m.alerts := by
    intro e h
    rcases mem_union.mp h with a | b
    · obtain ⟨_,_,he⟩ := mem_biUnion.mp a
      exact (mem_inter.mp he).2
    obtain ⟨_,_,hi⟩ := mem_biUnion.mp b
    obtain ⟨_,_,he⟩ := mem_biUnion.mp hi
    exact (mem_inter.mp he).2
  have le := card_le_card sub
  rw [card_union_of_disjoint dis,card_biUnion sep,card_biUnion sep'] at le
  apply le_trans _ le
  apply Nat.add_le_add_right
  have sum : (∑ _ ∈ m.isolated, 2) ≤ ∑ t ∈ m.isolated, (m.danger t).card :=
    sum_le_sum (fun _ h => m.zero_charge (mem_filter.mp h).1 (mem_filter.mp h).2)
  simpa only [sum_const,smul_eq_mul,mul_comm] using sum

noncomputable def pages (I : Finset V) : Finset (Finset V) := by
  classical
  exact (edges I).filter (fun b => ∃ W, Page m.rows P I b W)

theorem page_mem : b ∈ m.pages I ↔ ∃ W, Page m.rows P I b W := by
  classical
  exact ⟨fun h => (mem_filter.mp h).2,fun h => mem_filter.mpr ⟨h.choose_spec.side,h⟩⟩

theorem pages_plain (I : Finset V) : m.pages I ⊆ ordinary G I := by
  intro b hb
  obtain ⟨W,w⟩ := (m.page_mem).mp hb
  exact mem_sdiff.mpr ⟨w.side,m.contact_ordinary w.row (mem_contact.mpr ⟨w.base,w.packed⟩)⟩

theorem many_pages (h : 2 ≤ (m.pages I).card) : 2 ≤ (m.credits I).card := by
  obtain ⟨a,ha,b,hb,n⟩ := one_lt_card.mp h
  obtain ⟨W,w⟩ := m.page_mem.mp ha
  obtain ⟨Z,z⟩ := m.page_mem.mp hb
  exact (m.page_charge w z n).trans (card_le_card (union_subset (m.page_credit w) (m.page_credit z)))

end Contract

end Tuza.Overlap
