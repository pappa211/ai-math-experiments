import Overlap.Item

/-! Weighted slot lemma for actual slots, including repeated items in
triples and direct-pair slots. No connected-component matching or external
coloring theorem is required for this proof of the numerical conclusion. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α]
variable {G : SimpleGraph α} {U R S T C : Finset α} {x y z w : α}
variable {L K : Finset (Finset α)}

variable {β : Type*} [DecidableEq β] {B : Finset (Finset β)}
variable {owner : β → α} {wt : α → ℕ}

def pairedSlots (B : Finset (Finset β)) := touched (B.filter (fun T => T.card = 2))

def loadAt (owner : β → α) (D : Finset β) (x : α) := (D.filter fun t => owner t = x).card

/-- Only slots used by restrictions need to be listed. The two alternatives
are respectively ordinary and additional items in Lemma 2. -/
def Profile (weight slots pairs : ℕ) : Prop :=
  pairs ≤ 1 ∧ ((slots ≤ 1 ∧ (weight = 4 ∨ weight = 3) ∧ (pairs = 1 → weight = 3)) ∨
    (slots ≤ 2 ∧ (weight = 2 ∨ weight = 1) ∧ (pairs = 1 → weight = 1)))

structure SlotData (U : Finset α) (B : Finset (Finset β)) (owner : β → α) (wt : α → ℕ) : Prop where
  distinct : Apart B
  sizes : ∀ T ∈ B, T.card = 2 ∨ T.card = 3
  inside : ∀ t ∈ touched B, owner t ∈ U
  valid : ∀ x ∈ U, Profile (wt x) (loadAt owner (touched B) x) (loadAt owner (pairedSlots B) x)

theorem paired_subset : pairedSlots B ⊆ touched B := touched_sub (filter_subset _ _)

