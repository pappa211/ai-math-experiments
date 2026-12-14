import Overlap.Losses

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

def Linked (I X : Finset V) : Prop := ∃ a ∈ edges I, a ∈ edges X

theorem away (ha : Single G U) (hi : I ∈ P) (ei : e ∈ edges I) (eu : e ∈ edges U)
    (hx : X ∈ m.rows) (join : Linked I X) : Disjoint (graphEdges G U) (edges X) := by
  apply disjoint_left.mpr
  intro f gu fx
  obtain ⟨a,ai,ax⟩ := join
  have sep := single_separation m.peak.cap ha.1 ha.2 (m.peak.pk.1 hi) (m.sub hx)
    (fun eq => (m.info hx).2.1 (eq ▸ hi)) ei fx (mem_edges.mp eu).1
    (mem_edges.mp (graph_iff.mp gu).1).1
  exact disjoint_left.mp sep.1 ai ax

theorem source_gain (c : Critical G P U e) (hi : I ∈ P) (ei : e ∈ edges I) (del : I ∈ D)
    (r : R ⊆ m.rows) (attached : ∀ t ∈ R, Linked I t) :
    blockLevel G P U < blockLevel G (changed P D R) U := by
  rw [c.zero]
  apply c.gain
  apply unattacked c.block ei (mem_inter.mp c.held).1 m.peak hi del
  apply disjoint_left.mpr
  intro f gu sup
  obtain ⟨t,ht,ft⟩ := support_iff.mp sup
  exact disjoint_left.mp (m.away c.single hi ei (held_sub c.held) (r ht) (attached _ ht)) gu ft

theorem point (ha : Single G U) (hi : I ∈ P) (hx : X ∈ m.rows)
    (join : Linked I X) (ex : e ∈ edges X) (eu : e ∈ graphEdges G U) :
    ∃ x ∈ I, x ∈ e ∧ ∀ y ∈ I, y ∈ U → y = x := by
  obtain ⟨a,ai,ax⟩ := join
  obtain ⟨x,xe,xa⟩ := side_meets (m.sz _ hx) ex ax
  have xi := side_points ai xa
  have xu := side_points (graph_iff.mp eu).1 xe
  refine ⟨x,xi,xe,?_⟩
  intro y yi yu
  by_contra n
  exact disjoint_left.mp (m.away ha hi (side_pair yi xi n) (side_pair yu xu n) hx ⟨a,ai,ax⟩) eu ex

theorem attached_star (ha : Single G U) (hi : I ∈ P) (r : R ⊆ m.rows)
    (attached : ∀ t ∈ R, ∀ e ∈ edges t, e ∈ graphEdges G U → Linked I t) :
    Star (taken G R U) := by
  by_cases nil : taken G R U = ∅
  · exact Or.inl nil
  have each : ∀ e ∈ taken G R U, ∃ x ∈ I, x ∈ e ∧ ∀ y ∈ I, y ∈ U → y = x := by
    intro e he
    obtain ⟨eu,h⟩ := mem_inter.mp he
    obtain ⟨t,ht,et⟩ := support_iff.mp h
    exact m.point ha hi (r ht) (attached _ ht _ et eu) et eu
  obtain ⟨e,he⟩ := nonempty_of_ne_empty nil
  obtain ⟨x,xi,xe,un⟩ := each _ he
  refine Or.inr ⟨x,?_⟩
  intro f hf
  obtain ⟨y,yi,yf,_⟩ := each _ hf
  exact (un _ yi (side_points (held_sub hf) yf)) ▸ yf

theorem one_star (hu : U ∈ blocks G) (hx : X ∈ m.rows) : Star (taken G {X} U) := by
  apply small_star held_sub
  apply card_le_one_iff.mpr
  intro e f he hf
  obtain ⟨_,h,ex⟩ := support_iff.mp (mem_inter.mp he).2
  obtain ⟨_,k,fx⟩ := support_iff.mp (mem_inter.mp hf).2
  rw [mem_singleton.mp h] at ex
  rw [mem_singleton.mp k] at fx
  exact (block_iff.mp hu).1.one_tag (m.sub hx) ex fx (mem_edges.mp (held_sub he)).1
    (mem_edges.mp (held_sub hf)).1

theorem book_one (q : Batch m.rows P D {X}) : Debit G P D {X} (m.danger X) := by
  apply m.book q
  · exact fun _ h => by rw [mem_singleton.mp h]
  exact fun _ h _ => m.one_star h.1 (q.pack.1 (mem_singleton_self _))

