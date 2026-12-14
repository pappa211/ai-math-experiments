import Overlap.Modes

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

theorem distinct_sources (r : Binary m.rows P I J a k X) (ei : e ∈ edges I) (fj : f ∈ edges J)
    (eu : e ∈ m.ask U) (fu : f ∈ m.ask T) (hu : U ∈ blocks G) (ht : T ∈ blocks G) :
    U ≠ T := by
  intro eq
  subst T
  obtain ⟨c,_,type⟩ := (m.rules _ hu).requests _ eu
  obtain ⟨b,_,_⟩ := (m.rules _ hu).requests _ fu
  have ne := r.owners_neA m.scene
  have ef : e ≠ f := fun eq => ne (same_owner m.peak.pk.2 r.left r.right ei (eq.symm ▸ fj))
  rcases type with two | ⟨_,only⟩
  · have h := b.held
    rw [(weak_two hu c.single c.zero two c.held).2,opp,mem_insert,mem_singleton] at h
    have d : Disjoint e f := by
      rw [h.resolve_left ef.symm]
      exact disjoint_left.mpr fun _ he hf => (mem_sdiff.mp hf).2 he
    have sep := (single_separation m.peak.cap c.single.1 c.single.2
      (m.peak.pk.1 r.left) (m.peak.pk.1 r.right) ne ei fj (mem_edges.mp (held_sub c.held)).1
      (mem_edges.mp (held_sub b.held)).1).2 d
    obtain ⟨x,hx,hy⟩ := side_meets (m.sz _ r.row) r.xa r.xd
    exact disjoint_left.mp sep (side_points r.first hx) (side_points r.second hy)
  rw [only] at fu
  exact ef (mem_singleton.mp fu).symm

theorem no_aux_pair (s : m.Sp I b a) (t : m.Sp J c k) (r : Binary m.rows P I J a k X)
    (h : m.Extra I b) (l : m.Extra J c) : False := by
  obtain ⟨U,hu,bm,bc,_⟩ := s.source h
  obtain ⟨T,ht,cm,cc,_⟩ := t.source l
  have ne := distinct_sources r s.base t.base bm cm hu ht
  have i : I ∈ ({I,J} : Finset (Finset V)) := by simp
  have j : J ∈ ({I,J} : Finset (Finset V)) := by simp
  have q := Batch.one r.row (r.uses m.peak.pk.2 i j)
  have u := m.source_gain bc r.left s.base i q.pack.1
    (by simpa using (show Linked I X from ⟨a,r.first,r.xa⟩))
  have v := m.source_gain cc r.right t.base j q.pack.1
    (by simpa using (show Linked J X from ⟨k,r.second,r.xd⟩))
  have gain := m.balance q (m.book_one q) (insert_subset hu (singleton_subset_iff.mpr ht))
    (by simp only [forall_mem_insert]; exact ⟨u,by simpa using v⟩)
  rw [binary_clean s t r,card_empty,card_pair ne] at gain
  have hd := insert_subset r.left (singleton_subset_iff.mpr r.right)
  have eq := (m.peak.test (q.liftA m.scene) hd
    (by rw [card_pair (r.owners_neA m.scene),card_singleton]; omega)).2.1
  rw [card_pair (r.owners_neA m.scene),card_singleton] at eq
  omega

theorem Sp.alarm_only (s : m.Sp I b a) (w : Page m.rows P I b W)
    (h : m.danger W ≠ ∅) : tagged G W ⊆ m.danger W := by
  obtain ⟨e,he⟩ := nonempty_of_ne_empty h
  exact fun f hf => card_le_one_iff.mp (s.page_tag w) (m.danger_tag _ he) hf ▸ he

theorem Sp.alarm_avoids (s : m.Sp I b a) (w : Page m.rows P I b W)
    (h : m.danger W ≠ ∅) (u : Critical G P U e) :
    Disjoint (graphEdges G U) (edges W) := by
  apply disjoint_left.mpr
  intro f gu fw
  have d := s.alarm_only w h (mem_inter.mpr ⟨fw,in_tag u.block gu⟩)
  obtain ⟨T,ht,ft,n⟩ := m.alert_info (mem_inter.mp d).2
  have gt := (mem_sdiff.mp ((m.rules T ht).danger ft)).1
  exact n ((tag_unique m.peak.cap u.block ht gu gt) ▸ u.zero)

theorem Sp.active_tags (s : m.Sp I b a) (w : Page m.rows P I b W) (ew : e ∈ tagged G W) :
    ∃ f ∈ edges I, f ∈ tags G := by
  have pos := card_pos.mpr (show (tagged G W).Nonempty from ⟨e,ew⟩)
  obtain ⟨f,hf⟩ := card_pos.mp (pos.trans_le (s.tag_le w).1)
  exact ⟨f,mem_inter.mp hf⟩

end Contract

end Tuza.Overlap
