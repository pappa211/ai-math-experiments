import Overlap.Opposite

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

variable {alloc fixed risk ask : Finset (Finset V)} {n : ℕ}

def Funded (G : SimpleGraph V) (P : Finset (Finset V)) (U : Finset V)
    (alloc : Finset (Finset V)) :=
  ∃ fixed risk ask n, Policy G P U alloc fixed risk ask n

theorem fund_fixed (cov : Covers (insideRows G U) fixed) (sub : alloc ⊆ fixed)
    (budget : 12 * fixed.card + 6 * risk.card ≤ 24 * blockLevel G P U +
      6 * (taken G P U).card + 6 * alloc.card)
    (danger : risk ⊆ graphEdges G U \ taken G P U)
    (loss : ∀ Q, Packing (exposedRows G) Q → blockLevel G Q U < blockLevel G P U →
      blockLevel G P U ≤ blockLevel G Q U + 1 ∧
      (¬ Disjoint (taken G Q U \ taken G P U) (fixed ∪ risk) ∨
        (Single G U ∧ ¬ Star (taken G Q U \ taken G P U)))) :
    Funded G P U alloc := by
  refine ⟨fixed,risk,∅,fixed.card,by simpa using budget,loss,danger,by simp,?_⟩
  intro sel paid _
  refine ⟨fixed,?_,by simpa using (union_subset (Subset.refl fixed) sub),by simp⟩
  intro t ht
  obtain ⟨e,he,et⟩ := cov t ht
  exact ⟨e,mem_union_left _ he,et⟩

theorem extra_purchase {l : ℕ} (ok : ∀ e ∈ alloc,
    ∃ H, Covers (insideRows G U) H ∧ H.card ≤ l ∧ e ∈ H)
    (empty : ∃ H, Covers (insideRows G U) H ∧ H.card ≤ l) :
    ∃ H, Covers (insideRows G U) H ∧ alloc ⊆ H ∧ H.card ≤ l + (alloc.card - 1) := by
  by_cases z : alloc = ∅
  · obtain ⟨H,cov,le⟩ := empty
    exact ⟨H,cov,z ▸ empty_subset _,by omega⟩
  obtain ⟨e,he⟩ := nonempty_of_ne_empty z
  obtain ⟨H,cov,le,mem⟩ := ok _ he
  refine ⟨H ∪ alloc.erase e,?_,?_,(card_union_le _ _).trans ?_⟩
  · intro t ht
    obtain ⟨f,hf,ft⟩ := cov t ht
    exact ⟨f,mem_union_left _ hf,ft⟩
  · intro f hf
    by_cases eq : f = e
    · exact mem_union_left _ (eq.symm ▸ mem)
    exact mem_union_right _ (mem_erase.mpr ⟨eq,hf⟩)
  rw [card_erase_of_mem he]
  omega

theorem single_cost (sz : U.card = 4) (sub : alloc ⊆ edges U) :
    ∃ H, Covers (insideRows G U) H ∧ alloc ⊆ H ∧ H.card ≤ 2 + (alloc.card - 1) := by
  apply extra_purchase
  · exact fun _ h => ⟨_,pair_pay sz (sub h) Subset.rfl,(opp_card (sub h)).le,opp_mem _ _⟩
  obtain ⟨e,he⟩ := edges_nonempty (s := U) (by omega)
  exact ⟨_,pair_pay sz he Subset.rfl,(opp_card he).le⟩

