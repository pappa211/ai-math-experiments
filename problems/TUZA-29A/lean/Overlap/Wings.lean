import Overlap.SingleFund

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

structure Double (G : SimpleGraph V) (U A B : Finset V) : Prop where
  block : U ∈ blocks G
  left : G.IsNClique 4 A
  right : G.IsNClique 4 B
  eq : A ∪ B = U
  five : U.card = 5

def wing (A B : Finset V) := edges A \ edges B
def wings (A B : Finset V) := wing A B ∪ wing B A
def bar (A B : Finset V) (x : V) := A \ (A ∩ B).erase x

theorem Double.flip (h : Double G U A B) : Double G U B A :=
  ⟨h.block,h.right,h.left,(union_comm _ _).trans h.eq,h.five⟩

theorem Double.core (h : Double G U A B) : (A ∩ B).card = 3 := by
  have eq := card_union_add_card_inter A B
  rw [h.eq,h.five,h.left.card_eq,h.right.card_eq] at eq
  omega

theorem Double.choose (h : Double G U A B) (he : e ∈ graphEdges G U) :
    e ∈ edges A ∨ e ∈ edges B := by
  obtain ⟨eu,cl⟩ := graph_iff.mp he
  have sub := (mem_edges.mp eu).1
  rw [← h.eq] at sub
  rcases union_clique_cases h.left h.right (h.eq.symm ▸ h.five) cl sub with a | b | bad
  · exact Or.inl (mem_edges.mpr ⟨a,cl.card_eq⟩)
  · exact Or.inr (mem_edges.mpr ⟨b,cl.card_eq⟩)
  exact ((block_iff.mp h.block).2 (h.eq ▸ bad)).elim

theorem Double.taken_sub (h : Double G U A B) (cap : GlobalCap G) (pk : Packing (exposedRows G) P) :
    Tuza.Overlap.taken G P U ⊆ wings A B := by
  intro e he
  obtain ⟨eu,ep⟩ := mem_inter.mp he
  obtain ⟨t,ht,et⟩ := support_iff.mp ep
  have no : e ∈ edges A → e ∉ edges B := by
    intro ea eb
    have sub := cap.saturated h.left h.right (h.eq.symm ▸ h.five) ea eb
      (mem_triangles.mp (ext_tri (pk.1 ht))) et
    exact (block_iff.mp h.block).1.internal (pk.1 ht) (h.eq ▸ sub)
  rcases h.choose eu with ea | eb
  · exact mem_union_left _ (mem_sdiff.mpr ⟨ea,no ea⟩)
  exact mem_union_right _ (mem_sdiff.mpr ⟨eb,fun ea => no ea eb⟩)

theorem Double.wing_size (h : Double G U A B) : (wing A B).card = 3 := by
  have eq : edges A ∩ edges B = edges (A ∩ B) := by
    ext e
    simp only [mem_inter,mem_edges,subset_inter_iff]
    tauto
  rw [wing,card_sdiff,inter_comm,eq,edges_size h.core,edges,card_powersetCard,h.left.card_eq]
  decide

theorem Double.wings_size (h : Double G U A B) : (wings A B).card = 6 := by
  have sep : Disjoint (wing A B) (wing B A) := disjoint_left.mpr fun _ a b =>
    (mem_sdiff.mp a).2 (mem_sdiff.mp b).1
  rw [wings,card_union_of_disjoint sep,h.wing_size,h.flip.wing_size]

theorem Double.wings_sub (h : Double G U A B) : wings A B ⊆ graphEdges G U := by
  intro e he
  apply graph_iff.mpr
  rw [← h.eq]
  rcases mem_union.mp he with a | b
  · have ea := (mem_sdiff.mp a).1
    exact ⟨edges_mono subset_union_left ea,graph_side h.left ea⟩
  have eb := (mem_sdiff.mp b).1
  exact ⟨edges_mono subset_union_right eb,graph_side h.right eb⟩

theorem Double.cross (h : Double G U A B) (hx : x ∈ A ∩ B) :
    (A ∩ B).erase x ∈ edges A := by
  exact mem_edges.mpr ⟨(erase_subset _ _).trans inter_subset_left,
    by rw [card_erase_of_mem hx,h.core]⟩

theorem Double.bar_in (h : Double G U A B) (hx : x ∈ A ∩ B) :
    bar A B x ∈ wing A B ∧ x ∈ bar A B x := by
  have ea := opp_edge h.left.card_eq (h.cross hx)
  refine ⟨mem_sdiff.mpr ⟨ea,?_⟩,mem_sdiff.mpr ⟨(mem_inter.mp hx).1,notMem_erase _ _⟩⟩
  intro eb
  have sub : A ⊆ A ∩ B := by
    intro a ha
    refine mem_inter.mpr ⟨ha,?_⟩
    by_cases hm : a ∈ (A ∩ B).erase x
    · exact (mem_inter.mp (mem_erase.mp hm).2).2
    exact side_points eb (mem_sdiff.mpr ⟨ha,hm⟩)
  have le := card_le_card sub
  rw [h.core,h.left.card_eq] at le
  omega

theorem Double.bar_only (h : Double G U A B) (he : e ∈ wing A B)
    (hx : x ∈ A ∩ B) (xe : x ∈ e) : e = bar A B x := by
  obtain ⟨ea,en⟩ := mem_sdiff.mp he
  apply eq_of_subset_of_card_le
  · intro y hy
    refine mem_sdiff.mpr ⟨side_points ea hy,?_⟩
    intro h'
    obtain ⟨ne,hy'⟩ := mem_erase.mp h'
    apply en
    have eq := eq_of_subset_of_card_le (insert_subset hy (singleton_subset_iff.mpr xe))
      (by rw [card_pair ne,(mem_edges.mp ea).2])
    rw [← eq]
    exact side_pair (mem_inter.mp hy').2 (mem_inter.mp hx).2 ne
  rw [(mem_edges.mp (mem_sdiff.mp (h.bar_in hx).1).1).2,(mem_edges.mp ea).2]

theorem Double.on_bar (h : Double G U A B) (he : e ∈ wing A B) :
    ∃ x ∈ A ∩ B, e = bar A B x := by
  have ea := (mem_sdiff.mp he).1
  have le := card_le_card (union_subset (mem_edges.mp ea).1 (inter_subset_left (s₁ := A) (s₂ := B)))
  rw [h.left.card_eq] at le
  have c := card_union_add_card_inter e (A ∩ B)
  rw [(mem_edges.mp ea).2,h.core] at c
  obtain ⟨x,hx⟩ := card_pos.mp (show 0 < (e ∩ (A ∩ B)).card by omega)
  obtain ⟨xe,hx⟩ := mem_inter.mp hx
  exact ⟨x,hx,h.bar_only he hx xe⟩

theorem Double.bar_ne (h : Double G U A B) (hx : x ∈ A ∩ B) (_hy : y ∈ A ∩ B)
    (ne : x ≠ y) : bar A B x ≠ bar A B y := by
  intro eq
  have hx' := (h.bar_in hx).2
  rw [eq] at hx'
  exact (mem_sdiff.mp hx').2 (mem_erase.mpr ⟨ne,hx⟩)

theorem Double.bar_split (h : Double G U A B) (hx : x ∈ A ∩ B) (hy : y ∈ A ∩ B) :
    bar A B x ≠ bar B A y := by
  intro eq
  have d := (mem_sdiff.mp (h.bar_in hx).1).2
  rw [eq] at d
  exact d (mem_sdiff.mp (h.flip.bar_in (by rw [inter_comm]; exact hy)).1).1

end Tuza.Overlap
