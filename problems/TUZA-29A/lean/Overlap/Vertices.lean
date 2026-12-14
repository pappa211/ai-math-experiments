import Overlap.Pages

/-! Vertex geometry of private pages and spoke endpoints. -/
namespace Tuza.Overlap
open Finset Tuza.Campaign
set_option linter.unusedSectionVars false
universe u
variable {V : Type u} [DecidableEq V]
variable {F P Q : Finset (Finset V)} {s t e f g : Finset V}
variable [Fintype V] {G : SimpleGraph V}
variable {I J W Z X b c a k : Finset V} {D R M : Finset (Finset V)}
variable {x y z d d' : V}

/-- The pair is a side whenever its distinct endpoints belong to the row. -/
theorem side_pair (hx : x ∈ t) (hy : y ∈ t) (hn : x ≠ y) : ({x,y} : Finset V) ∈ edges t :=
  mem_edges.mpr ⟨insert_subset hx (singleton_subset_iff.mpr hy),card_pair hn⟩

theorem side_points (he : e ∈ edges t) (hx : x ∈ e) : x ∈ t := (mem_edges.mp he).1 hx

theorem side_meets (ht : t.card = 3) (he : e ∈ edges t) (hf : f ∈ edges t) :
    ∃ x ∈ e, x ∈ f := by
  by_contra hn
  have hd : Disjoint e f := disjoint_left.mpr fun x hx hy => hn ⟨x,hx,hy⟩
  have hl := card_le_card (union_subset (mem_edges.mp he).1 (mem_edges.mp hf).1)
  rw [card_union_of_disjoint hd, (mem_edges.mp he).2,(mem_edges.mp hf).2,ht] at hl
  omega

theorem side_other (he : e ∈ edges t) (hx : x ∈ e) :
    ∃ y ∈ e, x ≠ y ∧ e = {x,y} := by
  have lt : ({x} : Finset V).card < e.card := by rw [card_singleton,(mem_edges.mp he).2]; decide
  obtain ⟨y,hy,hn⟩ := exists_mem_notMem_of_card_lt_card lt
  have ne : x ≠ y := by rintro rfl; simp at hn
  exact ⟨y,hy,ne,(eq_of_subset_of_card_le (show ({x,y} : Finset V) ⊆ e from insert_subset hx (singleton_subset_iff.mpr hy))
    (by rw [card_pair ne,(mem_edges.mp he).2])).symm⟩

theorem outside_unique (ht : t.card = 3) (he : e ∈ edges t) (hx : x ∈ t) (hne : x ∉ e)
    (hy : y ∈ t) (hny : y ∉ e) : x = y := by
  have hle : (t \ e).card ≤ 1 := by
    have h := card_sdiff_add_card_eq_card (mem_edges.mp he).1
    rw [ht,(mem_edges.mp he).2] at h
    omega
  exact card_le_one_iff.mp hle (mem_sdiff.mpr ⟨hx,hne⟩) (mem_sdiff.mpr ⟨hy,hny⟩)

theorem side_dichotomy (ht : t.card = 3) (he : e ∈ edges t) (hf : f ∈ edges t)
    (hg : g ∈ edges t) (hne : e ≠ f) (hx : x ∈ e) (hxf : x ∈ f) (hxg : x ∈ g) :
    g = e ∨ g = f := by
  obtain ⟨y,hy,nxy,rfl⟩ := side_other hg hxg
  rcases mem_union.mp (show y ∈ e ∪ f by rw [two_sides ht he hf hne]; exact side_points hg hy)
    with h | h
  · exact Or.inl (eq_of_subset_of_card_le (insert_subset hx (singleton_subset_iff.mpr h)) (by rw [(mem_edges.mp he).2,card_pair nxy]))
  · exact Or.inr (eq_of_subset_of_card_le (insert_subset hxf (singleton_subset_iff.mpr h)) (by rw [(mem_edges.mp hf).2,card_pair nxy]))

theorem owners_point (hp : Independent P) (hi : I ∈ P) (hj : J ∈ P) (hne : I ≠ J)
    (hi₁ : x ∈ I) (hj₁ : x ∈ J) (hi₂ : y ∈ I) (hj₂ : y ∈ J) : x = y :=
  by_contra fun no => hne (same_owner hp hi hj (side_pair hi₁ hi₂ no) (side_pair hj₁ hj₂ no))

/-- Crossing two exposed triangles through the common side forbids adjacency
of the two omitted points. -/
theorem exclusive_nonadj (h : Frame G F P) (hs : s ∈ F) (ht : t ∈ triangles G)
    (he : e ∈ edges s) (hf : e ∈ edges t)
    (hxs : x ∈ s) (hxt : x ∉ t) (hyt : y ∈ t) (hys : y ∉ s) : ¬ G.Adj x y := by
  intro ha
  apply no_bridge h hs ht (fun eq => hxt (eq ▸ hxs)) he hf
  intro v hv hv' w hw hw'
  rw [outside_unique (h.sizes _ hs) he hv hv' hxs (fun hx => hxt (side_points hf hx)),
    outside_unique (triangles_valid G _ ht) hf hw hw' hyt (fun hy => hys (side_points he hy))]
  exact ha

theorem Page.leg_free (p : Page F P I b W) (hx : x ∈ b)
    (hd : d ∈ W) (hdi : d ∉ I) : ({x,d} : Finset V) ∉ support P := by
  have ne : x ≠ d := by rintro rfl; exact hdi (side_points p.side hx)
  apply p.other_free (side_pair (side_points p.base hx) hd ne)
  intro eq
  apply hdi
  exact side_points p.side (by simp [eq])

theorem Page.adj_forces_base (p : Page F P I b W) (h : Frame G F P)
    (hx : x ∈ I) (hd : d ∈ W) (hdi : d ∉ I) (hadj : G.Adj x d) : x ∈ b := by
  by_contra hn
  have hnw : x ∉ W := by
    intro hw
    apply hn
    rw [← shared_side (h.sizes _ (h.pack.1 p.owner)) (h.sizes _ p.row)
      (fun he => p.outside (he ▸ p.owner)) p.side p.base]
    exact mem_inter.mpr ⟨hx,hw⟩
  exact exclusive_nonadj h (h.pack.1 p.owner) (h.sub p.row) p.side p.base hx hnw hd hdi hadj

theorem Page.no_tip_in_owner (p : Page F P I b W) (h : Frame G F P)
    (hj : J ∈ P) (hxi : x ∈ I) (hxj : x ∈ J) (hd : d ∈ W) (hdj : d ∈ J) : d ∈ I := by
  by_contra hdi
  have n : x ≠ d := by rintro rfl; contradiction
  have hadj := (mem_triangles.mp (h.sub (h.pack.1 hj))).isClique hxj hdj n
  exact p.leg_free (p.adj_forces_base h hxi hd hdi hadj) hd hdi
    (support_iff.mpr ⟨J,hj,side_pair hxj hdj n⟩)

theorem Page.shared_point (p : Page F P I b W) (q : Page F P J c Z)
    (h : Frame G F P) (hn : I ≠ J) (hxi : x ∈ I) (hxj : x ∈ J)
    (hw : e ∈ edges W) (hz : e ∈ edges Z) : x ∈ b ∧ x ∈ e := by
  obtain ⟨y,hyb,hye⟩ := side_meets (h.sizes _ p.row) p.base hw
  have hyi := side_points p.side hyb
  have hyj := q.no_tip_in_owner h p.owner hxj hxi (side_points hz hye) hyi
  rw [owners_point h.pack.2 p.owner q.owner hn hxi hxj hyi hyj]
  exact ⟨hyb,hye⟩

/-- Group data on an actual owner. Both the private base and the designated
spoke contain the root. The page tip is outside the owner. -/
structure Rooted (F P : Finset (Finset V)) (I b a W : Finset V) (x d : V) : Prop where
  page : Page F P I b W
  spoke : a ∈ edges I
  different : b ≠ a
  basePoint : x ∈ b
  spokePoint : x ∈ a
  tip : d ∈ W
  off : d ∉ I
  unique : ∀ W', Page F P I b W' → W = W'

theorem Rooted.center (p : Rooted F P I b a W x d) : x ∈ I :=
  side_points p.page.side p.basePoint

theorem Rooted.free (p : Rooted F P I b a W x d) : ({x,d} : Finset V) ∉ support P :=
  p.page.leg_free p.basePoint p.tip p.off

theorem Rooted.same_tip (p : Rooted F P I b a W x d) (q : Rooted F P I c k Z y d')
    (h : Frame G F P) : d = d' := by
  have eq := p.page.base_eq h q.page
  subst c
  have u := p.unique Z q.page
  subst Z
  exact outside_unique (h.sizes _ p.page.row) p.page.base p.tip
    (fun hd => p.off (side_points p.page.side hd)) q.tip (fun hd => q.off (side_points p.page.side hd))

theorem Rooted.same_spoke (p : Rooted F P I b a W x d) (h : Frame G F P)
    (hk : k ∈ edges I) (hn : b ≠ k) (hx : x ∈ k) : k = a :=
  (side_dichotomy (h.sizes _ (h.pack.1 p.page.owner)) p.page.side p.spoke hk
    p.different p.basePoint p.spokePoint hx).resolve_left (Ne.symm hn)

theorem Rooted.same_root (p : Rooted F P I b a W x d) (q : Rooted F P I b a Z y d') : x = y := by
  by_contra n
  have he := side_pair p.basePoint q.basePoint n
  have hf := side_pair p.spokePoint q.spokePoint n
  exact p.different ((eq_of_subset_of_card_le (mem_edges.mp he).1
    (by rw [(mem_edges.mp p.page.side).2,(mem_edges.mp he).2])).symm.trans
      (eq_of_subset_of_card_le (mem_edges.mp hf).1
        (by rw [(mem_edges.mp p.spoke).2,(mem_edges.mp hf).2])))

theorem Binary.rooted_pair (r : Binary F P I J a k X) (h : Frame G F P)
    (p : Page F P I b W) (q : Page F P J c Z) (hb : b ≠ a) (hc : c ≠ k) :
    ∃ x d, Rooted F P I b a W x d ∧ Rooted F P J c k Z x d := by
  obtain ⟨u,v,_,e,hw,hz,he⟩ := r.free_pair h p q hb hc
  obtain ⟨x,hxa,hxk⟩ := side_meets (h.sizes _ r.row) r.xa r.xd
  have hxi := side_points r.first hxa
  have hxj := side_points r.second hxk
  obtain ⟨hxb,hxe⟩ := p.shared_point q h (r.owners_ne h) hxi hxj hw hz
  obtain ⟨hxc,_⟩ := q.shared_point p h (r.owners_ne h).symm hxj hxi hz hw
  obtain ⟨d,hd,n,eq⟩ := side_other hw hxe
  have hi : d ∉ I := fun hi => he (support_iff.mpr ⟨I,p.owner,eq.symm ▸ side_pair hxi hi n⟩)
  have hj : d ∉ J := fun hj => he (support_iff.mpr ⟨J,q.owner,eq.symm ▸ side_pair hxj hj n⟩)
  exact ⟨x,d,⟨p,r.first,hb,hxb,hxa,side_points hw hd,hi,u⟩,
    ⟨q,r.second,hc,hxc,hxk,side_points hz hd,hj,v⟩⟩

end Tuza.Overlap