theorem book_two (q : Batch m.rows P D {W,X}) (hi : I ∈ P)
    (a : Linked I W) (b : Linked I X) : Debit G P D {W,X} (m.danger W ∪ m.danger X) := by
  apply m.book q
  · intro t ht
    rcases mem_insert.mp ht with rfl | ht
    · exact subset_union_left
    rw [mem_singleton.mp ht]
    exact subset_union_right
  intro U _ ha
  apply m.attached_star ha hi q.pack.1
  intro t ht _ _ _
  rcases mem_insert.mp ht with rfl | ht
  · exact a
  rwa [mem_singleton.mp ht]

theorem zero_charge (hx : X ∈ m.rows) (no : contact P X = ∅) : 2 ≤ (m.danger X).card := by
  have u : Uses P ∅ X := by
    intro I hi a ax ai
    have mem := mem_contact.mpr ⟨ax,support_iff.mpr ⟨I,hi,ai⟩⟩
    rw [no] at mem
    exact (notMem_empty _ mem).elim
  have q := Batch.one hx u
  exact m.improve q (m.book_one q) (empty_subset _) (by simp)

theorem page_charge (w : Page m.rows P I b W) (z : Page m.rows P I c Z)
    (n : b ≠ c) : 2 ≤ (m.danger W ∪ m.danger Z).card := by
  have d := w.avoidsA m.scene z.row z.outside z.side z.base n
  have sep : ∀ t ∈ ({Z} : Finset (Finset V)), Disjoint (edges W) (edges t) := by simpa using d
  have b := Batch.one z.row (z.uses m.peak.pk.2 (mem_singleton_self _))
  have q := b.append w.row (w.uses m.peak.pk.2 (mem_singleton_self _)) sep
  exact m.improve q (m.book_two q w.owner ⟨_,w.side,w.base⟩ ⟨_,z.side,z.base⟩)
    (singleton_subset_iff.mpr w.owner) (by rw [append_card (m.sz _ w.row) sep]; simp)

theorem requested_page (w : Page m.rows P I b W) (h : e ∈ m.demand I) :
    1 ≤ (m.danger W).card := by
  obtain ⟨ei,call⟩ := mem_inter.mp h
  obtain ⟨U,hu,_,crit,_⟩ := m.call call
  have q := Batch.one w.row (w.uses m.peak.pk.2 (mem_singleton_self _))
  have gain := m.source_gain crit w.owner ei (mem_singleton_self _) q.pack.1
    (by simpa using (show Linked I W from ⟨_,w.side,w.base⟩))
  have le := m.balance1 q (m.book_one q) hu gain
  by_contra! lt
  have eq := (m.peak.test (q.liftA m.scene) (singleton_subset_iff.mpr w.owner)
    (by rw [card_singleton,card_singleton]; omega)).2.1
  simp only [card_singleton] at eq
  omega

theorem page_tags (w : Page m.rows P I b W)
    (cheap : (m.danger W).card ≤ (m.demand I).card) : (tagged G W).card ≤ (tagged G I).card := by
  have q := Batch.one w.row (w.uses m.peak.pk.2 (mem_singleton_self _))
  have keep : rankScore G P ≤ rankScore G (changed P {I} {W}) := by
    by_cases n : m.demand I = ∅
    · rw [n,card_empty] at cheap
      have le := m.balance0 q (m.book_one q)
      omega
    obtain ⟨e,he⟩ := nonempty_of_ne_empty n
    obtain ⟨ei,call⟩ := mem_inter.mp he
    obtain ⟨U,hu,_,crit,_⟩ := m.call call
    have gain := m.source_gain crit w.owner ei (mem_singleton_self _) q.pack.1
      (by simpa using (show Linked I W from ⟨_,w.side,w.base⟩))
    have le := m.balance1 q (m.book_one q) hu gain
    have count := m.demand_le w.owner
    omega
  have last := (m.peak.test (q.liftA m.scene) (singleton_subset_iff.mpr w.owner)
    (by simpa only [card_singleton] using Nat.add_le_add_left keep 1)).2.2 (by simp)
  have pk : Packing (exposedRows G) (changed P {I} {W}) :=
    ((q.liftA m.scene).realize ext_sz m.peak.pk).1
  rw [tag_score m.peak.cap pk,tag_score m.peak.cap m.peak.pk,changed,singleton_union,
    sdiff_singleton_eq_erase,sum_insert (by simp [w.outside]),
    ← add_sum_erase P (fun I => (tagged G I).card) w.owner] at last
  exact Nat.le_of_add_le_add_right last

end Contract

end Tuza.Overlap
