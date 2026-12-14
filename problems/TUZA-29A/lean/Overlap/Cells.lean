import Overlap.Clique

/-! Maximal blocks in the graph. Blocks may share vertices. Their graph
edges are disjoint, and their internal triangles exhaust all nonexposed rows. -/
namespace Tuza.Overlap
open Finset Tuza.Campaign
set_option linter.unusedSectionVars false
universe u
variable {V : Type u} [DecidableEq V]
variable {F P Q : Finset (Finset V)} {s t e f g : Finset V}
variable [Fintype V] {G : SimpleGraph V}
variable {A B C U W Z : Finset V} {x y : V}

theorem five_cross (ha : G.IsNClique 4 A) (hb : G.IsNClique 4 B) (hu : (A ∪ B).card = 5)
    (hx : x ∈ A) (hxb : x ∉ B) (hy : y ∈ B) (hya : y ∉ A) (adj : G.Adj x y) :
    G.IsNClique 5 (A ∪ B) := by
  have ua : A ∪ B = insert y A :=
    (eq_of_subset_of_card_le (insert_subset (mem_union_right A hy) subset_union_left)
      (by rw [hu,card_insert_of_notMem hya,ha.card_eq])).symm
  have ub : A ∪ B = insert x B :=
    (eq_of_subset_of_card_le (insert_subset (mem_union_left B hx) subset_union_right)
      (by rw [hu,card_insert_of_notMem hxb,hb.card_eq])).symm
  rw [ua]
  apply ha.insert
  intro v hv
  have hv' : v ∈ insert x B := ub ▸ mem_union_left B hv
  rcases mem_insert.mp hv' with eq | h
  · exact eq.symm ▸ adj.symm
  · exact hb.isClique hy h (by rintro rfl; contradiction)

theorem union_clique_cases {n : ℕ} (ha : G.IsNClique 4 A) (hb : G.IsNClique 4 B)
    (hu : (A ∪ B).card = 5) (ht : G.IsNClique n t) (hs : t ⊆ A ∪ B) :
    t ⊆ A ∨ t ⊆ B ∨ G.IsNClique 5 (A ∪ B) := by
  by_cases ta : t ⊆ A
  · exact Or.inl ta
  by_cases tb : t ⊆ B
  · exact Or.inr (Or.inl tb)
  obtain ⟨x,hx,xb⟩ := not_subset.mp tb
  obtain ⟨y,hy,ya⟩ := not_subset.mp ta
  have xa := (mem_union.mp (hs hx)).resolve_right xb
  have yb := (mem_union.mp (hs hy)).resolve_left ya
  exact Or.inr (Or.inr (five_cross ha hb hu xa xb yb ya
    (ht.isClique hx hy (by rintro rfl; contradiction))))

/-- A single, or the union of two adjacent four-cliques. If the latter
is not complete, then its only missing edge joins the two exclusive points. -/
def Cell (G : SimpleGraph V) (U : Finset V) : Prop :=
  (G.IsNClique 4 U ∧ ∀ C, G.IsNClique 4 C → ∀ e ∈ edges U, e ∈ edges C → C = U) ∨
  ∃ A B, G.IsNClique 4 A ∧ G.IsNClique 4 B ∧ U = A ∪ B ∧ U.card = 5

theorem GlobalCap.cell_of_four (cap : GlobalCap G) (ha : G.IsNClique 4 A) :
    ∃ U, Cell G U ∧ A ⊆ U := by
  by_cases single : ∀ C, G.IsNClique 4 C → ∀ e ∈ edges A, e ∈ edges C → C = A
  · exact ⟨A,Or.inl ⟨ha,single⟩,Subset.rfl⟩
  push Not at single
  obtain ⟨B,hb,e,he,hf,ne⟩ := single
  exact ⟨A ∪ B,Or.inr ⟨A,B,ha,hb,rfl,(cap.shared ha hb ne.symm he hf).1⟩,subset_union_left⟩

theorem Cell.size (u : Cell G U) : U.card = 4 ∨ U.card = 5 := by
  rcases u with ⟨h,_⟩ | ⟨_,_,_,_,_,sz⟩
  · exact Or.inl h.card_eq
  · exact Or.inr sz

theorem Cell.seal (u : Cell G U) (cap : GlobalCap G)
    (hc : G.IsNClique 4 C) (eU : e ∈ edges U) (ec : e ∈ edges C) : C ⊆ U := by
  rcases u with ⟨_,only⟩ | ⟨A,B,ha,hb,rfl,sz⟩
  · exact (only C hc e eU ec).subset
  rcases union_clique_cases ha hb sz (graph_side hc ec) (mem_edges.mp eU).1 with ea | eb | five
  · exact cap.sealed ha hb sz hc (mem_edges.mpr ⟨ea,(mem_edges.mp eU).2⟩) ec
  · rw [union_comm]
    rw [union_comm] at sz
    exact cap.sealed hb ha sz hc (mem_edges.mpr ⟨eb,(mem_edges.mp eU).2⟩) ec
  · simpa only [union_idempotent] using
      cap.saturated five five (by simpa only [union_idempotent] using five.card_eq) eU eU hc ec