theorem slot_credit (s : SlotData U B owner wt) :
    2 * (touched B).card + (pairedSlots B).card = 6 * B.card := by
  have d : (↑B : Set (Finset β)).PairwiseDisjoint id := fun _ h _ k n => s.distinct _ h _ k n
  have d' : (↑(B.filter (fun T => T.card = 2)) : Set (Finset β)).PairwiseDisjoint id :=
    fun _ h _ k n => s.distinct _ (mem_filter.mp h).1 _ (mem_filter.mp k).1 n
  unfold pairedSlots touched
  rw [card_biUnion d, card_biUnion d',mul_sum,sum_filter,← sum_add_distrib]
  have each : ∀ T ∈ B, 2 * T.card + (if T.card = 2 then T.card else 0) = 6 := by
    intro T h
    rcases s.sizes _ h with e | e <;> simp [e]
  simp only [id_eq]
  rw [sum_congr rfl each,sum_const,smul_eq_mul,mul_comm]

theorem slot_budget (s : SlotData U B owner wt) :
    (∑ x ∈ U, wt x) + 6 * B.card ≤ 4 * U.card + 2 * ((touched B).image owner).card := by
  have one : ∀ x ∈ U, wt x + 2 * loadAt owner (touched B) x + loadAt owner (pairedSlots B) x ≤
      4 + (if x ∈ (touched B).image owner then 2 else 0) := by
    intro x hx
    have prof := s.valid x hx
    unfold Profile at prof
    split
    · omega
    · rename_i missed
      have empty : ∀ D ⊆ touched B, loadAt owner D x = 0 := by
        intro D sub
        unfold loadAt
        rw [card_eq_zero]
        apply eq_empty_of_forall_notMem
        intro t ht
        obtain ⟨ht,eq⟩ := mem_filter.mp ht
        exact missed (mem_image.mpr ⟨_,sub ht,eq⟩)
      rw [empty _ Subset.rfl,empty _ paired_subset]
      omega
  have h := sum_le_sum one
  have f1 : (touched B).card = ∑ x ∈ U, loadAt owner (touched B) x :=
    card_eq_sum_card_fiberwise (f := owner) (fun t ht => s.inside t ht)
  have f2 : (pairedSlots B).card = ∑ x ∈ U, loadAt owner (pairedSlots B) x :=
    card_eq_sum_card_fiberwise (f := owner) (fun t ht => s.inside t (paired_subset ht))
  have within : (touched B).image owner ⊆ U := by
    intro x hx
    obtain ⟨t,ht,rfl⟩ := mem_image.mp hx
    exact s.inside t ht
  have eq : U.filter (fun t => t ∈ (touched B).image owner) = (touched B).image owner := by
    ext x
    exact mem_filter.trans ⟨And.right,fun hh => ⟨within hh,hh⟩⟩
  rw [sum_add_distrib,sum_add_distrib,← mul_sum,← f1,← f2,sum_add_distrib,← sum_filter,eq] at h
  simp only [sum_const,smul_eq_mul] at h
  have sc := slot_credit s
  omega

def projection (owner : β → α) (B : Finset (Finset β)) :=
  B.image (fun T => T.image owner)

theorem projected_union (owner : β → α) (B : Finset (Finset β)) :
    touched (projection owner B) = (touched B).image owner := by
  ext x
  constructor
  · intro h
    obtain ⟨A,ha,hx⟩ := mem_biUnion.mp h
    obtain ⟨T,ht,rfl⟩ := mem_image.mp ha
    obtain ⟨t,hT,rfl⟩ := mem_image.mp hx
    exact mem_image.mpr ⟨t,mem_biUnion.mpr ⟨T,ht,hT⟩,rfl⟩
  · intro h
    obtain ⟨t,ht,rfl⟩ := mem_image.mp h
    obtain ⟨T,hT,ht⟩ := mem_biUnion.mp ht
    exact mem_biUnion.mpr ⟨T.image owner,mem_image.mpr ⟨T,hT,rfl⟩,mem_image_of_mem _ ht⟩

theorem projected_sizes (s : SlotData U B owner wt) : SmallRows U (projection owner B) := by
  intro A ha
  obtain ⟨T,ht,rfl⟩ := mem_image.mp ha
  have sub : T ⊆ touched B := fun t h => mem_biUnion.mpr ⟨T,ht,h⟩
  have ins : T.image owner ⊆ U := by
    intro x hx
    obtain ⟨t,ht,rfl⟩ := mem_image.mp hx
    exact s.inside t (sub ht)
  refine ⟨ins,?_⟩
  have sizes := s.sizes T ht
  have upper : (T.image owner).card ≤ T.card := card_image_le
  by_cases small : (T.image owner).card ≤ 1
  · obtain ⟨t,hm⟩ := card_pos.mp (show 0 < T.card by omega)
    have included := mem_image_of_mem owner hm
    have prof := s.valid _ (ins included)
    unfold Profile at prof
    have all : ∀ u ∈ T, owner u = owner t :=
      fun _ hh => card_le_one_iff.mp small (mem_image_of_mem owner hh) included
    have cap : T.card ≤ loadAt owner (touched B) (owner t) :=
      card_le_card fun u hu => mem_filter.mpr ⟨sub hu,all u hu⟩
    have two : T.card = 2 := by omega
    have short : T ⊆ pairedSlots B := fun _ hu =>
      mem_biUnion.mpr ⟨T,mem_filter.mpr ⟨ht,two⟩,hu⟩
    have cap' : T.card ≤ loadAt owner (pairedSlots B) (owner t) :=
      card_le_card fun u hu => mem_filter.mpr ⟨short hu,all u hu⟩
    omega
  omega

/-- Manuscript Lemma 2, including the weighted bound and the slot conditions. -/
theorem slot_selection (s : SlotData U B owner wt) (deg : LowDegree G U 2) :
    ∃ S ⊆ U, Stable G S ∧ (∀ T ∈ B, ∃ t ∈ T, owner t ∉ S) ∧
      (∑ x ∈ U, wt x) ≤ 12 * S.card := by
  obtain ⟨S,ss,st,res,sz⟩ := item_selection deg (projected_sizes s)
  have lower := slot_budget s
  have upper : (projection owner B).card ≤ B.card := card_image_le
  rw [projected_union] at sz
  refine ⟨S,ss,st,?_,by omega⟩
  intro T ht
  have miss := res _ (mem_image_of_mem (fun T : Finset β => T.image owner) ht)
  obtain ⟨x,hx,hn⟩ := not_subset.mp miss
  obtain ⟨t,ht,rfl⟩ := mem_image.mp hx
  exact ⟨t,ht,hn⟩

end Tuza.Overlap
