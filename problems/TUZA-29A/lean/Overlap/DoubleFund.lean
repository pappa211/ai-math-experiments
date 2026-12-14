import Overlap.DoubleCover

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

theorem Double.four (h : Double G U A B) (hx : x ∈ A ∩ B) (hy : y ∈ A ∩ B) (ne : x ≠ y)
    (hz : z ∈ A ∩ B) :
    3 ≤ (bars A B x y ∪ bars A B z z).card ∧
    (z ≠ x → z ≠ y → 4 ≤ (bars A B x y ∪ bars A B z z).card) := by
  have hit : bar A B x ∈ bars A B z z → x = z := by
    intro m
    rcases mem_insert.mp m with m | m
    · exact by_contra fun n => h.bar_ne hx hz n m
    exact (h.bar_split hx hz (mem_singleton.mp m)).elim
  have hit' : bar B A y ∈ bars A B z z → y = z := by
    intro m
    rcases mem_insert.mp m with m | m
    · exact (h.bar_split hz hy m.symm).elim
    exact by_contra fun n => h.flip.bar_ne (swap_core hy) (swap_core hz) n (mem_singleton.mp m)
  constructor
  · have ss : bars A B z z ⊂ bars A B x y ∪ bars A B z z := by
      refine ⟨subset_union_right,fun sub => ne ?_⟩
      have le : bars A B x y ⊆ bars A B z z := subset_union_left.trans sub
      exact (hit (le (mem_insert_self _ _))).trans (hit' (le (by simp [bars]))).symm
    have sz := card_lt_card ss
    rw [h.bars_size hz hz] at sz
    exact sz
  intro zx zy
  have dis : Disjoint (bars A B x y) (bars A B z z) := by
    apply disjoint_left.mpr
    intro e m n
    rcases mem_insert.mp m with rfl | m
    · exact zx (hit n).symm
    rw [mem_singleton.mp m] at n
    exact zy (hit' n).symm
  rw [card_union_of_disjoint dis,h.bars_size hx hy,h.bars_size hz hz]

variable {alloc : Finset (Finset V)}

theorem Double.funded_high (h : Double G U A B) (p : Peak G P) (aw : Award G P U alloc)
    (high : blockLevel G P U = 2) (hx : x ∈ A ∩ B) (hy : y ∈ A ∩ B) (ne : x ≠ y)
    (sa : OnStar A x (taken G P U)) (sb : OnStar B y (taken G P U)) : Funded G P U alloc := by
  have sub : taken G P U ⊆ bars A B x y := by
    intro e he
    rcases mem_union.mp (h.taken_sub p.cap p.pk he) with a | b
    · exact mem_insert.mpr (Or.inl (h.bar_only a hx (sa.2 _ he (mem_sdiff.mp a).1)))
    exact mem_insert.mpr (Or.inr (mem_singleton.mpr (h.flip.bar_only b (swap_core hy)
      (sb.2 _ he (mem_sdiff.mp b).1))))
  have tk := card_le_card sub
  rw [h.bars_size hx hy] at tk
  have asz := aw.size (Or.inr (by omega))
  have sel : ∃ z ∈ A ∩ B, alloc ⊆ doubleBill A B z ∧
      ((taken G P U).card = 0 → z ≠ x ∧ z ≠ y) := by
    by_cases empty : alloc = ∅
    · obtain ⟨z,hz,miss⟩ := exists_mem_notMem_of_card_lt_card
        (show ({x,y} : Finset V).card < (A ∩ B).card by rw [h.core,card_pair ne]; decide)
      exact ⟨z,hz,by simp [empty],fun _ => by simpa using miss⟩
    obtain ⟨e,he⟩ := nonempty_of_ne_empty empty
    obtain ⟨z,hz,eb⟩ := h.on_bars (h.taken_sub p.cap p.pk (aw.sub he))
    have pos := card_pos.mpr (show (taken G P U).Nonempty from ⟨e,aw.sub he⟩)
    refine ⟨z,hz,?_,fun eq => by omega⟩
    intro f hf
    rw [card_le_one_iff.mp (show alloc.card ≤ 1 by omega) hf he]
    exact mem_insert_of_mem eb
  obtain ⟨z,hz,al,third⟩ := sel
  let risk := wings A B \ (bars A B x y ∪ bars A B z z)
  have size : risk.card + (bars A B x y ∪ bars A B z z).card = 6 :=
    (card_sdiff_add_card_eq_card (union_subset (h.bars_sub hx hy) (h.bars_sub hz hz))).trans h.wings_size
  obtain ⟨cov,bound⟩ := h.cover hz
  refine fund_fixed cov al (risk := risk) ?_ ?_ ?_
  · obtain ⟨three,four⟩ := h.four hx hy ne hz
    by_cases zero : (taken G P U).card = 0
    · have ge := four (third zero).1 (third zero).2
      omega
    omega
  · intro e he
    obtain ⟨w,n⟩ := mem_sdiff.mp he
    exact mem_sdiff.mpr ⟨h.wings_sub w,fun t => n (mem_union_left _ (sub t))⟩
  intro Q pk lt
  have pos := h.one p.cap pk
  refine ⟨by omega,Or.inl ?_⟩
  intro dis
  apply not_le_of_gt lt
  rw [high]
  apply h.two hx hy ne
  intro e he
  by_contra n
  apply disjoint_left.mp dis (mem_sdiff.mpr ⟨he,fun t => n (sub t)⟩)
  by_cases eb : e ∈ bars A B z z
  · exact mem_union_left _ (mem_insert_of_mem eb)
  exact mem_union_right _ (mem_sdiff.mpr ⟨h.taken_sub p.cap pk he,
    fun a => (mem_union.mp a).elim n eb⟩)

theorem Double.funded (h : Double G U A B) (p : Peak G P) (aw : Award G P U alloc) :
    Funded G P U alloc := by
  have one := h.one p.cap p.pk
  by_cases low : blockLevel G P U < 2
  · have two := h.low p.cap p.pk low
    have cap := aw.size (Or.inr (by omega))
    have k := card_le_card (h.taken_sub p.cap p.pk)
    rw [h.wings_size] at k
    have buy : ∀ e ∈ alloc, ∃ H, Covers (insideRows G U) H ∧ H.card ≤ 3 ∧ e ∈ H := by
      intro e he
      obtain ⟨z,hz,ez⟩ := h.on_bars (h.taken_sub p.cap p.pk (aw.sub he))
      exact ⟨_,(h.cover hz).1,(h.cover hz).2,mem_insert_of_mem ez⟩
    obtain ⟨x,hx⟩ := card_pos.mp (show 0 < (A ∩ B).card by rw [h.core]; decide)
    obtain ⟨H,cov,sub,sz⟩ := extra_purchase buy ⟨_,h.cover hx⟩
    refine fund_fixed cov sub (risk := ∅) (by rw [card_empty]; omega) (empty_subset _) ?_
    intro Q pk lt
    have lo := h.one p.cap pk
    omega
  rcases (rank_test h.block P).1 with z | ⟨z,_⟩ | ⟨high,C,D,x,y,hc,hd,eq,five,hx,hy,ne,s,t⟩
  · omega
  · omega
  have alt : Double G U C D := ⟨h.block,hc,hd,eq,five⟩
  exact alt.funded_high p aw high hx hy ne s t

theorem funded (hu : U ∈ blocks G) (p : Peak G P) (aw : Award G P U alloc) :
    Funded G P U alloc := by
  rcases (block_iff.mp hu).1 with s | ⟨A,B,a,b,eq,sz⟩
  · exact single_funded hu s aw
  exact Double.funded ⟨hu,a,b,eq.symm,sz⟩ p aw

end Tuza.Overlap
