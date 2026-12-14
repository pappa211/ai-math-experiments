import Overlap.Exchange

/-! Simultaneous deletion and insertion in Theorem A, Section 5.3. -/
namespace Tuza.Overlap
open Finset Tuza.Campaign
set_option linter.unusedSectionVars false
universe u
variable {V : Type u} [DecidableEq V]
variable {F P Q : Finset (Finset V)} {s t e f g : Finset V}

variable {D₀ R : Finset (Finset V)}
variable {debit : Finset V → Finset (Finset V)} {closing : Finset V → Finset V}

/-- D₀ is the initial deletion set. Each recorded row debits its own pair
of owners. No compatibility between distinct recorded rows is assumed. -/
structure Booked (P D₀ R : Finset (Finset V)) (debit : Finset V → Finset (Finset V))
    (closing : Finset V → Finset V) : Prop where
  initial : D₀ ⊆ P
  owners : ∀ t ∈ R, debit t ⊆ P
  two : ∀ t ∈ R, (debit t).card = 2
  fresh : ∀ t ∈ R, Disjoint D₀ (debit t)
  separate : ∀ s ∈ R, ∀ t ∈ R, s ≠ t → Disjoint (debit s) (debit t)
  contacts : ∀ t ∈ R, Uses P (debit t) t
  only : ∀ t ∈ R, ∀ e ∈ edges t, e ∉ support P → e = closing t
  injective : ∀ s ∈ R, ∀ t ∈ R, closing s = closing t → s = t

def deleted (D₀ R : Finset (Finset V)) (debit : Finset V → Finset (Finset V)) :=
  D₀ ∪ R.biUnion debit

def exterior (P D₀ R : Finset (Finset V)) (debit : Finset V → Finset (Finset V)) :=
  R ∪ (P \ deleted D₀ R debit)

theorem Booked.deleted_sub (b : Booked P D₀ R debit closing) : deleted D₀ R debit ⊆ P := by
  apply union_subset b.initial
  intro i hi
  obtain ⟨t,ht,hit⟩ := mem_biUnion.mp hi
  exact b.owners t ht hit

theorem Booked.deleted_size (b : Booked P D₀ R debit closing) :
    (deleted D₀ R debit).card = D₀.card + 2 * R.card := by
  have dis : Disjoint D₀ (R.biUnion debit) := (disjoint_biUnion_right _ _ _).mpr b.fresh
  have sep : (↑R : Set (Finset V)).PairwiseDisjoint debit :=
    fun s hs t ht hne => b.separate s hs t ht hne
  rw [deleted,card_union_of_disjoint dis,card_biUnion sep]
  have sum : (∑ t ∈ R, (debit t).card) = ∑ _t ∈ R, (2 : ℕ) := sum_congr rfl b.two
  simp [sum,Nat.mul_comm]

theorem Booked.independent (b : Booked P D₀ R debit closing) : Independent R := by
  intro s hs t ht ne
  apply disjoint_left.mpr
  intro e hes het
  by_cases he : e ∈ support P
  · obtain ⟨i,hi,hei⟩ := support_iff.mp he
    exact disjoint_left.mp (b.separate _ hs _ ht ne)
      (b.contacts _ hs i hi e hes hei) (b.contacts _ ht i hi e het hei)
  · exact ne (b.injective _ hs _ ht ((b.only _ hs _ hes he).symm.trans (b.only _ ht _ het he)))

theorem Booked.batch (b : Booked P D₀ R debit closing) (hr : R ⊆ F) :
    Batch F P (deleted D₀ R debit) R := by
  refine ⟨⟨hr,b.independent⟩,?_⟩
  intro t ht
  exact (b.contacts _ ht).mono fun i hi =>
    mem_union_right _ (mem_biUnion.mpr ⟨t,ht,hi⟩)

theorem Booked.replace (b : Booked P D₀ R debit closing) (hf : Triangles F)
    (hp : Packing F P) (hr : R ⊆ F) :
    Packing F (exterior P D₀ R debit) ∧
    (exterior P D₀ R debit).card + D₀.card + R.card = P.card := by
  obtain ⟨p,sz⟩ := (b.batch hr).realize hf hp
  refine ⟨p,?_⟩
  have d := card_sdiff_add_card_eq_card b.deleted_sub
  rw [b.deleted_size] at d
  rw [exterior,sz]
  omega

variable {ι : Type*} {B : Finset ι} {pieces tags : ι → Finset (Finset V)}

/-- Local edge containment in disjoint blocks supplies both independence
and exact cardinality for the union of the face choices. -/
theorem gather_faces (hf : Triangles F) (localPack : ∀ i ∈ B, Packing F (pieces i))
    (inside : ∀ i ∈ B, support (pieces i) ⊆ tags i)
    (sep : ∀ i ∈ B, ∀ j ∈ B, i ≠ j → Disjoint (tags i) (tags j)) :
    Packing F (B.biUnion pieces) ∧ (B.biUnion pieces).card = ∑ i ∈ B, (pieces i).card := by
  have dis : ∀ i ∈ B, ∀ j ∈ B, i ≠ j → ∀ s ∈ pieces i, ∀ t ∈ pieces j,
      Disjoint (edges s) (edges t) := by
    intro i hi j hj ne s hs t ht
    exact disjoint_left.mpr fun e he he' => disjoint_left.mp (sep _ hi _ hj ne)
      (inside _ hi (support_iff.mpr ⟨s,hs,he⟩)) (inside _ hj (support_iff.mpr ⟨t,ht,he'⟩))
  have pd : (↑B : Set ι).PairwiseDisjoint pieces := by
    intro i hi j hj ne
    exact cross_disjoint (triangles_mono (localPack _ hi).1 hf) (dis _ hi _ hj ne)
  refine ⟨⟨?_,?_⟩,card_biUnion pd⟩
  · intro t ht
    obtain ⟨i,hi,h⟩ := mem_biUnion.mp ht
    exact (localPack _ hi).1 h
  · intro s hs t ht ne
    obtain ⟨i,hi,hs⟩ := mem_biUnion.mp hs
    obtain ⟨j,hj,ht⟩ := mem_biUnion.mp ht
    by_cases eq : i = j
    · subst j
      exact (localPack _ hi).2 _ hs _ ht ne
    · exact dis _ hi _ hj eq _ hs _ ht

end Tuza.Overlap
