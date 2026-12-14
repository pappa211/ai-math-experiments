import Overlap.NoFork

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

structure Seed (I b a : Finset V) (x d : V) : Prop where
  hub : m.Hub I b a x d
  pair : ∃ J c k X, m.Hub J c k x d ∧ Binary m.rows P I J a k X

def label (b a L : Finset V) := ∃ I x d, m.Seed I b a x d ∧ L = {x,d}

noncomputable def bases : Finset (Finset V) := by
  classical
  exact (support P).filter (fun b => ∃ a L, m.label b a L)

variable {m}
variable {i j l o v K : Finset V} {z' w : V}

theorem Seed.same (p : m.Seed I b a x d) (q : m.Seed I c k y d') :
    b = c ∧ a = k ∧ x = y ∧ d = d' := by
  have bc := p.hub.sp.base_eq q.hub.sp
  subst c
  obtain ⟨J,c,o,X,h,r⟩ := p.pair
  obtain ⟨K,j,l,Y,g,r'⟩ := q.pair
  have ak := one_arm p.hub q.hub h g r r'
  subst k
  exact ⟨rfl,rfl,p.hub.root q.hub,p.hub.tip q.hub⟩

theorem Seed.diff (p : m.Seed I b a x d) (q : m.Seed J c k x d) (ne : a ≠ k) :
    insert d b ≠ insert d c :=
  p.hub.face_diff q.hub (by rintro rfl; exact ne (p.same q).2.1)

theorem Seed.through (p : m.Seed I b a x d) :
    insert d b ∈ Tuza.Overlap.through (triangles G) {x,d} :=
  mem_through.mpr ⟨p.hub.face,p.hub.leg⟩

theorem Seed.packed (p : m.Seed I b a x d) : b ∈ support P :=
  support_iff.mpr ⟨_,p.hub.sp.owner,p.hub.sp.base⟩

theorem label.unique (h : m.label b a e) (g : m.label b k f) : a = k ∧ e = f := by
  obtain ⟨I,x,d,p,rfl⟩ := h
  obtain ⟨J,y,d',q,rfl⟩ := g
  have eq := same_owner m.peak.pk.2 p.hub.sp.owner q.hub.sp.owner p.hub.sp.base q.hub.sp.base
  subst J
  obtain ⟨_,rfl,rfl,rfl⟩ := p.same q
  exact ⟨rfl,rfl⟩

theorem base_iff : b ∈ m.bases ↔ ∃ a L, m.label b a L := by
  classical
  refine ⟨fun h => (mem_filter.mp h).2,?_⟩
  rintro ⟨a,L,h⟩
  obtain ⟨I,x,d,p,eq⟩ := h
  exact mem_filter.mpr ⟨p.packed,a,L,I,x,d,p,eq⟩

theorem distinct_names (p : m.Hub I b a x d) (q : m.Hub J c k x d)
    (r : Binary m.rows P I J a k X) (hy : Y ∈ m.rows) (by' : b ∈ edges Y) (cy : c ∈ edges Y) :
    False := by
  rcases p.mode with w | w
  · rcases q.mode with z | z
    · have meet : ¬ Disjoint (edges (insert d b)) (edges (insert d c)) :=
        fun dis => disjoint_left.mp dis p.leg q.leg
      exact w.page.no_bothA z.page m.scene (r.owners_neA m.scene) meet Y (m.scene.sub hy) by' cy
    exact m.contact_ordinary hy (mem_contact.mpr ⟨cy,support_iff.mpr ⟨_,r.right,q.sp.base⟩⟩)
      (m.call_tag (mem_inter.mp z.extra.2).2).1
  exact m.contact_ordinary hy (mem_contact.mpr ⟨by',support_iff.mpr ⟨_,r.left,p.sp.base⟩⟩)
    (m.call_tag (mem_inter.mp w.extra.2).2).1

theorem run_bound (p : m.Seed I b a x d) (q : m.Seed J c k x d)
    (r : m.Seed K j l x d) (s : m.Seed T i o x d)
    (ak : a ≠ k) (kl : k ≠ l) (lo : l ≠ o) : a = l ∨ k = o ∨ a = o := by
  by_contra! n
  obtain ⟨al,ko,ao⟩ := n
  have sub : ({insert d b,insert d c,insert d j,insert d i} : Finset (Finset V)) ⊆
      Tuza.Overlap.through (triangles G) {x,d} :=
    insert_subset p.through (insert_subset q.through (insert_subset r.through (singleton_subset_iff.mpr s.through)))
  have le := (card_le_card sub).trans (m.peak.cap _
    (graph_side (mem_triangles.mp p.hub.face) p.hub.leg))
  rw [card_insert_of_notMem (by simp [p.diff q ak,p.diff r al,p.diff s ao]),
    card_insert_of_notMem (by simp [q.diff r kl,q.diff s ko]),card_pair (r.diff s lo)] at le
  omega

end Contract

end Tuza.Overlap
