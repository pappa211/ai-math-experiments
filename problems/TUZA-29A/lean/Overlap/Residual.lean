import Overlap.Fives

/-! The actual exterior family, residual blocks, rank and tag scores. -/
namespace Tuza.Overlap
open Finset Tuza.Campaign
set_option linter.unusedSectionVars false
universe u
variable {V : Type u} [DecidableEq V]
variable {F P Q : Finset (Finset V)} {s t e f g : Finset V}
variable [Fintype V] {G : SimpleGraph V}
variable {A B C U W Z : Finset V} {x y : V}

theorem five_cell (hu : G.IsNClique 5 U) : Cell G U := by
  have sz := hu.card_eq
  obtain ⟨x,hx⟩ := card_pos.mp (show 0 < U.card by omega)
  have sx : (U.erase x).card = 4 := by rw [card_erase_of_mem hx,sz]
  obtain ⟨y,hy⟩ := card_pos.mp (show 0 < (U.erase x).card by omega)
  obtain ⟨n,hy⟩ := mem_erase.mp hy
  have sy : (U.erase y).card = 4 := by rw [card_erase_of_mem hy,sz]
  refine Or.inr ⟨_,_,subset_clique hu (erase_subset _ _) sx,
    subset_clique hu (erase_subset _ _) sy,?_,sz⟩
  ext z
  rw [mem_union,mem_erase,mem_erase]
  constructor
  · intro hz
    by_cases zx : z = x
    · subst z
      exact Or.inr ⟨n.symm,hz⟩
    · exact Or.inl ⟨zx,hz⟩
  · exact fun h => h.elim And.right And.right

noncomputable def blocks (G : SimpleGraph V) : Finset (Finset V) := by
  classical
  exact univ.filter (fun U => Cell G U ∧ ¬ G.IsNClique 5 U)

theorem block_iff : U ∈ blocks G ↔ Cell G U ∧ ¬ G.IsNClique 5 U := by
  classical
  simp [blocks]

noncomputable def insideRows (G : SimpleGraph V) (U : Finset V) :=
  (triangles G).filter (fun t => t ⊆ U)

theorem inside_iff : t ∈ insideRows G U ↔ t ∈ triangles G ∧ t ⊆ U := mem_filter

theorem exposed_rest : exposedRows G ⊆ rest G := by
  intro t ht
  exact rest_iff.mpr ⟨(exposed_iff.mp ht).1,fun _ hu => (five_cell hu).internal ht⟩

theorem block_rest (cap : GlobalCap G) (hu : U ∈ blocks G) : insideRows G U ⊆ rest G := by
  intro t ht
  obtain ⟨u,no⟩ := block_iff.mp hu
  obtain ⟨ht,tu⟩ := inside_iff.mp ht
  refine rest_iff.mpr ⟨ht,?_⟩
  intro A ha ta
  obtain ⟨e,he⟩ := edges_nonempty (s := t) (by rw [triangles_valid G _ ht]; decide)
  have ee := graph_side (mem_triangles.mp ht) he
  have eu := (mem_edges.mp he).1.trans tu
  have ea := (mem_edges.mp he).1.trans ta
  have eq := Subset.antisymm (u.contains (five_cell ha) cap ee eu ea)
    ((five_cell ha).contains u cap ee ea eu)
  exact no (eq.symm ▸ ha)

theorem residual_partition (cap : GlobalCap G) :
    rest G = exposedRows G ∪ (blocks G).biUnion (insideRows G) := by
  apply Subset.antisymm
  · intro t ht
    obtain ⟨tri,out⟩ := rest_iff.mp ht
    by_cases ext : t ∈ exposedRows G
    · exact mem_union_left _ ext
    have bad : ¬ (∀ A, G.IsNClique 4 A → ¬ t ⊆ A) := fun h => ext (exposed_iff.mpr ⟨tri,h⟩)
    push Not at bad
    obtain ⟨A,ha,ta⟩ := bad
    obtain ⟨U,u,au⟩ := cap.cell_of_four ha
    have tu := ta.trans au
    have bu := block_iff.mpr (show Cell G U ∧ ¬ G.IsNClique 5 U from
      ⟨u,fun hu => out _ hu tu⟩)
    exact mem_union_right _ (mem_biUnion.mpr ⟨U,bu,inside_iff.mpr ⟨tri,tu⟩⟩)
  · apply union_subset exposed_rest
    intro t ht
    obtain ⟨U,hu,ht⟩ := mem_biUnion.mp ht
    exact block_rest cap hu ht

