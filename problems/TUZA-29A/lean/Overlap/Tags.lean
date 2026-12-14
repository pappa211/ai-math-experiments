import Overlap.Cells

/-! Uniqueness of exterior contacts and the separation at single blocks. -/
namespace Tuza.Overlap
open Finset Tuza.Campaign
set_option linter.unusedSectionVars false
universe u
variable {V : Type u} [DecidableEq V]
variable {F P Q : Finset (Finset V)} {s t e f g : Finset V}
variable [Fintype V] {G : SimpleGraph V}
variable {A B C U W Z : Finset V} {x y : V}

theorem insert_exclusive (ht : t.card = 3) (he : e ∈ edges t) (hx : x ∈ t) (hn : x ∉ e) :
    t = insert x e :=
  (eq_of_subset_of_card_le (insert_subset hx (mem_edges.mp he).1)
    (by rw [ht,card_insert_of_notMem hn,(mem_edges.mp he).2])).symm

theorem GlobalCap.one_exposed (cap : GlobalCap G) (ha : G.IsNClique 4 A) (he : e ∈ edges A)
    (hw : W ∈ exposedRows G) (hz : Z ∈ exposedRows G) (ew : e ∈ edges W) (ez : e ∈ edges Z) :
    W = Z := by
  obtain ⟨tw,xw⟩ := exposed_iff.mp hw
  obtain ⟨tz,xz⟩ := exposed_iff.mp hz
  obtain ⟨x,hx,hxa⟩ := not_subset.mp (xw _ ha)
  obtain ⟨y,hy,hya⟩ := not_subset.mp (xz _ ha)
  have nxe : x ∉ e := fun h => hxa (side_points he h)
  have nye : y ∉ e := fun h => hya (side_points he h)
  have ex := insert_exclusive (triangles_valid G _ tw) ew hx nxe
  have ey := insert_exclusive (triangles_valid G _ tz) ez hy nye
  have le : (tips G e \ (A \ e)).card ≤ 1 := by
    have ht := cap.tip_bound (graph_side ha he)
    have h1 := card_sdiff_add_card_eq_card (clique_tips ha he)
    have h2 := card_sdiff_add_card_eq_card (mem_edges.mp he).1
    rw [ha.card_eq,(mem_edges.mp he).2] at h2
    omega
  have eq : x = y := card_le_one_iff.mp le
    (mem_sdiff.mpr ⟨tip_iff.mpr ⟨nxe,ex ▸ tw⟩,fun h => hxa (mem_sdiff.mp h).1⟩)
    (mem_sdiff.mpr ⟨tip_iff.mpr ⟨nye,ey ▸ tz⟩,fun h => hya (mem_sdiff.mp h).1⟩)
  rw [ex,ey,eq]

theorem Cell.unique_contact (u : Cell G U) (cap : GlobalCap G)
    (hw : W ∈ exposedRows G) (hz : Z ∈ exposedRows G)
    (ew : e ∈ edges W) (ez : e ∈ edges Z) (eu : e ⊆ U) : W = Z := by
  have e2 := graph_side (mem_triangles.mp (exposed_iff.mp hw).1) ew
  obtain ⟨A,ha,ea,_⟩ := u.extend (by decide : 2 ≤ 4) e2 eu
  exact cap.one_exposed ha (mem_edges.mpr ⟨ea,e2.card_eq⟩) hw hz ew ez

/-- In particular an originally packed side of a two-contact row cannot be
a tag, whether the closing side is ordinary or belongs to another block. -/
theorem Cell.ordinary (u : Cell G U) (cap : GlobalCap G) (hp : Packing (exposedRows G) P)
    (hw : W ∈ exposedRows G) (hn : W ∉ P) (ew : e ∈ edges W) (ep : e ∈ support P) :
    ¬ e ⊆ U := by
  obtain ⟨Z,hz,ez⟩ := support_iff.mp ep
  exact fun eu => hn ((u.unique_contact cap hw (hp.1 hz) ew ez eu).symm ▸ hz)

