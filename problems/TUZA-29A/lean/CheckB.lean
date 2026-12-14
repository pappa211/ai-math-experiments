import Overlap.TheoremB

/- A second formulation of the target, compiled in a clean isolated source tree.
The graph and extremal notions are written out to expose scope and polarity. -/
open Finset Tuza
universe u

theorem exactB :
  ∀ (V : Type u) [Fintype V] [DecidableEq V] (G : SimpleGraph V),
    (∀ Q : Finset V, ¬ G.IsNClique 4 Q) →
    (∃ P : Finset (Finset V),
      (P ⊆ triangles G ∧ ∀ T ∈ P, ∀ U ∈ P, T ≠ U →
        Disjoint (T.powersetCard 2) (U.powersetCard 2)) ∧
      P.card = nu (triangles G) ∧
      ∀ e ∈ P.biUnion (fun T => T.powersetCard 2),
        ((triangles G).filter (fun T => e ∈ T.powersetCard 2)).card ≤ 3) →
    tau (triangles G) ≤ 2 * nu (triangles G) :=
  Tuza.Overlap.theoremB

/-- Check the equivalent witness form. All competitors are arbitrary
packings. Counts use vertex inclusion and the output contains graph edges. -/
theorem concreteB {V : Type u} [Fintype V] [DecidableEq V] (G : SimpleGraph V)
    (hk : G.CliqueFree 4) (P : Finset (Finset V)) (p : Packing (triangles G) P)
    (maximalSize : ∀ R, Packing (triangles G) R → R.card ≤ P.card)
    (cap : ∀ T ∈ P, ∀ e ∈ edges T, ((triangles G).filter (fun U => e ⊆ U)).card ≤ 3) :
    ∃ C : Finset (Finset V), (∀ e ∈ C, G.IsNClique 2 e) ∧
      (∀ T : Finset V, G.IsNClique 3 T → ∃ e ∈ C, e ⊆ T) ∧ C.card ≤ 2 * P.card := by
  have size := (Tuza.Overlap.max_iff p).mpr maximalSize
  have count : ∀ e ∈ support P, (Tuza.Overlap.through (triangles G) e).card ≤ 3 := by
    intro e he
    obtain ⟨T,hT,h⟩ := Tuza.Overlap.support_iff.mp he
    have graph := supported_edge_is_graph_edge (Tuza.Overlap.support_iff.mpr ⟨T,p.1 hT,h⟩)
    rw [Tuza.Overlap.multiplicity graph]
    exact cap T hT e h
  have bound := Tuza.Overlap.theoremB V G hk ⟨P,p,size,count⟩
  obtain ⟨C,hc,g,cost⟩ := Tuza.Overlap.cover_iff.mp bound
  refine ⟨C,g,?_,by rwa [size]⟩
  intro T hT
  obtain ⟨e,he,k⟩ := hc _ (mem_triangles.mpr hT)
  exact ⟨e,he,(mem_edges.mp k).1⟩

set_option pp.universes true
#print Tuza.Overlap.TheoremB
#print Tuza.Overlap.theoremB
#check exactB
#check concreteB
set_option pp.universes false
#print axioms Tuza.Overlap.theoremB
#print axioms exactB
#print axioms concreteB
