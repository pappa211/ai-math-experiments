import Overlap.Wings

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

def bars (A B : Finset V) (x y : V) : Finset (Finset V) := {bar A B x, bar B A y}
def doubleBill (A B : Finset V) (z : V) := insert ((A ∩ B).erase z) (bars A B z z)

theorem swap_core (hx : x ∈ A ∩ B) : x ∈ B ∩ A := by rwa [inter_comm]

theorem Double.bars_sub (h : Double G U A B) (hx : x ∈ A ∩ B) (hy : y ∈ A ∩ B) :
    bars A B x y ⊆ wings A B :=
  insert_subset (mem_union_left _ (h.bar_in hx).1)
    (singleton_subset_iff.mpr (mem_union_right _ (h.flip.bar_in (swap_core hy)).1))

theorem Double.bars_size (h : Double G U A B) (hx : x ∈ A ∩ B) (hy : y ∈ A ∩ B) :
    (bars A B x y).card = 2 := card_pair (h.bar_split hx hy)

theorem Double.on_bars (h : Double G U A B) (he : e ∈ wings A B) :
    ∃ z ∈ A ∩ B, e ∈ bars A B z z := by
  rcases mem_union.mp he with a | b
  · obtain ⟨z,hz,rfl⟩ := h.on_bar a
    exact ⟨z,hz,mem_insert_self _ _⟩
  obtain ⟨z,hz,rfl⟩ := h.flip.on_bar b
  exact ⟨z,swap_core hz,by simp [bars]⟩

theorem Double.one (h : Double G U A B) (cap : GlobalCap G) (pk : Packing (exposedRows G) P) :
    1 ≤ blockLevel G P U := by
  obtain ⟨x,hx,n⟩ := exists_mem_notMem_of_card_lt_card
    (show (A ∩ B).card < A.card by rw [h.core,h.left.card_eq]; decide)
  apply (rank_test h.block P).2
  refine Or.inr (Or.inl ⟨rfl,A,x,h.left,by rw [← h.eq]; exact subset_union_left,hx,?_⟩)
  intro e he ea
  by_contra miss
  have eb : e ∈ edges B := by
    have eq : A.erase x = A ∩ B := eq_of_subset_of_card_le
      (show A ∩ B ⊆ A.erase x from fun y hy =>
        mem_erase.mpr ⟨fun e => n (e ▸ hy),(mem_inter.mp hy).1⟩)
      (by rw [card_erase_of_mem hx,h.left.card_eq,h.core]) |>.symm
    have es : e ∈ edges (A.erase x) := mem_edges.mpr ⟨fun y hy => mem_erase.mpr
      ⟨fun e => miss (e ▸ hy),side_points ea hy⟩,(mem_edges.mp ea).2⟩
    rw [eq] at es
    exact edges_mono inter_subset_right es
  exact (mem_union.mp (h.taken_sub cap pk he)).elim
    (fun m => (mem_sdiff.mp m).2 eb) (fun m => (mem_sdiff.mp m).2 ea)

theorem Double.two (h : Double G U A B) (hx : x ∈ A ∩ B) (hy : y ∈ A ∩ B) (ne : x ≠ y)
    (sub : taken G P U ⊆ bars A B x y) : 2 ≤ blockLevel G P U := by
  apply (rank_test h.block P).2
  refine Or.inr (Or.inr ⟨rfl,A,B,x,y,h.left,h.right,h.eq,h.five,hx,hy,ne,
    ⟨(mem_inter.mp hx).1,?_⟩,(mem_inter.mp hy).2,?_⟩)
  · intro e he ea
    rcases mem_insert.mp (sub he) with rfl | h'
    · exact (h.bar_in hx).2
    rw [mem_singleton.mp h'] at ea
    exact ((mem_sdiff.mp (h.flip.bar_in (swap_core hy)).1).2 ea).elim
  intro e he eb
  rcases mem_insert.mp (sub he) with rfl | h'
  · exact ((mem_sdiff.mp (h.bar_in hx).1).2 eb).elim
  rw [mem_singleton.mp h']
  exact (h.flip.bar_in (swap_core hy)).2

theorem Double.low (h : Double G U A B) (cap : GlobalCap G) (pk : Packing (exposedRows G) P)
    (low : blockLevel G P U < 2) : 2 ≤ (taken G P U).card := by
  by_contra! n
  have small : (taken G P U).card ≤ 1 := by omega
  have alt : ∀ x : V, ∃ y ∈ A ∩ B, x ≠ y := by
    intro x
    obtain ⟨y,hy,m⟩ := exists_mem_notMem_of_card_lt_card
      (show ({x} : Finset V).card < (A ∩ B).card by rw [h.core,card_singleton]; decide)
    exact ⟨y,hy,fun e => m (mem_singleton.mpr e.symm)⟩
  apply not_le_of_gt low
  by_cases nil : taken G P U = ∅
  · obtain ⟨x,hx⟩ := card_pos.mp (show 0 < (A ∩ B).card by rw [h.core]; decide)
    obtain ⟨y,hy,ne⟩ := alt x
    exact h.two hx hy ne (by rw [nil]; exact empty_subset _)
  obtain ⟨e,he⟩ := nonempty_of_ne_empty nil
  obtain ⟨z,hz,c⟩ := h.on_bars (h.taken_sub cap pk he)
  obtain ⟨y,hy,ne⟩ := alt z
  rcases mem_insert.mp c with eq | eq
  · apply h.two hz hy ne
    exact fun f hf => mem_insert.mpr (Or.inl ((card_le_one_iff.mp small hf he).trans eq))
  apply h.two hy hz ne.symm
  exact fun f hf => mem_insert.mpr (Or.inr ((card_le_one_iff.mp small hf he).symm ▸ eq))

theorem Double.cover (h : Double G U A B) (hz : z ∈ A ∩ B) :
    Covers (insideRows G U) (doubleBill A B z) ∧ (doubleBill A B z).card ≤ 3 := by
  constructor
  · intro t ht
    obtain ⟨tri,tu⟩ := inside_iff.mp ht
    rw [← h.eq] at tu
    have ts := triangles_valid G _ tri
    rcases union_clique_cases h.left h.right (h.eq.symm ▸ h.five) (mem_triangles.mp tri) tu with ta | tb | bad
    · obtain ⟨e,he,et⟩ := opp_cover h.left.card_eq (h.cross hz) _ (face_iff.mpr ⟨ta,ts⟩)
      exact ⟨e,(show opp A ((A ∩ B).erase z) ⊆ doubleBill A B z by
        simp [opp,doubleBill,bars,bar]) he,et⟩
    · obtain ⟨e,he,et⟩ := opp_cover h.right.card_eq (h.flip.cross (swap_core hz)) _
        (face_iff.mpr ⟨tb,ts⟩)
      exact ⟨e,(show opp B ((B ∩ A).erase z) ⊆ doubleBill A B z by
        simp [opp,doubleBill,bars,bar,inter_comm B A]) he,et⟩
    exact ((block_iff.mp h.block).2 (h.eq ▸ bad)).elim
  exact (card_insert_le _ _).trans (by rw [h.bars_size hz hz])

end Tuza.Overlap
