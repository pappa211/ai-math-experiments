import Research.Base

/-! Frozen private targets. Both declarations below are propositions. -/
namespace Tuza.Overlap
open Finset Tuza.Campaign
universe u

def through {V : Type u} [DecidableEq V] (F : Finset (Finset V)) (e : Finset V) :
    Finset (Finset V) := F.filter fun t => e ∈ edges t

def TheoremA : Prop :=
  ∀ (V : Type u) [Fintype V] [DecidableEq V] (G : SimpleGraph V),
    (∀ e : Finset V, G.IsNClique 2 e → (through (triangles G) e).card ≤ 3) →
    TuzaBound G

def TheoremB : Prop :=
  ∀ (V : Type u) [Fintype V] [DecidableEq V] (G : SimpleGraph V),
    (∀ q : Finset V, ¬ G.IsNClique 4 q) →
    (∃ P : Finset (Finset V), Packing (triangles G) P ∧ P.card = rank G ∧
      ∀ e ∈ support P, (through (triangles G) e).card ≤ 3) →
    TuzaBound G

end Tuza.Overlap
