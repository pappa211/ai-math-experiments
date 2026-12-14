import Overlap.Intersections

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

structure Fork (I J K b a e c k j l X Y : Finset V) (x y d : V) : Prop where
  p : m.Hub I b a x d
  q : m.Hub I b e y d
  h : m.Hub J c k x d
  g : m.Hub K j l y d
  left : Binary m.rows P I J a k X
  right : Binary m.rows P I K e l Y
  ne : a ≠ e

variable {m}

theorem Hub.third (p : m.Hub I b a x d) (s : m.Hub J c k x d)
    (r : Binary m.rows P I J a k X) (wi : w ∈ I) (wb : w ∉ b) :
    w ∈ X ∧ w ∉ J := by
  have wa : w ∈ a := by
    have mem : w ∈ b ∪ a := by rw [two_sides (ext_sz _ (m.peak.pk.1 r.left)) p.sp.base r.first p.sp.diff]; exact wi
    exact (mem_union.mp mem).resolve_left wb
  exact ⟨side_points r.xa wa,fun wj => wb ((owners_point m.peak.pk.2 r.left r.right
    (r.owners_neA m.scene) p.xi s.xi wi wj) ▸ p.bp)⟩

theorem Hub.new_point (p : m.Hub I b a x d) (s : m.Hub J c k x d)
    (r : Binary m.rows P I J a k X) (wi : w ∈ I) (wb : w ∉ b)
    (fx : f ∈ edges X) (ft : f ∈ tags G) : w ∈ f := by
  have fk : f ≠ k := fun eq => (mem_sdiff.mp s.sp.plain).2 (eq ▸ ft)
  obtain ⟨wx,wj⟩ := p.third s r wi wb
  have mem : w ∈ f ∪ k := by rw [two_sides (m.sz _ r.row) fx r.xd fk]; exact wx
  exact (mem_union.mp mem).resolve_right (fun h => wj (side_points r.second h))

theorem Hub.far (p : m.Hub I b a x d) (s : m.Hub J c k x d)
    (r : Binary m.rows P I J a k X) (z : Page m.rows P J c (insert d c))
    (wi : w ∈ I) (wb : w ∉ b) (fj : f ∈ edges J) (ft : f ∈ tags G) :
    ∃ v ∈ f, v ≠ w ∧ ¬ G.Adj v w := by
  obtain ⟨v,vc,n,_⟩ := side_other z.side s.bp
  have vj := side_points z.side vc
  have vk : v ∉ k := fun h => n (pin s.sp.base s.sp.side s.sp.diff s.bp s.ap vc h)
  have fk : f ≠ k := fun eq => (mem_sdiff.mp s.sp.plain).2 (eq ▸ ft)
  have vf : v ∈ f := by
    have mem : v ∈ f ∪ k := by rw [two_sides (ext_sz _ (m.peak.pk.1 r.right)) fj r.second fk]; exact vj
    exact (mem_union.mp mem).resolve_right vk
  obtain ⟨wx,wj⟩ := p.third s r wi wb
  have vx : v ∉ X := by
    intro mem
    apply vk
    rw [← shared_side (ext_sz _ (m.peak.pk.1 r.right)) (m.sz _ r.row)
      (fun eq => r.outside (eq ▸ r.right)) r.second r.xd]
    exact mem_inter.mpr ⟨vj,mem⟩
  exact ⟨v,vf,fun eq => wj (eq ▸ vj),exclusive_nonadj m.scene.frame
    (m.peak.pk.1 r.right) (m.scene.sub r.row) r.second r.xd vj vx wx wj⟩

variable (fork : m.Fork I J K b a e c k j l X Y x y d)

theorem Fork.rev (fork : m.Fork I J K b a e c k j l X Y x y d) :
    m.Fork I K J b e a j l c k Y X y x d := ⟨fork.q,fork.p,fork.g,fork.h,fork.right,fork.left,fork.ne.symm⟩

include fork

theorem Fork.real : Page m.rows P J c (insert d c) :=
  (fork.h.mode.resolve_right (fun v => fork.ne (fork.p.only_arm v fork.left fork.q.sp).symm)).page

theorem Fork.real' : Page m.rows P K j (insert d j) :=
  (fork.g.mode.resolve_right (fun v => fork.ne (fork.q.only_arm v fork.right fork.p.sp))).page

theorem Fork.jk : J ≠ K := fork.p.partner_ne fork.q fork.ne fork.h fork.g fork.left

theorem Fork.deletions : ({I,J,K} : Finset (Finset V)) ⊆ P :=
  insert_subset fork.left.left (insert_subset fork.left.right (singleton_subset_iff.mpr fork.right.right))

theorem Fork.batch : Batch m.rows P {I,J,K} {insert d c,insert d j,X,Y} ∧
    ({I,J,K} : Finset (Finset V)).card <
      ({insert d c,insert d j,X,Y} : Finset (Finset V)).card := by
  have hi : I ∈ ({I,J,K} : Finset (Finset V)) := by simp
  have hj : J ∈ ({I,J,K} : Finset (Finset V)) := by simp
  have hk : K ∈ ({I,J,K} : Finset (Finset V)) := by simp
  have s1 : ∀ v ∈ ({Y} : Finset (Finset V)), Disjoint (edges X) (edges v) :=
    by simpa using binary_apart fork.left fork.right fork.ne
  have s2 : ∀ v ∈ ({X,Y} : Finset (Finset V)), Disjoint (edges (insert d j)) (edges v) := by
    have ax := across fork.p fork.left fork.real' (fork.right.owners_neA m.scene).symm fork.jk.symm
    have ay := fork.real'.avoidsA m.scene fork.right.row fork.right.outside fork.right.second fork.right.xd fork.g.sp.diff
    simp [ax,ay]
  have s3 : ∀ v ∈ ({insert d j,X,Y} : Finset (Finset V)), Disjoint (edges (insert d c)) (edges v) := by
    have ay := across fork.q fork.right fork.real (fork.left.owners_neA m.scene).symm fork.jk
    have ax := fork.real.avoidsA m.scene fork.left.row fork.left.outside fork.left.second fork.left.xd fork.h.sp.diff
    have az := pages_apart fork.p fork.q fork.ne fork.h fork.g fork.left fork.right fork.real
    simp [ax,ay,az]
  have q := (Batch.one fork.right.row (fork.right.uses m.peak.pk.2 hi hk)).append
    fork.left.row (fork.left.uses m.peak.pk.2 hi hj) s1
  have q' := q.append fork.real'.row (fork.real'.uses m.peak.pk.2 hk) s2
  refine ⟨q'.append fork.real.row (fork.real.uses m.peak.pk.2 hj) s3,?_⟩
  rw [append_card (m.sz _ fork.real.row) s3,append_card (m.sz _ fork.real'.row) s2,
    append_card (m.sz _ fork.left.row) s1,card_singleton]
  have le := card_insert_le I ({J,K} : Finset (Finset V))
  rw [card_pair fork.jk] at le
  omega

end Contract

end Tuza.Overlap
