import Overlap.Contract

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

/-- The chosen combined optimum need not maximize exterior cardinality.
This weaker setting uses only exposure and independence. -/
structure Scene (G : SimpleGraph V) (F P : Finset (Finset V)) : Prop where
  rows : F ⊆ exposedRows G
  pack : Packing (exposedRows G) P

theorem Contract.scene (m : Contract G P) : Scene G m.rows P := ⟨m.sub,m.peak.pk⟩

theorem Scene.sizes (h : Scene G F P) : Triangles F := triangles_mono h.rows ext_sz

theorem Scene.sub (h : Scene G F P) : F ⊆ triangles G := fun _ hx => ext_tri (h.rows hx)

/-- A dummy optimum instantiates purely geometric lemmas on exposed rows. -/
theorem Scene.frame (_h : Scene G F P) :
    Frame G (exposedRows G) (Classical.choose (exists_max_packing (exposedRows G))) :=
  exposed_frame (Classical.choose_spec (exists_max_packing (exposedRows G))).1
    (Classical.choose_spec (exists_max_packing (exposedRows G))).2

theorem scene_two (h : Scene G F P) (hI : I ∈ P) (hX : X ∈ F) (hn : X ∉ P)
    (he : e ∈ edges I) (hex : e ∈ edges X) (hf : f ∈ edges I) (hfx : f ∈ edges X) :
    e = f :=
  unique_side (ext_sz _ (h.pack.1 hI)) (h.sizes _ hX)
    (by rintro rfl; contradiction) he hex hf hfx

theorem Binary.owners_neA (r : Binary F P I J a k X) (h : Scene G F P) : I ≠ J := by
  rintro rfl
  exact r.diff (scene_two h r.left r.row r.outside r.first r.xa r.second r.xd)

theorem Page.avoidsA (p : Page F P I b W) (h : Scene G F P)
    (hx : X ∈ F) (hn : X ∉ P) (ha : a ∈ edges I) (hax : a ∈ edges X) (hne : b ≠ a) :
    Disjoint (edges W) (edges X) := by
  apply disjoint_left.mpr
  intro e hw hex
  have hbe : b ≠ e := by
    rintro rfl
    exact hne (scene_two h p.owner hx hn p.side hex ha hax)
  exact no_fan h.frame (h.rows p.row) (ext_tri (h.pack.1 p.owner))
    (fun eq => p.outside (eq.symm ▸ p.owner)) p.base p.side hw ha hbe hne (h.sub hx) hex hax


