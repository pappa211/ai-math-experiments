import Overlap.Hubs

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
variable {K l j i o u v : Finset V} {w r : V}

theorem binary_apart (p : Binary m.rows P I J a k X) (q : Binary m.rows P I K e l Y)
    (ne : a ≠ e) : Disjoint (edges X) (edges Y) := by
  apply disjoint_left.mpr
  intro f fx fy
  have af : a ≠ f := by
    rintro rfl
    exact ne (scene_two m.scene q.left q.row q.outside p.first fy q.first q.xa)
  exact no_fan m.scene.frame (m.sub p.row) (ext_tri (m.peak.pk.1 p.left))
    (fun eq => p.outside (eq.symm ▸ p.left)) p.xa p.first fx q.first af ne
    (m.scene.sub q.row) fy q.xa

theorem Hub.partner_ne (p : m.Hub I b a x d) (q : m.Hub I b e y d) (n : a ≠ e)
    (h : m.Hub J c k x d) (g : m.Hub K j l y d)
    (r : Binary m.rows P I J a k X) : J ≠ K := by
  rintro rfl
  have eq := owners_point m.peak.pk.2 r.left r.right (r.owners_neA m.scene) p.xi h.xi q.xi g.xi
  subst y
  exact n (q.arm p)

theorem Hub.notOn (h : m.Hub I b a x d) (row : Binary m.rows P I J a k X) : d ∉ X := by
  obtain ⟨y,ya,yi,n,_⟩ := h.other
  exact fun m' => h.nonadj yi n ((mem_triangles.mp (m.scene.sub row.row)).isClique
    (side_points row.xa ya) m' (fun eq => h.off (eq ▸ yi)))

theorem page_new (p : Page m.rows P J c (insert d c)) (he : e ∈ edges (insert d c))
    (ne : e ≠ c) : d ∈ e := by
  by_contra n
  apply ne
  apply eq_of_subset_of_card_le
  · exact fun y hy => (mem_insert.mp (side_points he hy)).resolve_left (fun eq => n (eq ▸ hy))
  rw [(mem_edges.mp p.side).2,(mem_edges.mp he).2]

theorem across (h : m.Hub I b a x d) (row : Binary m.rows P I J a k X)
    (z : Page m.rows P K j (insert d j)) (ki : K ≠ I) (kj : K ≠ J) :
    Disjoint (edges (insert d j)) (edges X) := by
  apply disjoint_left.mpr
  intro f fz fx
  by_cases eq : f = j
  · subst f
    rcases row.only _ fx z.packed with rfl | rfl
    · exact ki (same_owner m.peak.pk.2 z.owner row.left z.side row.first)
    exact kj (same_owner m.peak.pk.2 z.owner row.right z.side row.second)
  exact h.notOn row (side_points fx (page_new z fz eq))

theorem Hub.face_diff (p : m.Hub I b a x d) (h : m.Hub J c k y d) (n : I ≠ J) :
    insert d b ≠ insert d c := by
  intro eq
  have hh := congrArg (fun a : Finset V => a.erase d) eq
  have bc : b = c := by simpa [p.db,h.db] using hh
  exact n (same_owner m.peak.pk.2 p.sp.owner h.sp.owner p.sp.base (bc.symm ▸ h.sp.base))

theorem Hub.no_other_leg (p : m.Hub I b a x d) (q : m.Hub I b e y d) (n : a ≠ e)
    (g : m.Hub K j l y d) (ik : I ≠ K) : ({x,d} : Finset V) ∉ edges (insert d j) := by
  intro he
  have xj := (mem_insert.mp (side_points he (mem_insert_self _ _))).resolve_left p.xd
  have eq := owners_point m.peak.pk.2 p.sp.owner g.sp.owner ik p.xi
    (side_points g.sp.base xj) q.xi g.xi
  subst y
  exact n (q.arm p)

theorem pages_apart (p : m.Hub I b a x d) (q : m.Hub I b e y d) (n : a ≠ e)
    (h : m.Hub J c k x d) (g : m.Hub K j l y d)
    (row : Binary m.rows P I J a k X) (next : Binary m.rows P I K e l Y)
    (real : Page m.rows P J c (insert d c)) :
    Disjoint (edges (insert d c)) (edges (insert d j)) := by
  apply disjoint_left.mpr
  intro f fw fz
  have ne := h.face_diff p (row.owners_neA m.scene).symm
  have n₁ : ({x,d} : Finset V) ≠ f :=
    fun eq => p.no_other_leg q n g (next.owners_neA m.scene) (eq.symm ▸ fz)
  have n₂ : ({x,d} : Finset V) ≠ {y,d} :=
    fun eq => p.no_other_leg q n g (next.owners_neA m.scene) (eq.symm ▸ g.leg)
  exact no_fan m.scene.frame (m.sub real.row) p.face ne h.leg p.leg fw q.leg n₁ n₂ g.face fz g.leg

end Contract

end Tuza.Overlap
