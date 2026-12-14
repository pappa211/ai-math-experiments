import Overlap.Marking

/-! Joint exchanges for opposite marks and for two marked bases.
All replacement rows contain their route's root. This avoids an explicit
comparison of four kinds of possible closing-edge collisions. -/
namespace Tuza.Overlap
open Finset Tuza.Campaign
set_option linter.unusedSectionVars false
universe u
variable {V : Type u} [DecidableEq V]
variable {F P Q : Finset (Finset V)} {s t e f g : Finset V}
variable [Fintype V] {G : SimpleGraph V}
variable {I J W Z X b c a k : Finset V} {D R M : Finset (Finset V)}
variable {x y z d d' : V}
variable {S T N : Finset (Finset V)}

/-- Distinct adjacent roots. A shared side either uses a root, putting
both roots on one row, or closes a forbidden four-clique. -/
theorem Route.away (l : Route F P I b a W x d D R) (l' : Route F P J c k Z y d' T S)
    (h : Frame G F P) (adj : G.Adj x y)
    (hy : ∀ t ∈ R, y ∉ t) (hx : ∀ t ∈ S, x ∉ t) :
    ∀ s ∈ R, ∀ t ∈ S, Disjoint (edges s) (edges t) := by
  intro s hs t ht
  exact disjoint_left.mpr fun e he hf =>
    exclusive_nonadj h (l.batch.pack.1 hs) (h.sub (l'.batch.pack.1 ht)) he hf
      (l.root s hs) (hx t ht) (l'.root t ht) (hy s hs) adj

theorem Route.avoid_base_point (l : Route F P I b a W x d D R) (hy : y ∈ b) (n : x ≠ y) :
    ∀ t ∈ R, y ∉ t := by
  intro t ht hyt
  have sub := (mem_edges.mp (side_pair l.data.basePoint hy n)).1
  have eq := eq_of_subset_of_card_le sub (by rw [(mem_edges.mp l.data.page.side).2,card_pair n])
  exact l.unused _ ht (eq ▸ side_pair (l.root t ht) hyt n)

theorem Route.both (l : Route F P I b a W x d D R) (l' : Route F P J c k Z y d' T S)
    (h : Frame G F P) (sep : ∀ s ∈ R, ∀ t ∈ S, Disjoint (edges s) (edges t)) :
    Batch F P (D ∪ T) (R ∪ S) ∧ (R ∪ S).card = D.card + T.card := by
  refine ⟨(l.batch.weaken subset_union_left).merge (l'.batch.weaken subset_union_right) sep,?_⟩
  rw [card_union_of_disjoint (cross_disjoint (triangles_mono l.batch.pack.1 h.sizes) sep),
      l.count,l'.count]

/-- Lemma 9(2). A single owner cannot have two different marked spokes. -/
theorem Marked.one_spoke (m : Marked F P I b a) (m' : Marked F P I c k)
    (h : Frame G F P) : b = c ∧ a = k := by
  obtain ⟨x,d,_,W,D,R,_,_,l⟩ := m.certified h
  obtain ⟨y,d',_,Z,T,S,_,_,l'⟩ := m'.certified h
  have eq := l.data.page.base_eq h l'.data.page
  subst c
  refine ⟨rfl,?_⟩
  by_cases n : x = y
  · subst y
    exact (l.data.same_spoke h l'.data.spoke l'.data.different l'.data.spokePoint).symm
  have adj := (mem_triangles.mp (h.sub (h.pack.1 l.data.page.owner))).isClique
    l.data.center l'.data.center n
  have sep := l.away l' h adj (l.avoid_base_point l'.data.basePoint n)
    (l'.avoid_base_point l.data.basePoint (Ne.symm n))
  obtain ⟨batch,sz⟩ := l.both l' h sep
  have le := h.exchange batch
  have pos : 0 < (D ∩ T).card := card_pos.mpr ⟨I,mem_inter.mpr ⟨l.last,l'.last⟩⟩
  have := card_union_add_card_inter D T
  omega

theorem Rooted.tips_ne (p : Rooted F P I b a W x d) (q : Rooted F P J c k Z y d')
    (h : Frame G F P) (r : Binary F P I J b c X) : d ≠ d' := by
  rintro rfl
  obtain ⟨z,hzb,hzc⟩ := side_meets (h.sizes _ r.row) r.xa r.xd
  have n : z ≠ d := fun eq => p.off (eq ▸ side_points p.page.side hzb)
  have meet : ¬ Disjoint (edges W) (edges Z) := not_disjoint_iff.mpr
    ⟨_,side_pair (side_points p.page.base hzb) p.tip n,
       side_pair (side_points q.page.base hzc) q.tip n⟩
  exact p.page.no_both q.page h (r.owners_ne h) meet _ (h.sub r.row) r.xa r.xd

theorem ClosedRoutes.separate (l : ClosedRoutes F P M x d) (l' : ClosedRoutes F P N y d')
    (h : Frame G F P) (n : d ≠ d') : Disjoint M N := by
  apply disjoint_left.mpr
  intro i hi hj
  obtain ⟨_,_,_,_,_,_,u⟩ := l i hi
  obtain ⟨_,_,_,_,_,_,v⟩ := l' i hj
  exact n (u.data.same_tip v.data h)

/-- With equal roots a common nonroot point is either a common tip, a packed
neighbor on both routes, or packed and free at once. -/
theorem Route.same_center (l : Route F P I b a W x d D R) (l' : Route F P J c k Z x d' T S)
    (hdt : Disjoint D T) (n : d ≠ d') :
    ∀ s ∈ R, ∀ t ∈ S, Disjoint (edges s) (edges t) := by
  intro s hs t ht
  apply disjoint_left.mpr
  intro e he hf
  have lt : ({x} : Finset V).card < e.card := by rw [card_singleton,(mem_edges.mp he).2]; decide
  obtain ⟨z,hz,nz⟩ := exists_mem_notMem_of_card_lt_card lt
  have nxz : x ≠ z := fun eq => nz (mem_singleton.mpr eq.symm)
  have hzs := side_points he hz
  have hzt := side_points hf hz
  rcases l.radial _ hs z hzs nxz with eq | hp <;>
    rcases l'.radial _ ht z hzt nxz with eq' | hp'
  · exact n (eq.symm.trans eq')
  · exact l.data.free (eq ▸ hp')
  · exact l'.data.free (eq' ▸ hp)
  · obtain ⟨i,hi,hside⟩ := support_iff.mp hp
    exact disjoint_left.mp hdt
      (l.batch.use _ hs i hi _ (side_pair (l.root _ hs) hzs nxz) hside)
      (l'.batch.use _ ht i hi _ (side_pair (l'.root _ ht) hzt nxz) hside)

/-- Lemma 9(3). Exactly two packed contacts are essential. -/
theorem Marked.no_binary_bases (m : Marked F P I b a) (m' : Marked F P J c k)
    (h : Frame G F P) (r : Binary F P I J b c X) : False := by
  obtain ⟨x,d,M,W,D,R,cl,sub,l⟩ := m.certified h
  obtain ⟨y,d',N,Z,T,S,cl',sub',l'⟩ := m'.certified h
  have n := l.data.tips_ne l'.data h r
  have hdt : Disjoint D T := Disjoint.mono sub sub' (cl.separate cl' h n)
  have nj : J ∉ D := fun hj => disjoint_left.mp hdt hj l'.last
  have ni : I ∉ T := disjoint_left.mp hdt l.last
  have hx := side_points r.xa l.data.basePoint
  have hy := side_points r.xd l'.data.basePoint
  have sep : ∀ s ∈ R, ∀ t ∈ S, Disjoint (edges s) (edges t) := by
    by_cases xy : x = y
    · subst y
      exact l.same_center l' hdt n
    exact l.away l' h ((mem_triangles.mp (h.sub r.row)).isClique hx hy xy)
      (fun _ ht hyt => xy (l.clean h r nj ht hy hyt))
      (fun _ ht hxt => Ne.symm xy (l'.clean h r.swap ni ht hx hxt))
  obtain ⟨batch,sz⟩ := l.both l' h sep
  have extSep : ∀ t ∈ R ∪ S, Disjoint (edges X) (edges t) :=
    fun t ht => (mem_union.mp ht).elim (l.sep h r nj t) (l'.sep h r.swap ni t)
  have uses := r.uses h.pack.2 (mem_union_left T l.last) (mem_union_right D l'.last)
  have bound := h.exchange (batch.append r.row uses extSep)
  rw [append_card (h.sizes _ r.row) extSep,sz,card_union_of_disjoint hdt] at bound
  omega

end Tuza.Overlap