theorem Page.unique_againstA {W' : Finset V} (p : Page F P I b W) (q : Page F P J c Z)
    (h : Scene G F P) (hne : I ≠ J) (p' : Page F P I b W')
    (meet : ¬ Disjoint (edges W) (edges Z)) (meet' : ¬ Disjoint (edges W') (edges Z)) :
    W = W' := by
  obtain ⟨e,hw,hz⟩ := not_disjoint_iff.mp meet
  obtain ⟨f,hw',hz'⟩ := not_disjoint_iff.mp meet'
  have he := p.common_free q h.pack.2 hne hw hz
  have hf := p'.common_free q h.pack.2 hne hw' hz'
  by_contra ne
  exact no_fan h.frame (h.rows p.row) (h.sub p'.row) ne p.base p'.base hw hw'
    (fun eq => he (eq ▸ p.packed)) (fun eq => hf (eq ▸ p.packed))
    (h.sub q.row) hz hz'

theorem Page.no_bothA (p : Page F P I b W) (q : Page F P J c Z)
    (h : Scene G F P) (hne : I ≠ J) (meet : ¬ Disjoint (edges W) (edges Z)) :
    ∀ t ∈ triangles G, b ∈ edges t → c ∉ edges t := by
  obtain ⟨e,hw,hz⟩ := not_disjoint_iff.mp meet
  have he := p.common_free q h.pack.2 hne hw hz
  have hwz : W ≠ Z := by
    rintro rfl
    exact p.common_free q h.pack.2 hne p.base p.base p.packed
  intro t ht hb hc
  exact no_fan h.frame (h.rows p.row) (h.sub q.row) hwz hw hz p.base q.base
    (fun eq => he (eq.symm ▸ p.packed)) (fun eq => he (eq.symm ▸ q.packed)) ht hb hc

theorem Page.adj_forces_baseA (p : Page F P I b W) (h : Scene G F P)
    (hx : x ∈ I) (hd : d ∈ W) (hdi : d ∉ I) (hadj : G.Adj x d) : x ∈ b := by
  by_contra hn
  have hnw : x ∉ W := by
    intro hw
    apply hn
    rw [← shared_side (ext_sz _ (h.pack.1 p.owner)) (h.sizes _ p.row)
      (fun he => p.outside (he ▸ p.owner)) p.side p.base]
    exact mem_inter.mpr ⟨hx,hw⟩
  exact exclusive_nonadj h.frame (h.pack.1 p.owner) (h.sub p.row) p.side p.base hx hnw hd hdi hadj

theorem Page.no_tip_in_ownerA (p : Page F P I b W) (h : Scene G F P)
    (hj : J ∈ P) (hxi : x ∈ I) (hxj : x ∈ J) (hd : d ∈ W) (hdj : d ∈ J) : d ∈ I := by
  by_contra hdi
  have n : x ≠ d := by rintro rfl; contradiction
  have hadj := (mem_triangles.mp (ext_tri (h.pack.1 hj))).isClique hxj hdj n
  exact p.leg_free (p.adj_forces_baseA h hxi hd hdi hadj) hd hdi
    (support_iff.mpr ⟨J,hj,side_pair hxj hdj n⟩)

theorem Page.shared_pointA (p : Page F P I b W) (q : Page F P J c Z)
    (h : Scene G F P) (hn : I ≠ J) (hxi : x ∈ I) (hxj : x ∈ J)
    (hw : e ∈ edges W) (hz : e ∈ edges Z) : x ∈ b ∧ x ∈ e := by
  obtain ⟨y,hyb,hye⟩ := side_meets (h.sizes _ p.row) p.base hw
  have hyi := side_points p.side hyb
  have hyj := q.no_tip_in_ownerA h p.owner hxj hxi (side_points hz hye) hyi
  rw [owners_point h.pack.2 p.owner q.owner hn hxi hxj hyi hyj]
  exact ⟨hyb,hye⟩

theorem Rooted.same_spokeA (p : Rooted F P I b a W x d) (h : Scene G F P)
    (hk : k ∈ edges I) (hn : b ≠ k) (hx : x ∈ k) : k = a :=
  (side_dichotomy (ext_sz _ (h.pack.1 p.page.owner)) p.page.side p.spoke hk
    p.different p.basePoint p.spokePoint hx).resolve_left (Ne.symm hn)

theorem Binary.only_closingA (r : Binary F P I J a k X) (h : Scene G F P)
    (hc : c ∈ edges X) (free : c ∉ support P) (he : e ∈ edges X) (hne : e ∉ support P) :
    e = c := by
  have sub : ({a,k} : Finset (Finset V)) ⊆ edges X :=
    insert_subset r.xa (singleton_subset_iff.mpr r.xd)
  have nos : ∀ f, f ∉ support P → f ∉ ({a,k} : Finset (Finset V)) := by
    intro f hh hf
    rcases mem_insert.mp hf with rfl | hk
    · exact hh (support_iff.mpr ⟨I,r.left,r.first⟩)
    · exact hh (support_iff.mpr ⟨J,r.right,(mem_singleton.mp hk).symm ▸ r.second⟩)
  have le : (edges X \ ({a,k} : Finset (Finset V))).card ≤ 1 := by
    have hh := card_sdiff_add_card_eq_card sub
    rw [card_pair r.diff,edges_size (h.sizes _ r.row)] at hh
    omega
  exact card_le_one_iff.mp le (mem_sdiff.mpr ⟨he,nos _ hne⟩) (mem_sdiff.mpr ⟨hc,nos _ free⟩)

theorem Batch.liftA (q : Batch F P D R) (h : Scene G F P) :
    Batch (exposedRows G) P D R := ⟨packing_mono h.rows q.pack,q.use⟩

end Tuza.Overlap
