import Overlap.TheoremA
import Overlap.TheoremB

/-! Deleting all sides of multiplicity at least four, simultaneously. -/
namespace Tuza.Overlap
open Finset Tuza.Campaign
universe u
variable {V : Type u} [Fintype V] [DecidableEq V] (G : SimpleGraph V)

noncomputable def heavy : Finset (Finset V) :=
  (support (triangles G)).filter fun e => 4 ≤ (through (triangles G) e).card

theorem mem_heavy (e : Finset V) :
    e ∈ heavy G ↔ G.IsNClique 2 e ∧ 4 ≤ (through (triangles G) e).card := by
  constructor
  · intro h
    exact ⟨supported_edge_is_graph_edge (mem_filter.mp h).1, (mem_filter.mp h).2⟩
  · rintro ⟨_,h⟩
    obtain ⟨t,ht⟩ := card_pos.mp (show 0 < (through (triangles G) e).card by omega)
    exact mem_filter.mpr ⟨support_iff.mpr ⟨t,mem_through.mp ht⟩,h⟩

noncomputable abbrev lightGraph := cut G (heavy G)
noncomputable abbrev dropRank := rank G - rank (lightGraph G)

theorem light_original_cap (e : Finset V) (he : e ∈ support (triangles (lightGraph G))) :
    (through (triangles G) e).card ≤ 3 := by
  obtain ⟨t,ht,het⟩ := support_iff.mp he
  have p := survives_cut.mp ht
  have ge := supported_edge_is_graph_edge (support_iff.mpr ⟨t,p.1,het⟩)
  by_contra! h
  exact disjoint_left.mp p.2 het ((mem_heavy G e).mpr ⟨ge,h⟩)

/-- The same maximum avoids every heavy edge. -/
theorem light_witness (h : dropRank G = 0) :
    ∃ P, Packing (triangles G) P ∧ P.card = rank G ∧
      Disjoint (support P) (heavy G) ∧
      ∀ e ∈ support P, (through (triangles G) e).card ≤ 3 := by
  obtain ⟨P,p,hp⟩ := exists_max_packing (triangles (lightGraph G))
  have le : lightGraph G ≤ G := cut_le ..
  have eq : rank (lightGraph G) = rank G :=
    le_antisymm (rank_mono le) (Nat.sub_eq_zero_iff_le.mp h)
  refine ⟨P,packing_mono (triangles_mono_graph le) p,hp.trans eq,disjoint_left.mpr ?_,?_⟩
  · intro e he
    obtain ⟨t,ht,het⟩ := support_iff.mp he
    exact disjoint_left.mp (survives_cut.mp (p.1 ht)).2 het
  · intro e he
    obtain ⟨t,ht,het⟩ := support_iff.mp he
    exact light_original_cap G e (support_iff.mpr ⟨t,p.1 ht,het⟩)

theorem zero_drop (hk : G.CliqueFree 4) (h : dropRank G = 0) : TuzaBound G := by
  obtain ⟨P,p,sz,_,cap⟩ := light_witness G h
  exact theoremB V G hk ⟨P,p,sz,cap⟩

/-- Write the bound additively to avoid truncated subtraction. -/
theorem heavy_bound : cost G + 2 * dropRank G ≤ 2 * rank G + (heavy G).card := by
  have le : lightGraph G ≤ G := cut_le ..
  have b : cost (lightGraph G) ≤ 2 * rank (lightGraph G) := by
    apply theoremA V (lightGraph G)
    apply original_graph_cap_iff.mpr
    intro e he
    apply le_trans _ (light_original_cap G e he)
    exact card_le_card (filter_subset_filter _ (triangles_mono_graph le))
  have add : cost G ≤ cost (lightGraph G) + (heavy G).card := pay G (heavy G)
  have mono := rank_mono le
  unfold dropRank
  omega

theorem heavy_necessary (hk : G.CliqueFree 4) (bad : ¬ TuzaBound G) :
    1 ≤ dropRank G ∧ 2 * dropRank G + 1 ≤ (heavy G).card := by
  have nz : dropRank G ≠ 0 := fun h => bad (zero_drop G hk h)
  have b := heavy_bound G
  unfold TuzaBound at bad
  omega

theorem at_most_two_heavy (hk : G.CliqueFree 4) (h : (heavy G).card ≤ 2) :
    TuzaBound G := by
  by_contra bad
  obtain ⟨pos,lower⟩ := heavy_necessary G hk bad
  omega

end Tuza.Overlap
