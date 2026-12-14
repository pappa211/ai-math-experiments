import Overlap.Project

/-! Minimal failure of two-colorability. We need no cyclic ordering.
Deleting any one point gives two stable classes. In degree at most two,
each other point has full degree and each class sees the deleted point. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α]
variable {G : SimpleGraph α} {U R S T C : Finset α} {x y z w : α}
variable {L K : Finset (Finset α)}

variable {A H D : Finset α} {wt : α → ℕ}
variable {β : Type*} [DecidableEq β] {B : Finset (Finset β)} {owner : β → α}

structure OddCore (G : SimpleGraph α) (C : Finset α) : Prop where
  bad : ¬ TwoColors G C
  small : ∀ S ⊆ C, S ≠ C → TwoColors G S
  deg : LowDegree G C 2

theorem find_core (deg : LowDegree G U 2) (no : ¬ TwoColors G U) :
    ∃ C ⊆ U, OddCore G C := by
  classical
  let bad := U.powerset.filter fun S => ¬ TwoColors G S
  obtain ⟨C,hc,best⟩ := exists_min_image bad card
    ⟨U,mem_filter.mpr ⟨mem_powerset.mpr Subset.rfl,no⟩⟩
  obtain ⟨sub,h⟩ := mem_filter.mp hc
  have su := mem_powerset.mp sub
  refine ⟨C,su,h,?_,deg.shrink su⟩
  intro S ss ne
  by_contra n
  exact ne (eq_of_subset_of_card_le ss
    (best S (mem_filter.mpr ⟨mem_powerset.mpr (ss.trans su),n⟩)))

theorem TwoColors.join (col : TwoColors G S) (col' : TwoColors G T)
    (d : Disjoint S T) (cross : ∀ a ∈ S, ∀ b ∈ T, ¬ G.Adj a b) :
    TwoColors G (S ∪ T) := by
  obtain ⟨c,hc⟩ := col
  obtain ⟨f,hf⟩ := col'
  refine ⟨fun a => if a ∈ S then c a else f a,?_⟩
  intro a ha b hb e
  rcases mem_union.mp ha with h | h <;> rcases mem_union.mp hb with k | k
  · simpa only [if_pos h,if_pos k] using hc a h b k e
  · exact (cross _ h _ k e).elim
  · exact (cross _ k _ h e.symm).elim
  simpa only [if_neg (disjoint_right.mp d h),if_neg (disjoint_right.mp d k)] using hf a h b k e

theorem OddCore.spread (o : OddCore G C) {p : α → Prop} (hx : x ∈ C) (px : p x)
    (step : ∀ a ∈ C, p a → ∀ b ∈ C, G.Adj a b → p b) : ∀ b ∈ C, p b := by
  classical
  intro b hb
  by_contra n
  let F := C.filter p
  have sub : F ⊆ C := filter_subset _ _
  have hf : F ≠ C := fun e => n (mem_filter.mp (show b ∈ F by rwa [e])).2
  have xf : x ∈ F := mem_filter.mpr ⟨hx,px⟩
  have ht : C \ F ≠ C := fun e => (mem_sdiff.mp (show x ∈ C \ F by rwa [e])).2 xf
  have col := o.small F sub hf
  have col' := o.small _ sdiff_subset ht
  have cross : ∀ a ∈ F, ∀ y ∈ C \ F, ¬ G.Adj a y := by
    intro a ha y hy e
    obtain ⟨yc,ny⟩ := mem_sdiff.mp hy
    exact ny (mem_filter.mpr ⟨yc,step _ (sub ha) (mem_filter.mp ha).2 _ yc e⟩)
  apply o.bad
  have h := col.join col' disjoint_sdiff_self_right cross
  rwa [union_sdiff_of_subset sub] at h

theorem OddCore.some (o : OddCore G C) : C.Nonempty := by
  by_contra h
  apply o.bad
  exact ⟨fun _ => true,fun a ha => (h ⟨a,ha⟩).elim⟩

theorem OddCore.color (o : OddCore G C) (hx : x ∈ C) : TwoColors G (C.erase x) :=
  o.small _ (erase_subset _ _) (fun e => notMem_erase x C (e.symm ▸ hx))

theorem OddCore.flanks (o : OddCore G C) (_hx : x ∈ C)
    {c : α → Bool} (proper : ∀ a ∈ C.erase x, ∀ b ∈ C.erase x, G.Adj a b → c a ≠ c b)
    (u : Bool) : ∃ a ∈ neighbors G C x, c a = u := by
  by_contra n
  have miss : ∀ a ∈ C, G.Adj x a → c a ≠ u :=
    fun a ha e eq => n ⟨a,neighbor_iff.mpr ⟨ha,e⟩,eq⟩
  apply o.bad
  refine ⟨fun a => if a = x then u else c a,?_⟩
  intro a ha b hb e
  by_cases ax : a = x
  · subst a
    simpa only [if_true,if_neg e.ne.symm] using (miss _ hb e).symm
  by_cases bx : b = x
  · subst b
    simpa only [if_true,if_neg ax] using miss _ ha e.symm
  simpa only [if_neg ax,if_neg bx] using proper a (mem_erase.mpr ⟨ax,ha⟩) b (mem_erase.mpr ⟨bx,hb⟩) e

theorem OddCore.full (o : OddCore G C) (hx : x ∈ C) : (neighbors G C x).card = 2 := by
  obtain ⟨c,hc⟩ := o.color hx
  obtain ⟨a,ha,h⟩ := o.flanks hx hc true
  obtain ⟨b,hb,k⟩ := o.flanks hx hc false
  have ne : a ≠ b := by
    rintro rfl
    simp [h] at k
  exact le_antisymm (o.deg _ hx) (by
    rw [← card_pair ne]
    exact card_le_card (insert_subset ha (singleton_subset_iff.mpr hb)))

theorem OddCore.size (o : OddCore G C) : 3 ≤ C.card := by
  obtain ⟨x,hx⟩ := o.some
  have sub : neighbors G C x ⊆ C.erase x := by
    intro y hy
    obtain ⟨yc,e⟩ := neighbor_iff.mp hy
    exact mem_erase.mpr ⟨e.ne.symm,yc⟩
  have h := card_le_card sub
  rw [o.full hx,card_erase_of_mem hx] at h
  omega

theorem OddCore.three (o : OddCore G C) (size : C.card = 3) (hx : x ∈ C)
    (hy : y ∈ C) (ne : x ≠ y) : G.Adj x y := by
  have eq : neighbors G C x = C.erase x := by
    apply eq_of_subset_of_card_le
    · intro t ht
      obtain ⟨tc,e⟩ := neighbor_iff.mp ht
      exact mem_erase.mpr ⟨e.ne.symm,tc⟩
    rw [card_erase_of_mem hx,size,o.full hx]
  exact (neighbor_iff.mp (show y ∈ neighbors G C x by rwa [eq,mem_erase,and_iff_right ne.symm])).2

end Tuza.Overlap
