import Overlap.Critical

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

theorem all_info (_p : Peak G P) (i : ↥(allTagged G P)) :
    i.val ∈ P ∧ edges i.val ⊆ tags G := mem_filter.mp i.property

def tagContact (G : SimpleGraph V) (P : Finset (Finset V)) (I U : Finset V) :=
  ∃ e ∈ edges I, e ∈ taken G P U

def priority (G : SimpleGraph V) (P : Finset (Finset V)) (I U : Finset V) :=
  ∃ e ∈ edges I, Critical G P U e

def urgent (G : SimpleGraph V) (P : Finset (Finset V)) (I U : Finset V) :=
  priority G P I U ∧ (taken G P U).card = 2

theorem Peak.priority_eq (p : Peak G P) (hi : I ∈ P)
    (h : priority G P I U) (k : priority G P I T) : U = T := by
  obtain ⟨_,e,a⟩ := h
  obtain ⟨_,f,b⟩ := k
  exact a.same b p hi e f

theorem destinations (p : Peak G P) :
    ∃ f : ↥(allTagged G P) → Finset V,
      (∀ i, f i ∈ blocks G ∧ tagContact G P i.val (f i)) ∧
      (∀ (i : ↥(allTagged G P)) U, urgent G P i.val U → f i = U) ∧
      (∀ (i : ↥(allTagged G P)) U, priority G P i.val U → ∃ j, f j = U) ∧
      ∀ U, (taken G P U).card ≠ 2 ∨ blockLevel G P U ≠ 0 →
        (univ.filter (fun i => f i = U)).card ≤ ((taken G P U).card + 2) / 3 := by
  classical
  let α := ↥(allTagged G P)
  let dst (i : α) := (blocks G).filter (tagContact G P i.val)
  have all : ∀ i : α, edges i.val ⊆ (dst i).biUnion (taken G P) := by
    intro i e he
    obtain ⟨hi,et⟩ := all_info p i
    obtain ⟨U,hu,eu⟩ := mem_biUnion.mp (et he)
    have tk : e ∈ taken G P U := mem_inter.mpr ⟨eu,support_iff.mpr ⟨_,hi,he⟩⟩
    exact mem_biUnion.mpr ⟨U,mem_filter.mpr ⟨hu,e,he,tk⟩,tk⟩
  obtain ⟨g,inj,gok⟩ := assignment_exists (taken G P) dst (fun i => i.val)
    (fun i => ext_sz _ (p.pk.1 (all_info p i).1))
    (fun i j ne => p.pk.2 _ (all_info p i).1 _ (all_info p j).1 (fun eq => ne (Subtype.ext eq))) all
  let n := Fintype.card α
  let slots (i : α) := if ∃ U, urgent G P i.val U then
    ((dst i).filter (urgent G P i.val)) ×ˢ range n else (dst i).biUnion (copies (taken G P))
  have ug : ∀ i U, priority G P (i : α).val U → U ∈ dst i := by
    rintro i U ⟨e,he,h⟩
    exact mem_filter.mpr ⟨h.block,e,he,h.held⟩
  have describe : ∀ i : α, ∀ a ∈ slots i, a.1 ∈ dst i ∧
      (∀ U, urgent G P i.val U → a.1 = U) ∧
      (∀ U, a.1 = U → (taken G P U).card ≠ 2 ∨ blockLevel G P U ≠ 0 →
        a.2 < ((taken G P U).card + 2) / 3) := by
    intro i a ha
    dsimp only [slots] at ha
    split at ha
    · obtain ⟨hd,h⟩ := mem_filter.mp (mem_product.mp ha).1
      refine ⟨hd,fun _ u => p.priority_eq (all_info p i).1 h.1 u.1,?_⟩
      rintro U rfl bad
      obtain ⟨⟨e,he,c⟩,two⟩ := h
      exact (bad.elim (fun z => z two) (fun z => z c.zero)).elim
    next nn =>
      obtain ⟨U,hu,ha⟩ := mem_biUnion.mp ha
      obtain ⟨eq,lt⟩ := in_copies.mp ha
      subst U
      exact ⟨hu,fun T h => (nn ⟨T,h⟩).elim,fun _ e _ => e ▸ lt⟩
  have init : ∃ f, Function.Injective f ∧ ∀ i : α, f i ∈ slots i := by
    let index := Fintype.equivFin α
    let f (i : α) := if h : ∃ U, urgent G P i.val U then
      (h.choose,(index i).val) else g i
    have ok : ∀ i, f i ∈ slots i := by
      intro i
      dsimp [f,slots]
      split
      next h =>
        exact mem_product.mpr ⟨mem_filter.mpr ⟨ug _ _ h.choose_spec.1,h.choose_spec⟩,
          mem_range.mpr (index i).isLt⟩
      next h => exact gok _
    refine ⟨f,?_,ok⟩
    intro i j eq
    have conflict : ∀ i j : α, (∃ U, urgent G P i.val U) → ¬ (∃ U, urgent G P j.val U) →
        f i = f j → False := by
      rintro i j ⟨U,u⟩ nn e
      have eq' := (describe _ _ (ok i)).2.1 U u
      rw [e] at eq'
      have hj := (describe _ _ (ok j)).1
      rw [eq'] at hj
      obtain ⟨a,ha,ta⟩ := (mem_filter.mp hj).2
      obtain ⟨⟨b,hb,tb⟩,sz⟩ := u
      by_cases ab : a = b
      · subst a
        
        exact nn ⟨U,⟨b,ha,tb⟩,sz⟩
      have both : taken G P U = {a,b} :=
        (eq_of_subset_of_card_le (insert_subset ta (singleton_subset_iff.mpr tb.held))
          (by rw [sz,card_pair ab])).symm
      obtain ⟨x,hx⟩ := card_pos.mp (show 0 < b.card by rw [(mem_edges.mp hb).2]; decide)
      apply nn
      refine ⟨U,⟨a,ha,tb.block,tb.single,tb.zero,ta,x,side_points
        (graph_iff.mp (mem_inter.mp tb.held).1).1 hx,?_⟩,sz⟩
      intro e he _
      rw [both] at he
      rw [mem_singleton.mp ((mem_insert.mp (mem_erase.mp he).2).resolve_left (mem_erase.mp he).1)]
      exact hx
    by_cases hi : ∃ U, urgent G P i.val U <;> by_cases hj : ∃ U, urgent G P j.val U
    · simp only [f,dif_pos hi,dif_pos hj,Prod.mk.injEq] at eq
      exact index.injective (Fin.ext eq.2)
    · exact (conflict i j hi hj eq).elim
    · exact (conflict j i hj hi eq.symm).elim
    · simp only [f,dif_neg hi,dif_neg hj] at eq
      exact inj eq
  have avail : ∀ i : α, ∀ U, priority G P i.val U → ∃ m, (U,m) ∈ slots i := by
    intro i U h
    refine ⟨0,?_⟩
    dsimp [slots]
    split
    next yes =>
      obtain ⟨T,t⟩ := yes
      have eq := p.priority_eq (all_info p i).1 h t.1
      subst T
      exact mem_product.mpr ⟨mem_filter.mpr ⟨ug _ _ h,t⟩,
        mem_range.mpr (Fintype.card_pos_iff.mpr ⟨i⟩)⟩
    next =>
      refine mem_biUnion.mpr ⟨U,ug _ _ h,in_copies.mpr ⟨rfl,?_⟩⟩
      obtain ⟨e,_,c⟩ := h
      have pos := card_pos.mpr (show (taken G P U).Nonempty from ⟨e,c.held⟩)
      change 0 < _
      omega
  obtain ⟨f,inj',ok,pref⟩ := assignment_preferred init (fun i => priority G P i.val)
    (fun i _ _ => p.priority_eq (all_info p i).1) avail
  refine ⟨fun i => (f i).1,fun i => mem_filter.mp (describe _ _ (ok i)).1,
    fun i => (describe _ _ (ok i)).2.1,pref,?_⟩
  intro U good
  refine le_trans (card_le_card_of_injOn (fun i => (f i).2) (t := range (((taken G P U).card + 2) / 3)) ?_ ?_) (card_range _).le
  · exact fun i hi => mem_range.mpr ((describe _ _ (ok i)).2.2 U (mem_filter.mp hi).2 good)
  · exact fun i hi j hj eq => inj' (Prod.ext ((mem_filter.mp hi).2.trans (mem_filter.mp hj).2.symm) eq)

end Tuza.Overlap
