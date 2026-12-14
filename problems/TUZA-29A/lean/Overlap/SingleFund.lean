import Overlap.Rays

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

variable {alloc : Finset (Finset V)}

theorem single_funded (hu : U ∈ blocks G) (ha : Single G U) (aw : Award G P U alloc) :
    Funded G P U alloc := by
  by_cases bad : blockLevel G P U = 0
  · exact bad_funded hu ha bad aw
  have sz := ha.1.card_eq
  have small := (single_level (P := P) hu ha.1).1
  obtain ⟨x,hx,hstar⟩ := (single_level (P := P) hu ha.1).2 bad
  have raySub : taken G P U ⊆ ray U x := fun _ h =>
    ray_mem.mpr ⟨held_sub h,hstar _ h (held_sub h)⟩
  have k := card_le_card raySub
  rw [ray_size sz hx] at k
  have upper := aw.size (Or.inr bad)
  by_cases nil : taken G P U = ∅
  · have emp := Subset.antisymm (aw.sub.trans (le_of_eq nil)) (empty_subset _)
    obtain ⟨e,he⟩ := edges_nonempty (s := U) (by omega)
    refine ⟨∅,∅,∅,2,by simp only [card_empty]; omega,?_,empty_subset _,by simp,?_⟩
    · intro Q _ lt
      refine ⟨by omega,Or.inr ⟨ha,?_⟩⟩
      rw [nil,sdiff_empty]
      intro st
      obtain ⟨y,h⟩ := have_center sz held_sub st
      have le := single_good hu ha.1 h
      omega
    exact fun sel paid _ => ⟨_,pair_pay sz he subset_union_left,by simp [emp],
      by simp [opp_card he]⟩
  obtain ⟨e,he⟩ := nonempty_of_ne_empty nil
  have pos := card_pos.mpr (nonempty_of_ne_empty nil)
  by_cases special : (taken G P U).card = 1 ∧ alloc = ∅
  · obtain ⟨one,emp⟩ := special
    have eu := held_sub he
    have eq : taken G P U = {e} := (eq_of_subset_of_card_le (singleton_subset_iff.mpr he)
      (by rw [one,card_singleton])).symm
    obtain ⟨f,hf,out⟩ := exists_mem_notMem_of_card_lt_card
      (show (opp U e).card < (edges U).card by rw [opp_card eu,edges,card_powersetCard,sz]; decide)
    refine fund_fixed (pair_pay sz hf (G := G) Subset.rfl) (alloc := alloc)
      (risk := {U \ e}) (by simp [emp]) ?_ ?_ ?_
    · rw [opp_card hf,card_singleton]
      omega
    · apply singleton_subset_iff.mpr
      rw [eq]
      exact mem_sdiff.mpr ⟨graph_of_single ha.1 (opp_edge sz eu),
        fun h => opp_ne eu (mem_singleton.mp h).symm⟩
    intro Q _ lt
    refine ⟨by omega,or_iff_not_imp_left.mpr ?_⟩
    intro nd
    refine ⟨ha,?_⟩
    rw [eq] at nd ⊢
    intro st
    obtain ⟨y,h⟩ := have_center sz held_sub (survive_one sz eu hf out held_sub st (not_not.mp nd))
    have le := single_good hu ha.1 h
    omega
  have use : ∃ f ∈ edges U, alloc ⊆ opp U f := by
    by_cases emp : alloc = ∅
    · exact ⟨_,held_sub he,by simp [emp]⟩
    obtain ⟨f,hf⟩ := nonempty_of_ne_empty emp
    exact ⟨_,held_sub (aw.sub hf),fun g hg =>
      (card_le_one_iff.mp (show alloc.card ≤ 1 by omega) hf hg) ▸ opp_mem _ f⟩
  obtain ⟨f,hf,af⟩ := use
  let risk := edges (U.erase x) \ opp U f
  have rs : risk.card ≤ 2 := by
    obtain ⟨a,ha,ea⟩ := opp_off sz hf x
    have sub : risk ⊆ (edges (U.erase x)).erase a := fun g h => mem_erase.mpr
      ⟨fun eq => (mem_sdiff.mp h).2 (eq.symm ▸ ha),(mem_sdiff.mp h).1⟩
    refine (card_le_card sub).trans ?_
    rw [card_erase_of_mem ea,edges_size (show (U.erase x).card = 3 by rw [card_erase_of_mem hx,sz])]
  refine fund_fixed (pair_pay sz hf Subset.rfl) af (risk := risk) ?_ ?_ ?_
  · have need : 2 ≤ (taken G P U).card + alloc.card := by
      by_contra! lt
      exact special ⟨by omega,card_eq_zero.mp (by omega)⟩
    rw [opp_card hf]
    omega
  · intro a h
    have ea := (mem_sdiff.mp h).1
    exact mem_sdiff.mpr ⟨graph_of_single ha.1 (edges_mono (erase_subset _ _) ea),
      fun m => (mem_sdiff.mp (raySub m)).2 ea⟩
  intro Q _ lt
  refine ⟨by omega,Or.inl ?_⟩
  intro dis
  have ok : OnStar U x (taken G Q U) := by
    refine ⟨hx,?_⟩
    intro a h eu
    by_contra n
    have off : a ∈ edges (U.erase x) := by
      by_contra nn
      exact n (ray_mem.mp (show a ∈ ray U x from mem_sdiff.mpr ⟨eu,nn⟩)).2
    apply disjoint_left.mp dis (mem_sdiff.mpr ⟨h,fun m => n (hstar _ m eu)⟩)
    by_cases paid : a ∈ opp U f
    · exact mem_union_left _ paid
    exact mem_union_right _ (mem_sdiff.mpr ⟨off,paid⟩)
  have le := single_good hu ha.1 ok
  omega

end Tuza.Overlap