theorem residual_cover (cap : GlobalCap G) {blockPay : Finset V → Finset (Finset V)}
    (ext : Covers (exposedRows G) (Q ∪ (blocks G).biUnion blockPay))
    (int : ∀ U ∈ blocks G, Covers (insideRows G U) (blockPay U)) :
    Covers (rest G) (Q ∪ (blocks G).biUnion blockPay) := by
  rw [residual_partition cap]
  intro t ht
  rcases mem_union.mp ht with he | hi
  · exact ext t he
  · obtain ⟨U,hu,ht⟩ := mem_biUnion.mp hi
    obtain ⟨e,he,het⟩ := int _ hu _ ht
    exact ⟨e,mem_union_right _ (mem_biUnion.mpr ⟨U,hu,he⟩),het⟩

noncomputable def taken (G : SimpleGraph V) (P : Finset (Finset V)) (U : Finset V) :=
  graphEdges G U ∩ support P

noncomputable def availableRows (G : SimpleGraph V) (P : Finset (Finset V)) (U : Finset V) :=
  (insideRows G U).filter (fun t => Disjoint (edges t) (taken G P U))

noncomputable def blockLevel (G : SimpleGraph V) (P : Finset (Finset V)) (U : Finset V) :=
  nu (availableRows G P U)

noncomputable def rankScore (G : SimpleGraph V) (P : Finset (Finset V)) :=
  ∑ U ∈ blocks G, blockLevel G P U

noncomputable def tagScore (G : SimpleGraph V) (P : Finset (Finset V)) :=
  ∑ U ∈ blocks G, (taken G P U).card

theorem actual_optimum (G : SimpleGraph V) :
    ∃ P, Frame G (exposedRows G) P ∧ Optimum (exposedRows G) P (rankScore G) (tagScore G) := by
  obtain ⟨P,opt⟩ := optimum_exists (exposedRows G) (rankScore G) (tagScore G)
  exact ⟨P,exposed_frame opt.pack opt.size,opt⟩

theorem inside_edges (ht : t ∈ insideRows G U) : edges t ⊆ graphEdges G U := by
  classical
  obtain ⟨ht,hs⟩ := inside_iff.mp ht
  intro e he
  exact mem_filter.mpr ⟨edges_mono hs he,graph_side (mem_triangles.mp ht) he⟩

theorem original_level (cap : GlobalCap G) (hu : U ∈ blocks G) (P : Finset (Finset V)) :
    Available (rest G) (graphEdges G U) (taken G P U) ∅ (blockLevel G P U) := by
  obtain ⟨L,p,sz⟩ := exists_max_packing (availableRows G P U)
  have sub : availableRows G P U ⊆ insideRows G U := filter_subset _ _
  refine ⟨L,packing_mono (sub.trans (block_rest cap hu)) p,sz,?_,?_⟩
  · intro e he
    obtain ⟨t,ht,het⟩ := support_iff.mp he
    exact inside_edges (sub (p.1 ht)) het
  · apply disjoint_left.mpr
    intro e he h
    obtain ⟨t,ht,het⟩ := support_iff.mp he
    rcases mem_union.mp h with h | h
    · exact disjoint_left.mp (mem_filter.mp (p.1 ht)).2 het h
    · obtain ⟨s,hs,_⟩ := support_iff.mp (mem_inter.mp h).2
      exact notMem_empty _ hs

end Tuza.Overlap