theorem Cell.extend (u : Cell G U) {n : ℕ} (hn : n ≤ 4) (ht : G.IsNClique n t) (hs : t ⊆ U) :
    ∃ Q, G.IsNClique 4 Q ∧ t ⊆ Q ∧ Q ⊆ U := by
  rcases u with ⟨h,_⟩ | ⟨A,B,ha,hb,rfl,sz⟩
  · exact ⟨_,h,hs,Subset.rfl⟩
  rcases union_clique_cases ha hb sz ht hs with ea | eb | five
  · exact ⟨_,ha,ea,subset_union_left⟩
  · exact ⟨_,hb,eb,subset_union_right⟩
  obtain ⟨Q,sub,inU,hq⟩ := exists_subsuperset_card_eq hs (ht.card_eq.le.trans hn) (by omega)
  exact ⟨Q,subset_clique five inU hq,sub,inU⟩

theorem Cell.internal (u : Cell G U) (hw : W ∈ exposedRows G) : ¬ W ⊆ U := by
  intro hs
  obtain ⟨ha,out⟩ := exposed_iff.mp hw
  obtain ⟨Q,hq,sub,_⟩ := u.extend (by decide : 3 ≤ 4) (mem_triangles.mp ha) hs
  exact out Q hq sub

theorem Cell.contains (u : Cell G U) (v : Cell G B) (cap : GlobalCap G)
    (he : G.IsNClique 2 e) (eu : e ⊆ U) (eb : e ⊆ B) : U ⊆ B := by
  obtain ⟨Q,hq,eq,qu⟩ := u.extend (by decide : 2 ≤ 4) he eu
  have qb : Q ⊆ B := v.seal cap hq (mem_edges.mpr ⟨eb,he.card_eq⟩) (mem_edges.mpr ⟨eq,he.card_eq⟩)
  intro x hx
  have x1 : G.IsNClique 1 {x} := by
    constructor
    · intro a ha b hb ne
      exact (ne ((mem_singleton.mp ha).trans (mem_singleton.mp hb).symm)).elim
    · exact card_singleton _
  obtain ⟨C,hc,sx,cu⟩ := u.extend (by decide : 1 ≤ 4) x1 (singleton_subset_iff.mpr hx)
  have size := u.size
  have le := card_le_card (union_subset qu cu)
  have hi := card_union_add_card_inter Q C
  rw [hq.card_eq,hc.card_eq] at hi
  obtain ⟨f,hf⟩ := edges_nonempty (s := Q ∩ C) (by omega)
  have fb : f ∈ edges B := edges_mono (inter_subset_left.trans qb) hf
  have fc : f ∈ edges C := edges_mono inter_subset_right hf
  exact v.seal cap hc fb fc (singleton_subset_iff.mp sx)

noncomputable def graphEdges (G : SimpleGraph V) (U : Finset V) : Finset (Finset V) := by
  classical
  exact (edges U).filter (G.IsNClique 2)

theorem Cell.disjoint (u : Cell G U) (v : Cell G B) (cap : GlobalCap G) (ne : U ≠ B) :
    Disjoint (graphEdges G U) (graphEdges G B) := by
  classical
  apply disjoint_left.mpr
  intro e eu eb
  obtain ⟨hu,he⟩ := mem_filter.mp eu
  obtain ⟨hb,_⟩ := mem_filter.mp eb
  have su := (mem_edges.mp hu).1
  have sb := (mem_edges.mp hb).1
  exact ne (Subset.antisymm (u.contains v cap he su sb) (v.contains u cap he sb su))

/-- Exact edge partition, with existence and uniqueness of a cell. -/
theorem GlobalCap.partition (cap : GlobalCap G) (he : G.IsNClique 2 e) :
    (∃ A, G.IsNClique 4 A ∧ e ⊆ A) ↔ ∃! U, Cell G U ∧ e ⊆ U := by
  constructor
  · rintro ⟨A,ha,ea⟩
    obtain ⟨U,u,au⟩ := cap.cell_of_four ha
    have eu := ea.trans au
    exact ⟨U,⟨u,eu⟩,fun B hh => Subset.antisymm
      (hh.1.contains u cap he hh.2 eu) (u.contains hh.1 cap he eu hh.2)⟩
  · rintro ⟨U,⟨u,eu⟩,_⟩
    obtain ⟨A,ha,ea,_⟩ := u.extend (by decide : 2 ≤ 4) he eu
    exact ⟨A,ha,ea⟩

theorem Cell.one_tag (u : Cell G U) (hw : W ∈ exposedRows G)
    (he : e ∈ edges W) (hf : f ∈ edges W) (eu : e ⊆ U) (fu : f ⊆ U) : e = f := by
  by_contra ne
  apply u.internal hw
  rw [← two_sides (triangles_valid G _ (exposed_iff.mp hw).1) he hf ne]
  exact union_subset eu fu

end Tuza.Overlap
