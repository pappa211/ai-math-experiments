import Overlap.Statements

/-! Original-graph interpretation and the two incidence budgets. -/
namespace Tuza.Overlap
open Finset Tuza.Campaign
set_option linter.unusedSectionVars false
universe u
variable {V : Type u} [DecidableEq V]
variable {F P Q : Finset (Finset V)} {s t e f g : Finset V}

@[simp] theorem mem_through : t ∈ through F e ↔ t ∈ F ∧ e ∈ edges t := mem_filter

theorem support_iff : e ∈ support P ↔ ∃ t ∈ P, e ∈ edges t := mem_biUnion

theorem owner_cap_iff :
    (∀ e ∈ support P, (through F e).card ≤ 3) ↔
      (∀ t ∈ P, ∀ e ∈ edges t, (through F e).card ≤ 3) := by
  constructor
  · exact fun h t ht e he => h e (support_iff.mpr ⟨t, ht, he⟩)
  · intro h e he
    obtain ⟨t, ht, he⟩ := support_iff.mp he
    exact h t ht e he

theorem cap_after_owner (hP : Packing F P)
    (cap : ∀ e ∈ support P, (through F e).card ≤ 3) (hs : s ∈ P) (he : e ∈ edges s) :
    ((through F e).erase s).card ≤ 2 := by
  have h := owner_cap_iff.mp cap s hs e he
  rw [card_erase_of_mem (mem_through.mpr ⟨hP.1 hs, he⟩)]
  omega

theorem cap_after_page (hP : Packing F P)
    (cap : ∀ e ∈ support P, (through F e).card ≤ 3) (hs : s ∈ P) (he : e ∈ edges s)
    (ht : t ∈ F) (htp : t ∉ P) (het : e ∈ edges t) :
    (((through F e).erase s).erase t).card ≤ 1 := by
  have h := cap_after_owner hP cap hs he
  have hne : t ≠ s := by rintro rfl; contradiction
  rw [card_erase_of_mem (mem_erase.mpr ⟨hne, mem_through.mpr ⟨ht, het⟩⟩)]
  omega

section Graph
variable [Fintype V] {G : SimpleGraph V}

theorem multiplicity (h : G.IsNClique 2 e) :
    through (triangles G) e = (triangles G).filter (fun t => e ⊆ t) := by
  ext t
  simp only [mem_through, mem_filter, mem_edges, h.card_eq, and_true]

theorem original_graph_cap_iff :
    (∀ e : Finset V, G.IsNClique 2 e → (through (triangles G) e).card ≤ 3) ↔
      (∀ e ∈ support (triangles G), (through (triangles G) e).card ≤ 3) := by
  constructor
  · exact fun h e he => h e (supported_edge_is_graph_edge he)
  · intro h e _
    by_cases he : e ∈ support (triangles G)
    · exact h e he
    · have h0 : through (triangles G) e = ∅ := by
        apply eq_empty_of_forall_notMem
        intro t ht
        exact he (support_iff.mpr ⟨t, mem_through.mp ht⟩)
      simp [h0]

theorem max_iff (hp : Packing (triangles G) P) :
    P.card = rank G ↔ ∀ Q, Packing (triangles G) Q → Q.card ≤ P.card := by
  constructor
  · intro h Q hQ
    rw [h]
    exact packing_card_le hQ
  · intro h
    obtain ⟨Q, hQ, heq⟩ := exists_max_packing (triangles G)
    exact le_antisymm (packing_card_le hp) (heq ▸ h Q hQ : nu (triangles G) ≤ P.card)

theorem cover_iff : TuzaBound G ↔
    ∃ C, Covers (triangles G) C ∧ (∀ e ∈ C, G.IsNClique 2 e) ∧ C.card ≤ 2 * rank G := by
  constructor
  · intro h
    obtain ⟨C, hc, he, hg⟩ := graph_min_cover G
    exact ⟨C,hc,hg,he.le.trans h⟩
  · rintro ⟨C,hc,_,hle⟩
    exact (tau_le_card hc).trans hle

theorem no_four_iff : (∀ q : Finset V, ¬ G.IsNClique 4 q) ↔ G.CliqueFree 4 := Iff.rfl

end Graph
end Tuza.Overlap
