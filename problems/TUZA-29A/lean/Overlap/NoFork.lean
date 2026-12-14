import Overlap.Fork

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

variable {K l j i o u v : Finset V} {w r : V}
variable {m}
variable (fork : m.Fork I J K b a e c k j l X Y x y d)

include fork

theorem Fork.stars (hu : U ∈ blocks G) (ha : Single G U) :
    Star (taken G {insert d c,insert d j,X,Y} U) := by
  obtain ⟨w,_,wi,wb,_⟩ := fork.p.other
  have no := fork.p.nonadj wi wb
  have wd : w ≠ d := fun e => fork.p.off (e ▸ wi)
  have both : w ∈ U → d ∉ U := fun wu du => no (ha.1.isClique wu du wd)
  refine Or.inr ⟨if d ∈ U then d else w,?_⟩
  intro f hf
  obtain ⟨fu,hs⟩ := mem_inter.mp hf
  have ft := in_tag hu fu
  have side := (graph_iff.mp fu).1
  obtain ⟨v,hv,fv⟩ := support_iff.mp hs
  have wd' : d ∈ f → (if d ∈ U then d else w) ∈ f :=
    fun h => by rw [if_pos (side_points side h)]; exact h
  have ww : w ∈ f → (if d ∈ U then d else w) ∈ f :=
    fun h => by rw [if_neg (both (side_points side h))]; exact h
  simp only [mem_insert,mem_singleton] at hv
  rcases hv with rfl | rfl | rfl | rfl
  · exact wd' (page_new fork.real fv (fun eq =>
      (mem_sdiff.mp (m.pages_plain _ (m.page_mem.mpr ⟨_,fork.real⟩))).2 (eq ▸ ft)))
  · exact wd' (page_new fork.real' fv (fun eq =>
      (mem_sdiff.mp (m.pages_plain _ (m.page_mem.mpr ⟨_,fork.real'⟩))).2 (eq ▸ ft)))
  · exact ww (fork.p.new_point fork.h fork.left wi wb fv ft)
  exact ww (fork.q.new_point fork.g fork.right wi wb fv ft)

theorem Fork.debit :
    Debit G P {I,J,K} {insert d c,insert d j,X,Y} (m.danger (insert d c) ∪ m.danger (insert d j)) := by
  refine m.book fork.batch.1 ?_ (fun _ h => fork.stars h.1)
  intro v hv
  simp only [mem_insert,mem_singleton] at hv
  rcases hv with rfl | rfl | rfl | rfl
  · exact subset_union_left
  · exact subset_union_right
  · rw [binary_clean fork.p.sp fork.h.sp fork.left]; exact empty_subset _
  rw [binary_clean fork.q.sp fork.g.sp fork.right]; exact empty_subset _

theorem Fork.gain (h : m.danger (insert d c) ≠ ∅) (g : m.danger (insert d j) ≠ ∅) :
    ∃ U ∈ blocks G, blockLevel G P U <
      blockLevel G (changed P {I,J,K} {insert d c,insert d j,X,Y}) U := by
  obtain ⟨f,fj,call⟩ := fork.h.sp.remember fork.real h
  obtain ⟨U,hu,_,crit,_⟩ := m.call call
  refine ⟨U,hu,?_⟩
  rw [crit.zero]
  apply crit.gain
  apply unattacked hu fj (mem_inter.mp crit.held).1 m.peak fork.left.right (by simp)
  apply disjoint_left.mpr
  intro u gu sup
  obtain ⟨v,hv,uv⟩ := support_iff.mp sup
  simp only [mem_insert,mem_singleton] at hv
  rcases hv with rfl | rfl | rfl | rfl
  · exact disjoint_left.mp (fork.h.sp.alarm_avoids fork.real h crit) gu uv
  · exact disjoint_left.mp (fork.g.sp.alarm_avoids fork.real' g crit) gu uv
  · exact disjoint_left.mp (m.away crit.single fork.left.right fj (held_sub crit.held)
      fork.left.row ⟨k,fork.left.second,fork.left.xd⟩) gu uv
  obtain ⟨w,_,wi,wb,_⟩ := fork.p.other
  have wu := side_points (graph_iff.mp gu).1 (fork.q.new_point fork.g fork.right wi wb uv (in_tag hu gu))
  obtain ⟨v,vf,n,miss⟩ := fork.p.far fork.h fork.left fork.real wi wb fj (m.call_tag call).1
  exact miss (crit.single.1.isClique (side_points (held_sub crit.held) vf) wu n)

theorem Fork.impossible : False := by
  obtain ⟨q,more⟩ := fork.batch
  have le := m.improve q fork.debit fork.deletions more
  have up := card_union_le (m.danger (insert d c)) (m.danger (insert d j))
  have a' := fork.h.sp.alarm_le fork.real
  have b' := fork.g.sp.alarm_le fork.real'
  have h : m.danger (insert d c) ≠ ∅ := fun h => by rw [h,empty_union] at le; omega
  have g : m.danger (insert d j) ≠ ∅ := fun h => by rw [h,union_empty] at le; omega
  obtain ⟨U,hu,gain⟩ := fork.gain h g
  have big := m.recover q fork.debit fork.deletions more hu gain
  omega

omit fork

theorem one_arm (p : m.Hub I b a x d) (q : m.Hub I b e y d')
    (h : m.Hub J c k x d) (g : m.Hub K j l y d')
    (row : Binary m.rows P I J a k X) (next : Binary m.rows P I K e l Y) : a = e := by
  have eq := p.tip q
  subst d'
  by_contra n
  exact Fork.impossible ⟨p,q,h,g,row,next,n⟩

end Contract

end Tuza.Overlap
