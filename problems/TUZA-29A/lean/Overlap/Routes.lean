import Overlap.Vertices

/-! Rooted exchange certificates for the marking closure of Section 8.
The route order can be forgotten after recording the owner and row sets. -/
namespace Tuza.Overlap
open Finset Tuza.Campaign
set_option linter.unusedSectionVars false
universe u
variable {V : Type u} [DecidableEq V]
variable {F P Q : Finset (Finset V)} {s t e f g : Finset V}
variable [Fintype V] {G : SimpleGraph V}
variable {I J W Z X b c a k : Finset V} {D R M : Finset (Finset V)}
variable {x y z d d' : V}

theorem Rooted.tip_out (p : Rooted F P I b a W x d) (h : Frame G F P)
    (r : Binary F P I J b k X) : d ∉ X ∧ d ∉ J := by
  obtain ⟨y,hyb,hyk⟩ := side_meets (h.sizes _ r.row) r.xa r.xd
  have hfree := p.page.leg_free hyb p.tip p.off
  have n : y ≠ d := fun eq => p.off (eq ▸ side_points p.page.side hyb)
  have hdj : d ∉ J := fun hj => hfree (support_iff.mpr ⟨J,r.right,side_pair (side_points r.second hyk) hj n⟩)
  refine ⟨fun hx => ?_,hdj⟩
  rw [← two_sides (h.sizes _ r.row) r.xa r.xd r.diff] at hx
  exact (mem_union.mp hx).elim (fun hb => p.off (side_points r.first hb))
    (fun hk => hdj (side_points r.second hk))

/-- Rooted fan with equal numbers of owners and replacement rows. At the root,
the only possibly free neighbor on those rows is the group's tip. -/
structure Route (F P : Finset (Finset V)) (I b a W : Finset V)
    (x d : V) (D R : Finset (Finset V)) : Prop where
  data : Rooted F P I b a W x d
  last : I ∈ D
  batch : Batch F P D R
  count : R.card = D.card
  unused : ∀ t ∈ R, b ∉ edges t
  root : ∀ t ∈ R, x ∈ t
  radial : ∀ t ∈ R, ∀ z ∈ t, x ≠ z → z = d ∨ ({x,z} : Finset V) ∈ support P

/-- The two seed orientations need different first pages. -/
theorem Route.seed (h : Frame G F P) (r : Binary F P I J a k X)
    (p : Rooted F P I b a W x d) (q : Rooted F P J c k Z x d) :
    Route F P I b a W x d {I,J} {Z,X} := by
  have ne := r.owners_ne h
  have sep : ∀ t ∈ ({X} : Finset (Finset V)), Disjoint (edges Z) (edges t) := by
    intro t ht
    rw [mem_singleton.mp ht]
    exact q.page.avoids h r.row r.outside r.second r.xd q.different
  have hi : I ∈ ({I,J} : Finset (Finset V)) := by simp
  have hj : J ∈ ({I,J} : Finset (Finset V)) := by simp
  have h₀ := Batch.one r.row (r.uses h.pack.2 hi hj)
  refine ⟨p,hi,h₀.append q.page.row (q.page.uses h.pack.2 hj) sep, ?_, ?_, ?_, ?_⟩
  · rw [append_card (h.sizes _ q.page.row) sep,card_singleton,card_pair ne]
  · intro t ht he
    rcases mem_insert.mp ht with rfl | ht
    · have eq := q.page.only _ he p.page.packed
      exact ne (same_owner h.pack.2 r.left r.right (eq ▸ p.page.side) q.page.side)
    · rw [mem_singleton.mp ht] at he
      exact p.different (two_at_owner h r.left r.row r.outside p.page.side he r.first r.xa)
  · intro t ht
    rcases mem_insert.mp ht with rfl | ht
    · exact side_points q.page.base q.basePoint
    · rw [mem_singleton.mp ht]
      exact side_points r.xa p.spokePoint
  · intro t ht z hz hn
    rcases mem_insert.mp ht with rfl | ht
    · by_cases hzc : z ∈ c
      · exact Or.inr (support_iff.mpr ⟨J,r.right,side_pair q.center (side_points q.page.side hzc) hn⟩)
      · exact Or.inl (outside_unique (h.sizes _ q.page.row) q.page.base hz hzc q.tip
          (fun hd => q.off (side_points q.page.side hd)))
    · rw [mem_singleton.mp ht, ← two_sides (h.sizes _ r.row) r.xa r.xd r.diff] at hz
      right
      rcases mem_union.mp hz with ha | hk
      · exact support_iff.mpr ⟨I,r.left,side_pair p.center (side_points r.first ha) hn⟩
      · exact support_iff.mpr ⟨J,r.right,side_pair q.center (side_points r.second hk) hn⟩

/-- A further binary row using the last base and a new owner has only
the root in common with any of the exchange rows. -/
theorem Route.clean (l : Route F P I b a W x d D R) (h : Frame G F P)
    (r : Binary F P I J b k X) (hj : J ∉ D) (ht : t ∈ R)
    (hz : z ∈ X) (hzt : z ∈ t) : x = z := by
  by_contra n
  have hzx := side_pair (side_points r.xa l.data.basePoint) hz n
  have hzt' := side_pair (l.root t ht) hzt n
  rcases l.radial t ht z hzt n with eq | hp
  · exact (l.data.tip_out h r).1 (eq ▸ hz)
  rcases r.only _ hzx hp with eq | eq
  · exact l.unused _ ht (eq ▸ hzt')
  · exact hj (l.batch.use _ ht J r.right k (eq ▸ hzt') r.second)

theorem Route.clean_owner (l : Route F P I b a W x d D R) (h : Frame G F P)
    (r : Binary F P I J b k X) (hj : J ∉ D) (ht : t ∈ R)
    (hz : z ∈ J) (hzt : z ∈ t) : x = z := by
  by_contra n
  have hxx := side_points r.xa l.data.basePoint
  have nxj : x ∉ J := fun hxj => hj
    (l.batch.use _ ht J r.right _ (side_pair (l.root t ht) hzt n) (side_pair hxj hz n))
  have nzx : z ∉ X := fun hzx => n (l.clean h r hj ht hzx hzt)
  exact exclusive_nonadj h r.row (h.sub (h.pack.1 r.right)) r.xd r.second hxx nxj hz nzx
    ((mem_triangles.mp (h.sub (l.batch.pack.1 ht))).isClique (l.root t ht) hzt n)

theorem Route.sep (l : Route F P I b a W x d D R) (h : Frame G F P)
    (r : Binary F P I J b k X) (hj : J ∉ D) :
    ∀ t ∈ R, Disjoint (edges X) (edges t) := by
  intro t ht
  apply disjoint_left.mpr
  intro e he het
  have sub : e ⊆ {x} := fun z hz => mem_singleton.mpr
    (l.clean h r hj ht (side_points he hz) (side_points het hz)).symm
  have := card_le_card sub
  rw [card_singleton,(mem_edges.mp he).2] at this
  omega

theorem Route.enlarge (l : Route F P I b a W x d D R) (h : Frame G F P)
    (r : Binary F P I J b k X) (hj : J ∉ D) :
    Batch F P (insert J D) (insert X R) ∧ (insert X R).card = (insert J D).card := by
  have u := r.uses h.pack.2 (mem_insert.mpr (Or.inr l.last)) (mem_insert_self J D)
  exact ⟨(l.batch.weaken (subset_insert J D)).append r.row u (l.sep h r hj),
    by rw [append_card (h.sizes _ r.row) (l.sep h r hj),card_insert_of_notMem hj,l.count]⟩

/-- Maximal size forces a private page at the new owner to hit the old batch.
That meeting contains x by clean_owner. Its other endpoint is necessarily d. -/
theorem Route.align (l : Route F P I b a W x d D R) (h : Frame G F P)
    (r : Binary F P I J b k X) (hj : J ∉ D) (q : Page F P J c Z) (hn : c ≠ k) :
    x ∈ c ∧ x ∈ k ∧ d ∈ Z := by
  obtain ⟨batch,sz⟩ := l.enlarge h r hj
  obtain ⟨t,ht,e,hez,het⟩ := h.must_hit batch sz.ge q.row (q.uses h.pack.2 (mem_insert_self J D))
  have htr : t ∈ R := (mem_insert.mp ht).resolve_left (fun eq =>
    disjoint_left.mp (q.avoids h r.row r.outside r.second r.xd hn) hez (eq ▸ het))
  obtain ⟨z,hzc,hze⟩ := side_meets (h.sizes _ q.row) q.base hez
  have ex := l.clean_owner h r hj htr (side_points q.side hzc) (side_points het hze)
  subst z
  obtain ⟨y,hyb,hyk⟩ := side_meets (h.sizes _ r.row) r.xa r.xd
  have xy := owners_point h.pack.2 r.left r.right (r.owners_ne h) l.data.center
    (side_points q.side hzc) (side_points r.first hyb) (side_points r.second hyk)
  refine ⟨hzc,xy.symm ▸ hyk,?_⟩
  obtain ⟨v,hv,n,ev⟩ := side_other hez hze
  rcases l.radial _ htr v (side_points het hv) n with vd | hp
  · exact vd ▸ side_points hez hv
  · have ec := q.only _ hez (ev.symm ▸ hp)
    exact (hj (l.batch.use _ htr J r.right c (ec ▸ het) q.side)).elim

theorem Route.extend (l : Route F P I b a W x d D R) (h : Frame G F P)
    (r : Binary F P I J b k X) (hj : J ∉ D) (q : Page F P J c Z) (hn : c ≠ k) :
    Route F P J c k Z x d (insert J D) (insert X R) := by
  obtain ⟨hxc,hxk,hdz⟩ := l.align h r hj q hn
  have hdj := (l.data.tip_out h r).2
  have n : x ≠ d := fun eq => hdj (eq ▸ side_points q.side hxc)
  have uniq : ∀ U, Page F P J c U → Z = U := by
    intro U hu
    have hdU := (l.align h r hj hu hn).2.2
    have eZ := side_pair (side_points q.base hxc) hdz n
    have eU := side_pair (side_points hu.base hxc) hdU n
    by_contra ne
    have eq := unique_side (h.sizes _ q.row) (h.sizes _ hu.row) ne q.base hu.base eZ eU
    exact hdj (side_points q.side (by simp [eq]))
  obtain ⟨batch,sz⟩ := l.enlarge h r hj
  refine ⟨⟨q,r.second,hn,hxc,hxk,hdz,hdj,uniq⟩,mem_insert_self _ _,batch,sz,?_,?_,?_⟩
  · intro t ht he
    rcases mem_insert.mp ht with rfl | ht
    · exact hn (two_at_owner h r.right r.row r.outside q.side he r.second r.xd)
    · exact hj (l.batch.use _ ht J r.right c he q.side)
  · intro t ht
    rcases mem_insert.mp ht with rfl | ht
    · exact side_points r.xd hxk
    · exact l.root _ ht
  · intro t ht z hz nz
    rcases mem_insert.mp ht with rfl | ht
    · right
      rw [← two_sides (h.sizes _ r.row) r.xa r.xd r.diff] at hz
      rcases mem_union.mp hz with hb | hk
      · exact support_iff.mpr ⟨I,r.left,side_pair l.data.center (side_points r.first hb) nz⟩
      · exact support_iff.mpr ⟨J,r.right,side_pair (side_points r.second hxk) (side_points r.second hk) nz⟩
    · exact l.radial _ ht _ hz nz

end Tuza.Overlap
