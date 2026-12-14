import Overlap.MixedLeg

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

structure Hub (I b a : Finset V) (x d : V) : Prop where
  sp : m.Sp I b a
  bp : x ∈ b
  ap : x ∈ a
  off : d ∉ I
  mode : Rooted m.rows P I b a (insert d b) x d ∨ m.Virtual I b a x d

variable {m}

theorem from_real (s : m.Sp I b a) (w : Rooted m.rows P I b a W x d) : m.Hub I b a x d := by
  have eq := insert_exclusive (m.sz _ w.page.row) w.page.base w.tip
    (fun h => w.off (side_points s.base h))
  exact ⟨s,w.basePoint,w.spokePoint,w.off,Or.inl (eq ▸ w)⟩

theorem from_extra (v : m.Virtual I b a x d) : m.Hub I b a x d :=
  ⟨v.sp,v.basePoint,v.spokePoint,v.off,Or.inr v⟩

theorem partners (s : m.Sp I b a) (t : m.Sp J c k) (r : Binary m.rows P I J a k X) :
    ∃ x d, m.Hub I b a x d ∧ m.Hub J c k x d := by
  rcases s.kind with sw | sw <;> rcases t.kind with tw | tw
  · obtain ⟨W,w⟩ := m.page_mem.mp sw
    obtain ⟨Z,z⟩ := m.page_mem.mp tw
    obtain ⟨x,d,p,q⟩ := genuine_pair s t r w z
    exact ⟨x,d,from_real s p,from_real t q⟩
  · obtain ⟨W,w⟩ := m.page_mem.mp sw
    obtain ⟨x,d,p,q⟩ := mixed_pair t s r.swap tw w
    exact ⟨x,d,from_real s q,from_extra p⟩
  · obtain ⟨W,w⟩ := m.page_mem.mp tw
    obtain ⟨x,d,p,q⟩ := mixed_pair s t r sw w
    exact ⟨x,d,from_extra p,from_real t q⟩
  exact (no_aux_pair s t r sw tw).elim

theorem Hub.xi (h : m.Hub I b a x d) : x ∈ I := side_points h.sp.base h.bp

theorem Hub.xd (h : m.Hub I b a x d) : x ≠ d := fun eq => h.off (eq ▸ h.xi)

theorem Hub.db (h : m.Hub I b a x d) : d ∉ b := fun mem => h.off (side_points h.sp.base mem)

theorem Hub.face (h : m.Hub I b a x d) : insert d b ∈ triangles G :=
  h.mode.elim (fun p => m.scene.sub p.page.row) (fun v => v.face.1)

theorem Hub.leg (h : m.Hub I b a x d) : ({x,d} : Finset V) ∈ edges (insert d b) :=
  side_pair (mem_insert_of_mem h.bp) (mem_insert_self _ _) h.xd

theorem Hub.tip (h : m.Hub I b a x d) (h' : m.Hub I b k y d') : d = d' := by
  rcases h.mode with p | p <;> rcases h'.mode with q | q
  · have eq := p.unique _ q.page
    have mem : d ∈ insert d' b := eq ▸ mem_insert_self d b
    exact (mem_insert.mp mem).resolve_right h.db
  · have mem := m.page_mem.mpr ⟨_,p.page⟩
    rw [q.extra.1] at mem
    contradiction
  · have mem := m.page_mem.mpr ⟨_,q.page⟩
    rw [p.extra.1] at mem
    contradiction
  exact p.tip_eq q

theorem Hub.root (h : m.Hub I b a x d) (h' : m.Hub I b a y d') : x = y :=
  pin h.sp.base h.sp.side h.sp.diff h.bp h.ap h'.bp h'.ap

theorem Hub.arm (h : m.Hub I b a x d) (h' : m.Hub I b k x d') : k = a :=
  (side_dichotomy (ext_sz _ (m.peak.pk.1 h.sp.owner)) h.sp.base h.sp.side h'.sp.side
    h.sp.diff h.bp h.ap h'.ap).resolve_left h'.sp.diff.symm

theorem Hub.nonadj (h : m.Hub I b a x d) (hi : y ∈ I) (hy : y ∉ b) : ¬ G.Adj y d := by
  have be : b ∈ edges (insert d b) := mem_edges.mpr ⟨subset_insert _ _,(mem_edges.mp h.sp.base).2⟩
  exact exclusive_nonadj m.scene.frame (m.peak.pk.1 h.sp.owner) h.face h.sp.base be hi
    (fun mem => hy ((mem_insert.mp mem).resolve_left (fun eq => h.off (eq ▸ hi))))
    (mem_insert_self _ _) h.off

theorem Hub.other (h : m.Hub I b a x d) : ∃ y ∈ a, y ∈ I ∧ y ∉ b ∧ a = {x,y} := by
  obtain ⟨y,hy,n,eq⟩ := side_other h.sp.side h.ap
  exact ⟨y,hy,side_points h.sp.side hy,fun hb => n (pin h.sp.base h.sp.side h.sp.diff h.bp h.ap hb hy),eq⟩

theorem Hub.only_arm (h : m.Hub I b a x d) (v : m.Virtual J c k x d)
    (r : Binary m.rows P I J a k X) (other : m.Sp I b e) : e = a := by
  rcases h.mode with p | p
  · obtain ⟨f,fi,ft⟩ := h.sp.active_tags p.page (mem_inter.mpr ⟨h.leg,v.guide⟩)
    have ba := m.pages_plain _ (m.page_mem.mpr ⟨_,p.page⟩)
    have n₁ : b ≠ f := fun eq => (mem_sdiff.mp ba).2 (eq.symm ▸ ft)
    have n₂ : a ≠ f := fun eq => (mem_sdiff.mp h.sp.plain).2 (eq.symm ▸ ft)
    have all : edges I = {b,a,f} :=
      (eq_of_subset_of_card_le (insert_subset h.sp.base
        (insert_subset h.sp.side (singleton_subset_iff.mpr fi))) (by
          rw [edges_size (ext_sz _ (m.peak.pk.1 r.left)),card_insert_of_notMem
            (by simp [h.sp.diff,n₁]),card_pair n₂])).symm
    have mem := other.side
    rw [all,mem_insert,mem_insert,mem_singleton] at mem
    exact (mem.resolve_left other.diff.symm).resolve_right (fun eq =>
      (mem_sdiff.mp other.plain).2 (eq.symm ▸ ft))
  exact (no_aux_pair h.sp v.sp r p.extra v.extra).elim

end Contract

end Tuza.Overlap