theorem bad_funded (hu : U ∈ blocks G) (ha : Single G U)
    (zero : blockLevel G P U = 0) (aw : Award G P U alloc) : Funded G P U alloc := by
  have sz := ha.1.card_eq
  have lo : 2 ≤ (taken G P U).card := by
    by_contra! lt
    exact single_bad hu ha.1 zero (small_star held_sub (by omega))
  by_cases two : (taken G P U).card = 2
  · obtain ⟨e,he⟩ := card_pos.mp (show 0 < (taken G P U).card by omega)
    have eq := (weak_two hu ha zero two he).2
    let ask := taken G P U \ alloc
    have bill : ask.card + alloc.card = 2 := (card_sdiff_add_card_eq_card aw.sub).trans two
    refine ⟨∅,∅,ask,2,by simp only [card_empty]; omega,fun _ _ lt => by omega,
      empty_subset _,?_,?_⟩
    · intro f hf
      obtain ⟨h,n⟩ := mem_sdiff.mp hf
      have c := (weak_two hu ha zero two h).1
      exact ⟨c,fun g => n (aw.force _ c two g),Or.inl two⟩
    intro sel paid rel
    have nil : ask ∩ sel = ∅ := by
      apply eq_empty_iff_forall_notMem.mpr
      intro f hf
      obtain ⟨h,k⟩ := mem_inter.mp hf
      have three := (rel f h k).1
      omega
    refine ⟨taken G P U,pair_pay sz (held_sub he) (eq ▸ subset_union_left),?_,by rw [nil,two]; simp⟩
    rw [empty_union]
    exact union_subset aw.sub (sdiff_subset.trans sdiff_subset)
  by_cases weak : (taken G P U).card = 3 ∧ alloc = ∅
  · obtain ⟨three,emp⟩ := weak
    obtain ⟨e,he,star⟩ := three_adjacent sz held_sub three
    have crit : Critical G P U e := ⟨hu,ha,zero,he,have_center sz
      ((erase_subset _ _).trans held_sub) star⟩
    have safe : e ∉ support (allTagged G P) := fun h =>
      (aw.prefer _ crit h).ne_empty emp
    refine ⟨∅,∅,{e},2,by simp [three]; omega,fun _ _ lt => by omega,empty_subset _,?_,?_⟩
    · intro f hf
      rw [mem_singleton.mp hf]
      exact ⟨crit,safe,Or.inr ⟨three,rfl⟩⟩
    intro sel paid rel
    by_cases deleted : e ∈ sel
    · obtain ⟨f,hf,fu⟩ := (rel _ (mem_singleton_self _) deleted).2
      refine ⟨{U \ f},pair_pay sz fu ?_,?_,?_⟩
      · exact insert_subset (mem_union_right _ hf) (singleton_subset_iff.mpr
          (mem_union_left _ (mem_singleton_self _)))
      · rw [empty_union,emp,empty_union]
        intro a ha
        obtain ⟨hh,n⟩ := mem_sdiff.mp ha
        exact (n ((mem_singleton.mp hh).symm ▸ deleted)).elim
      · have le := card_le_card (inter_subset_left (s₁ := ({e} : Finset (Finset V))) (s₂ := sel))
        rw [card_singleton] at le ⊢
        omega
    refine ⟨opp U e,pair_pay sz (held_sub he) subset_union_left,?_,?_⟩
    · rw [emp,empty_union,empty_union]
      exact sdiff_subset.trans (singleton_subset_iff.mpr (opp_mem _ _))
    have dis : Disjoint ({e} : Finset (Finset V)) sel := disjoint_singleton_left.mpr deleted
    rw [disjoint_iff_inter_eq_empty.mp dis,opp_card (held_sub he)]
    simp
  obtain ⟨H,cov,sub,le⟩ := single_cost (G := G) sz (aw.sub.trans held_sub)
  apply fund_fixed cov sub (risk := ∅) _ (empty_subset _) (fun _ _ lt => by omega)
  have upper : (taken G P U).card ≤ 6 := (card_le_card held_sub).trans
    (by rw [edges,card_powersetCard,sz]; decide)
  have cap := aw.size (Or.inl two)
  have nz : (taken G P U).card = 3 → alloc.card ≠ 0 := fun k z => weak ⟨k,card_eq_zero.mp z⟩
  rw [card_empty]
  omega

end Tuza.Overlap
