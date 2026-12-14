import Overlap.Genuine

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

theorem mixed_no_gain (s : m.Sp I b a) (t : m.Sp J c k) (r : Binary m.rows P I J a k X)
    (w : Page m.rows P J c W) (hu : U ∈ blocks G) (bu : b ∈ m.ask U) :
    blockLevel G (changed P {I,J} {W,X}) U = 0 := by
  have crit := ((m.rules U hu).requests _ bu).1
  have i : I ∈ ({I,J} : Finset (Finset V)) := by simp
  have j : J ∈ ({I,J} : Finset (Finset V)) := by simp
  have sep : ∀ v ∈ ({X} : Finset (Finset V)), Disjoint (edges W) (edges v) :=
    by simpa using w.avoidsA m.scene r.row r.outside r.second r.xd t.diff
  have q := (Batch.one r.row (r.uses m.peak.pk.2 i j)).append w.row (w.uses m.peak.pk.2 j) sep
  have hd := insert_subset r.left (singleton_subset_iff.mpr r.right)
  have same : ({W,X} : Finset (Finset V)).card = ({I,J} : Finset (Finset V)).card := by
    rw [append_card (m.sz _ w.row) sep,card_singleton,card_pair (r.owners_neA m.scene)]
  have cost := m.book_two q r.right ⟨c,w.side,w.base⟩ ⟨k,r.second,r.xd⟩
  rw [binary_clean s t r,union_empty] at cost
  by_contra nz
  have gain : blockLevel G P U < blockLevel G (changed P {I,J} {W,X}) U := by
    rw [crit.zero]; omega
  have lt : rankScore G P < rankScore G (changed P {I,J} {W,X}) := by
    by_cases nil : m.danger W = ∅
    · have le := m.balance1 q cost hu gain
      rw [nil,card_empty] at le
      omega
    obtain ⟨e,ej,call⟩ := t.remember w nil
    obtain ⟨T,ht,et,c',_⟩ := m.call call
    have ne := distinct_sources r s.base ej bu et hu ht
    have gain' := m.source_gain c' r.right ej j q.pack.1 (by
      intro v hv
      rcases mem_insert.mp hv with rfl | hv
      · exact ⟨c,w.side,w.base⟩
      rw [mem_singleton.mp hv]
      exact ⟨k,r.second,r.xd⟩)
    have le := m.balance q cost (insert_subset hu (singleton_subset_iff.mpr ht))
      (by simp only [forall_mem_insert]; exact ⟨gain,by simpa using gain'⟩)
    rw [card_pair ne] at le
    have one := t.alarm_le w
    omega
  have eq := (m.peak.test (q.liftA m.scene) hd (by omega)).2.1
  omega

theorem force_tag (s : m.Sp I b a) (t : m.Sp J c k) (r : Binary m.rows P I J a k X)
    (w : Page m.rows P J c W) (hu : U ∈ blocks G) (bu : b ∈ m.ask U)
    (star : OnStar U x ((taken G P U).erase b)) :
    ∃ f ∈ edges W, f ∈ graphEdges G U ∧ x ∉ f ∧ f ∉ support P := by
  have crit := ((m.rules U hu).requests _ bu).1
  have non : ∀ f ∈ edges W, f ∈ graphEdges G U → f ∉ support P :=
    fun _ fw fu fp => m.contact_ordinary w.row (mem_contact.mpr ⟨fw,fp⟩) (in_tag hu fu)
  have no := m.away crit.single r.left s.base (held_sub crit.held) r.row ⟨a,r.first,r.xa⟩
  have zero := mixed_no_gain s t r w hu bu
  by_contra n
  refine (Nat.ne_of_gt ?_) zero
  change 1 ≤ blockLevel G (changed P {I,J} {W,X}) U
  apply single_good hu crit.single.1 (x := x)
  refine ⟨star.1,?_⟩
  intro e he eu
  obtain ⟨gu,sup⟩ := mem_inter.mp he
  obtain ⟨v,hv,ev⟩ := support_iff.mp sup
  rcases mem_union.mp hv with hv | hv
  · rcases mem_insert.mp hv with rfl | hv
    · exact by_contra fun miss => n ⟨e,ev,gu,miss,non _ ev gu⟩
    rw [mem_singleton.mp hv] at ev
    exact (disjoint_left.mp no gu ev).elim
  obtain ⟨hp,hn⟩ := mem_sdiff.mp hv
  have eb : e ≠ b := by
    rintro rfl
    exact hn (mem_insert.mpr (Or.inl (same_owner m.peak.pk.2 hp s.owner ev s.base)))
  exact star.2 e (mem_erase.mpr ⟨eb,mem_inter.mpr ⟨gu,support_iff.mpr ⟨v,hp,ev⟩⟩⟩) eu

theorem mixed_three (s : m.Sp I b a) (t : m.Sp J c k) (r : Binary m.rows P I J a k X)
    (w : Page m.rows P J c W) (hu : U ∈ blocks G) (bu : b ∈ m.ask U) :
    (taken G P U).card = 3 ∧ m.ask U = {b} := by
  obtain ⟨crit,_,kind⟩ := (m.rules U hu).requests _ bu
  apply kind.resolve_left
  intro two
  have eq := (weak_two hu crit.single crit.zero two crit.held).2
  have other := opp_edge crit.single.1.card_eq (held_sub crit.held)
  have st : ∀ x ∈ U \ b, OnStar U x ((taken G P U).erase b) := by
    intro x hx
    refine ⟨(mem_sdiff.mp hx).1,?_⟩
    intro e he _
    obtain ⟨ne,he⟩ := mem_erase.mp he
    rw [eq,opp,mem_insert,mem_singleton] at he
    rwa [he.resolve_left ne]
  obtain ⟨x,hx⟩ := card_pos.mp (show 0 < (U \ b).card by rw [(mem_edges.mp other).2]; decide)
  obtain ⟨f,fw,fu,_,free⟩ := force_tag s t r w hu bu (st x hx)
  have meet : ¬ Disjoint (U \ b) f := by
    intro dis
    have eq' := (opp_other crit.single.1.card_eq other (graph_iff.mp fu).1 dis).trans
      (opp_other crit.single.1.card_eq other (held_sub crit.held)
        (disjoint_left.mpr fun _ h k => (mem_sdiff.mp h).2 k)).symm
    exact free (eq'.symm ▸ support_iff.mpr ⟨I,r.left,s.base⟩)
  obtain ⟨y,hy,yf⟩ := not_disjoint_iff.mp meet
  obtain ⟨g,gw,gu,miss,_⟩ := force_tag s t r w hu bu (st y hy)
  have same := (block_iff.mp hu).1.one_tag (m.sub w.row) fw gw
    (mem_edges.mp (graph_iff.mp fu).1).1 (mem_edges.mp (graph_iff.mp gu).1).1
  exact miss (same ▸ yf)

end Contract

end Tuza.Overlap