theorem exposed_inside_tag (ha : G.IsNClique 4 A) (hw : W ∈ exposedRows G)
    (ew : e ∈ edges W) (ea : e ⊆ A) (hx : x ∈ W) (hxa : x ∈ A) : x ∈ e := by
  by_contra n
  have eq := insert_exclusive (triangles_valid G _ (exposed_iff.mp hw).1) ew hx n
  exact (exposed_iff.mp hw).2 _ ha (by rw [eq]; exact insert_subset hxa ea)

/-- A common outside tip would make a new four-clique on three vertices
of the old one. This argument also handles opposite tags. -/
theorem single_shared_point (cap : GlobalCap G) (ha : G.IsNClique 4 A)
    (alone : ∀ C, G.IsNClique 4 C → ∀ e ∈ edges A, e ∈ edges C → C = A)
    (hw : W ∈ exposedRows G) (hz : Z ∈ exposedRows G) (ne : W ≠ Z)
    (ew : e ∈ edges W) (fz : f ∈ edges Z) (ea : e ⊆ A) (fa : f ⊆ A)
    (hx : x ∈ W) (hx' : x ∈ Z) : x ∈ e ∧ x ∈ f := by
  by_cases xa : x ∈ A
  · exact ⟨exposed_inside_tag ha hw ew ea hx xa,exposed_inside_tag ha hz fz fa hx' xa⟩
  have e2 := (mem_edges.mp ew).2
  have f2 := (mem_edges.mp fz).2
  have diff : f ≠ e := by
    rintro rfl
    exact ne (cap.one_exposed ha (mem_edges.mpr ⟨ea,e2⟩) hw hz ew fz)
  have lt : f ⊂ e ∪ f :=
    ⟨subset_union_right,fun sub => diff (eq_of_subset_of_card_le
      (subset_union_left.trans sub) (by omega)).symm⟩
  have le := card_lt_card lt
  obtain ⟨q,hq,sz⟩ := exists_subset_card_eq (s := e ∪ f) (by omega : 3 ≤ (e ∪ f).card)
  have qa := hq.trans (union_subset ea fa)
  have tri := subset_clique ha qa sz
  have clique : G.IsNClique 4 (insert x q) := by
    apply tri.insert
    intro y hy
    have n : x ≠ y := by rintro rfl; exact xa (qa hy)
    rcases mem_union.mp (hq hy) with ye | yf
    · exact (mem_triangles.mp (exposed_iff.mp hw).1).isClique hx (side_points ew ye) n
    · exact (mem_triangles.mp (exposed_iff.mp hz).1).isClique hx' (side_points fz yf) n
  obtain ⟨g,hg⟩ := edges_nonempty (s := q) (by omega)
  have eq := alone _ clique _ (edges_mono qa hg) (edges_mono (subset_insert x q) hg)
  exact (xa (eq ▸ mem_insert_self x q)).elim

theorem single_separation (cap : GlobalCap G) (ha : G.IsNClique 4 A)
    (alone : ∀ C, G.IsNClique 4 C → ∀ e ∈ edges A, e ∈ edges C → C = A)
    (hw : W ∈ exposedRows G) (hz : Z ∈ exposedRows G) (ne : W ≠ Z)
    (ew : e ∈ edges W) (fz : f ∈ edges Z) (ea : e ⊆ A) (fa : f ⊆ A) :
    Disjoint (edges W) (edges Z) ∧ (Disjoint e f → Disjoint W Z) := by
  have common := fun {x : V} (hx : x ∈ W) (hy : x ∈ Z) =>
    single_shared_point cap ha alone hw hz ne ew fz ea fa hx hy
  constructor
  · apply disjoint_left.mpr
    intro g gw gz
    have ge : g ⊆ e := fun _ h => (common (side_points gw h) (side_points gz h)).1
    exact ne (cap.one_exposed ha (mem_edges.mpr ⟨ge.trans ea,(mem_edges.mp gw).2⟩) hw hz gw gz)
  · intro hd
    exact disjoint_left.mpr fun _ hx hy =>
      disjoint_left.mp hd (common hx hy).1 (common hx hy).2

end Tuza.Overlap
