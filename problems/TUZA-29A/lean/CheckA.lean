import Overlap.TheoremA

/- A second formulation of the target with all multiplicities counted
before any graph modifications. The requested existential output below
uses only cliques of the original graph. -/
open Finset Tuza
universe u

theorem exactA :
  ∀ (V : Type u) [Fintype V] [DecidableEq V] (G : SimpleGraph V),
    (∀ e : Finset V, G.IsNClique 2 e →
      ((triangles G).filter (fun T => e ∈ T.powersetCard 2)).card ≤ 3) →
    tau (triangles G) ≤ 2 * nu (triangles G) :=
  Tuza.Overlap.theoremA

theorem concreteA {V : Type u} [Fintype V] [DecidableEq V] (G : SimpleGraph V)
    (cap : ∀ e : Finset V, G.IsNClique 2 e →
      ((triangles G).filter (fun T => e ⊆ T)).card ≤ 3) :
    ∃ P C : Finset (Finset V),
      (∀ T ∈ P, G.IsNClique 3 T) ∧
      (∀ T ∈ P, ∀ U ∈ P, T ≠ U → Disjoint (T.powersetCard 2) (U.powersetCard 2)) ∧
      (∀ Q, Packing (triangles G) Q → Q.card ≤ P.card) ∧
      (∀ e ∈ C, G.IsNClique 2 e) ∧
      (∀ T : Finset V, G.IsNClique 3 T → ∃ e ∈ C, e ⊆ T) ∧ C.card ≤ 2 * P.card := by
  have bound := Tuza.Overlap.theoremA V G (by
    intro e he
    rw [Tuza.Overlap.multiplicity he]
    exact cap e he)
  obtain ⟨P,p,sz⟩ := exists_max_packing (triangles G)
  obtain ⟨C,cov,ge,cost⟩ := Tuza.Overlap.cover_iff.mp bound
  refine ⟨P,C,fun _ h => mem_triangles.mp (p.1 h),p.2,(Tuza.Overlap.max_iff p).mp sz,
    ge,?_,by rw [sz]; exact cost⟩
  intro T hT
  obtain ⟨e,he,k⟩ := cov _ (mem_triangles.mpr hT)
  exact ⟨e,he,(mem_edges.mp k).1⟩

set_option pp.universes true
#print Tuza.Overlap.TheoremA
#print Tuza.Overlap.theoremA
#check exactA
#check concreteA
set_option pp.universes false
#print axioms Tuza.Overlap.theoremA
#print axioms exactA
#print axioms concreteA
