import Overlap.Credits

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

def Live (I : Finset V) : Prop :=
  (0 < (m.pages I).card ∧ (m.credits I).card ≤ (m.demand I).card) ∨
  ((m.pages I).card = 0 ∧ 0 < (m.demand I).card ∧ (m.credits I).card = 0)

def Extra (I b : Finset V) : Prop := m.pages I = ∅ ∧ b ∈ m.demand I

structure Sp (I b a : Finset V) : Prop where
  owner : I ∈ P
  live : m.Live I
  plain : a ∈ ordinary G I
  other : a ∉ m.pages I
  kind : b ∈ m.pages I ∨ m.Extra I b

variable {m}

theorem Live.small (h : m.Live I) (hi : I ∈ P) : (m.pages I).card ≤ 1 := by
  have le := m.demand_le hi
  by_contra! lt
  have big := m.many_pages (I := I) (by omega)
  unfold Live at h
  omega

theorem Live.cheap (h : m.Live I) : (m.credits I).card ≤ (m.demand I).card := by
  unfold Live at h
  omega

theorem Sp.base (s : m.Sp I b a) : b ∈ edges I := by
  rcases s.kind with p | p
  · exact (mem_sdiff.mp (m.pages_plain _ p)).1
  exact (mem_inter.mp p.2).1

theorem Sp.side (s : m.Sp I b a) : a ∈ edges I := (mem_sdiff.mp s.plain).1

theorem Sp.diff (s : m.Sp I b a) : b ≠ a := by
  intro eq
  subst b
  rcases s.kind with p | p
  · exact s.other p
  exact (mem_sdiff.mp s.plain).2 (m.call_tag (mem_inter.mp p.2).2).1

theorem Sp.base_eq (s : m.Sp I b a) (t : m.Sp I c k) : b = c := by
  rcases s.kind with p | p <;> rcases t.kind with q | q
  · exact card_le_one_iff.mp (s.live.small s.owner) p q
  · rw [q.1] at p
    contradiction
  · rw [p.1] at q
    contradiction
  exact card_le_one_iff.mp (m.demand_le s.owner) p.2 q.2

theorem Sp.same_owner (s : m.Sp I b a) (t : m.Sp J c a) : I = J :=
  Tuza.Overlap.same_owner m.peak.pk.2 s.owner t.owner s.side t.side

theorem Sp.source (_s : m.Sp I b a) (h : m.Extra I b) :
    ∃ U ∈ blocks G, b ∈ m.ask U ∧ Critical G P U b ∧
      ((taken G P U).card = 2 ∨ ((taken G P U).card = 3 ∧ m.ask U = {b})) := by
  obtain ⟨U,hu,mh,c,_,r⟩ := m.call (mem_inter.mp h.2).2
  exact ⟨U,hu,mh,c,r⟩

theorem Sp.tag_le (s : m.Sp I b a) (w : Page m.rows P I b W) :
    (tagged G W).card ≤ (tagged G I).card ∧ (tagged G I).card ≤ 1 := by
  have hs : ({b,a} : Finset (Finset V)) ⊆ ordinary G I :=
    insert_subset (m.pages_plain _ (m.page_mem.mpr ⟨W,w⟩)) (singleton_subset_iff.mpr s.plain)
  have le := card_le_card hs
  rw [card_pair s.diff] at le
  have sz := m.ocard s.owner
  exact ⟨m.page_tags w ((card_le_card (m.page_credit w)).trans s.live.cheap),by omega⟩

theorem Sp.page_tag (s : m.Sp I b a) (w : Page m.rows P I b W) : (tagged G W).card ≤ 1 :=
  (s.tag_le w).1.trans (s.tag_le w).2

theorem Sp.alarm_le (s : m.Sp I b a) (w : Page m.rows P I b W) : (m.danger W).card ≤ 1 :=
  (card_le_card (m.danger_tag W)).trans (s.page_tag w)

theorem Sp.remember (s : m.Sp I b a) (w : Page m.rows P I b W) (n : m.danger W ≠ ∅) :
    ∃ e ∈ edges I, e ∈ m.calls := by
  have pos := card_pos.mpr (nonempty_of_ne_empty n)
  obtain ⟨e,he⟩ := card_pos.mp (pos.trans_le ((card_le_card (m.page_credit w)).trans s.live.cheap))
  exact ⟨e,mem_inter.mp he⟩

theorem Sp.no_charge (s : m.Sp I b a) (hx : X ∈ m.invoices I)
    (many : 2 ≤ (contact P X).card) : m.danger X = ∅ := by
  by_contra n
  have hc := m.row_credit hx
  obtain ⟨e,he⟩ := nonempty_of_ne_empty n
  have pos := card_pos.mpr (show (m.credits I).Nonempty from ⟨e,hc he⟩)
  have need := pos.trans_le s.live.cheap
  obtain ⟨f,hf⟩ := card_pos.mp need
  rcases s.kind with h | h
  · obtain ⟨W,w⟩ := m.page_mem.mp h
    obtain ⟨a,ha⟩ := card_pos.mp (m.requested_page w hf)
    have eq := card_le_one_iff.mp (s.live.cheap.trans (m.demand_le s.owner)) (hc he)
      (m.page_credit w ha)
    have same := m.danger_unique (mem_filter.mp hx).1 w.row he (eq.symm ▸ ha)
    rw [same,w.single_contact,card_singleton] at many
    omega
  · have live := s.live
    unfold Live at live
    rw [h.1,card_empty] at live
    omega

theorem binary_clean (s : m.Sp I b a) (t : m.Sp J c k)
    (r : Binary m.rows P I J a k X) : m.danger X = ∅ := by
  have h : ({a,k} : Finset (Finset V)) ⊆ contact P X :=
    insert_subset (mem_contact.mpr ⟨r.xa,support_iff.mpr ⟨_,r.left,r.first⟩⟩)
      (singleton_subset_iff.mpr (mem_contact.mpr ⟨r.xd,support_iff.mpr ⟨_,r.right,r.second⟩⟩))
  have le := card_le_card h
  rw [card_pair r.diff] at le
  have n : contact P X ≠ ∅ := fun e => by rw [e,card_empty] at le; omega
  obtain ⟨hi,f,fi,fx⟩ := sent n
  rcases r.only _ fx (support_iff.mpr ⟨_,hi,fi⟩) with rfl | rfl
  · exact s.no_charge (mem_filter.mpr ⟨r.row,n,same_owner m.peak.pk.2 hi r.left fi r.first⟩) le
  exact t.no_charge (mem_filter.mpr ⟨r.row,n,same_owner m.peak.pk.2 hi r.right fi r.second⟩) le

end Contract

end Tuza.Overlap
