import Overlap.Sources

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

variable {m}

theorem three_debit (s : m.Sp I b a) (t : m.Sp J c k) (r : Binary m.rows P I J a k X)
    (_w : Page m.rows P I b W) (z : Page m.rows P J c Z)
    (q : Batch m.rows P D R) (form : ∀ v ∈ R, v = W ∨ v = Z ∨ v = X) :
    Debit G P D R (tagged G W ∪ m.danger Z) := by
  intro U drop
  rcases m.trouble q drop with ⟨v,hv,e,ev,eu⟩ | ⟨single,no⟩
  · refine ⟨e,?_,eu⟩
    rcases form v hv with rfl | rfl | rfl
    · exact mem_union_left _ (m.danger_tag _ ev)
    · exact mem_union_right _ ev
    rw [binary_clean s t r] at ev
    contradiction
  by_contra n
  apply no
  apply m.attached_star single r.right q.pack.1
  intro v hv e ev eu
  rcases form v hv with rfl | rfl | rfl
  · exact (n ⟨e,mem_union_left _ (mem_inter.mpr ⟨ev,in_tag drop.1 eu⟩),eu⟩).elim
  · exact ⟨c,z.side,z.base⟩
  exact ⟨k,r.second,r.xd⟩

theorem must_meet (s : m.Sp I b a) (t : m.Sp J c k) (r : Binary m.rows P I J a k X)
    (w : Page m.rows P I b W) (z : Page m.rows P J c Z) :
    ¬ Disjoint (edges W) (edges Z) := by
  intro dis
  have i : I ∈ ({I,J} : Finset (Finset V)) := by simp
  have j : J ∈ ({I,J} : Finset (Finset V)) := by simp
  have sep : ∀ v ∈ ({X} : Finset (Finset V)), Disjoint (edges Z) (edges v) :=
    by simpa using z.avoidsA m.scene r.row r.outside r.second r.xd t.diff
  have sep' : ∀ v ∈ ({Z,X} : Finset (Finset V)), Disjoint (edges W) (edges v) := by
    simp [dis,w.avoidsA m.scene r.row r.outside r.first r.xa s.diff]
  have q := ((Batch.one r.row (r.uses m.peak.pk.2 i j)).append z.row
    (z.uses m.peak.pk.2 j) sep).append w.row (w.uses m.peak.pk.2 i) sep'
  have hd := insert_subset r.left (singleton_subset_iff.mpr r.right)
  have more : ({I,J} : Finset (Finset V)).card < ({W,Z,X} : Finset (Finset V)).card := by
    rw [append_card (m.sz _ w.row) sep',append_card (m.sz _ z.row) sep,
      card_singleton,card_pair (r.owners_neA m.scene)]
    decide
  have debit := three_debit s t r w z q (by simp)
  have bound := m.improve q debit hd more
  have le := card_union_le (tagged G W) (m.danger Z)
  have small := s.page_tag w
  have small' := t.alarm_le z
  have ze : m.danger Z ≠ ∅ := fun h => by have hh := congrArg Finset.card h; rw [card_empty] at hh; omega
  have rev := three_debit t s r.swap z w q (by
    intro v hv
    simp only [mem_insert,mem_singleton] at hv
    tauto)
  have we : m.danger W ≠ ∅ := by
    intro h
    have a := m.improve q rev hd more
    rw [h,union_empty] at a
    have hle := t.page_tag z
    omega
  obtain ⟨e,ei,h⟩ := s.remember w we
  obtain ⟨U,hu,_,crit,_⟩ := m.call h
  have gain : blockLevel G P U < blockLevel G (changed P {I,J} {W,Z,X}) U := by
    rw [crit.zero]
    apply crit.gain
    apply unattacked hu ei (mem_inter.mp crit.held).1 m.peak r.left i
    apply disjoint_left.mpr
    intro f fu hr
    obtain ⟨v,hv,fv⟩ := support_iff.mp hr
    rcases mem_insert.mp hv with rfl | hv
    · exact disjoint_left.mp (s.alarm_avoids w we crit) fu fv
    rcases mem_insert.mp hv with rfl | hv
    · exact disjoint_left.mp (t.alarm_avoids z ze crit) fu fv
    rw [mem_singleton.mp hv] at fv
    exact disjoint_left.mp (m.away crit.single r.left ei (held_sub crit.held)
      r.row ⟨a,r.first,r.xa⟩) fu fv
  have save := m.recover q debit hd more hu gain
  omega

theorem genuine_pair (s : m.Sp I b a) (t : m.Sp J c k) (r : Binary m.rows P I J a k X)
    (p : Page m.rows P I b W) (q : Page m.rows P J c Z) :
    ∃ x d, Rooted m.rows P I b a W x d ∧ Rooted m.rows P J c k Z x d := by
  have ne := r.owners_neA m.scene
  have meet := must_meet s t r p q
  have u : ∀ W', Page m.rows P I b W' → W = W' :=
    fun _ h => p.unique_againstA q m.scene ne h meet (must_meet s t r h q)
  have v : ∀ Z', Page m.rows P J c Z' → Z = Z' :=
    fun _ h => q.unique_againstA p m.scene ne.symm h (must_meet t s r.swap q p)
      (must_meet t s r.swap h p)
  obtain ⟨e,hw,hz⟩ := not_disjoint_iff.mp meet
  have he := p.common_free q m.peak.pk.2 ne hw hz
  obtain ⟨x,hxa,hxk⟩ := side_meets (m.sz _ r.row) r.xa r.xd
  have hxi := side_points r.first hxa
  have hxj := side_points r.second hxk
  obtain ⟨hxb,hxe⟩ := p.shared_pointA q m.scene ne hxi hxj hw hz
  obtain ⟨hxc,_⟩ := q.shared_pointA p m.scene ne.symm hxj hxi hz hw
  obtain ⟨d,hd,n,eq⟩ := side_other hw hxe
  have hi : d ∉ I := fun hi => he (support_iff.mpr ⟨I,p.owner,eq.symm ▸ side_pair hxi hi n⟩)
  have hj : d ∉ J := fun hj => he (support_iff.mpr ⟨J,q.owner,eq.symm ▸ side_pair hxj hj n⟩)
  exact ⟨x,d,⟨p,r.first,s.diff,hxb,hxa,side_points hw hd,hi,u⟩,
    ⟨q,r.second,t.diff,hxc,hxk,side_points hz hd,hj,v⟩⟩

end Contract

end Tuza.Overlap
