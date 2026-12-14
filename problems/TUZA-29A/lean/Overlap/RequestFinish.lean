import Overlap.RequestIncidence

/-! The last rounding of A, after deleting permanently satisfied
restrictions. A transferred slot always has an original name. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α] {s : Scheme α}
variable {V C S N L D H A : Finset (Finset α)} {x y z t r : Finset α}
variable {W : Finset α → ℕ} {F : Finset α → Finset α}
variable {a b c d k j : α} {E P : Finset α}
variable {w : ℕ} {U R Y : Finset (Finset α)} {K : Finset α}

def surviving (s : Scheme α) (V : Finset (Finset α)) (F : Finset α → Finset α) :=
  s.triples.filter (fun T => T ⊆ V.biUnion F)

theorem RBoard.place (q : RBoard s V W F) :
    ∃ f : α → Finset α, ∀ a ∈ touched (surviving s V F), f a ∈ endsOf V W ∧ a ∈ F (f a) := by
  classical
  have place : ∀ a ∈ touched (surviving s V F), ∃ x ∈ V, a ∈ F x := by
    intro a ha
    obtain ⟨T,hT,h⟩ := mem_biUnion.mp ha
    exact mem_biUnion.mp ((mem_filter.mp hT).2 h)
  choose! f h using place
  refine ⟨f,?_⟩
  intro a ha
  obtain ⟨mem,here⟩ := h a ha
  refine ⟨mem_filter.mpr ⟨mem,?_⟩,here⟩
  intro eq
  exact notMem_empty _ ((card_eq_zero.mp (q.slot_bound mem eq)) ▸ here)

theorem RBoard.placed (q : RBoard s V W F) {f : α → Finset α}
    (fit : ∀ a ∈ touched (surviving s V F), f a ∈ endsOf V W ∧ a ∈ F (f a)) :
    SlotData (endsOf V W) (surviving s V F) f W := by
  have sub : surviving s V F ⊆ s.triples := filter_subset _ _
  refine ⟨fun _ h _ k => q.valid.separate _ (sub h) _ (sub k),
    fun _ h => (q.valid.slots _ (sub h)).2,fun _ h => (fit _ h).1,?_⟩
  intro x hx
  obtain ⟨mem,n⟩ := mem_filter.mp hx
  have cap : loadAt f (touched (surviving s V F)) x ≤ (F x).card := by
    apply card_le_card
    intro a ha
    obtain ⟨h,e⟩ := mem_filter.mp ha
    exact e ▸ (fit _ h).2
  have size : loadAt f (pairedSlots (surviving s V F)) x ≤ (F x ∩ pairedSlots s.triples).card := by
    apply card_le_card
    intro a ha
    obtain ⟨h,e⟩ := mem_filter.mp ha
    have le : pairedSlots (surviving s V F) ⊆ pairedSlots s.triples :=
      touched_sub (filter_subset_filter _ sub)
    exact mem_inter.mpr ⟨e ▸ (fit _ (paired_subset h)).2,le h⟩
  have prof := q.fin mem n
  unfold slotProfile Profile at prof
  unfold Profile
  omega

theorem RBoard.finish (q : RBoard s V W F)
    (par : Parity (binaryGraph s) (arms V W) (endsOf V W) W) : RSolvable s V W F := by
  obtain ⟨f,hf⟩ := q.place
  have long := request_long q
  have cap := q.capacity
  have l : LongOn (arms V W ∪ endsOf V W) (remainingLong s V) :=
    by rw [arms_split]; exact long
  have c : Capacity (binaryGraph s) (arms V W ∪ endsOf V W) (remainingLong s V) :=
    by rw [arms_split]; exact cap
  obtain ⟨S,ss,st,ok,res,sz⟩ :=
    project_selection (arms_sep _ _) par (q.placed hf) l c
  rw [arms_split] at ss
  rw [arm_weights] at sz
  refine ⟨S,∅,∅,ss,?_,?_,fun _ h => (notMem_empty _ h).elim,by simpa using sz⟩
  · rw [union_empty]
    exact q.hits ss st ok
  intro T ht tin
  have keep : T ∈ surviving s V F := mem_filter.mpr ⟨ht,tin⟩
  obtain ⟨a,ha,miss⟩ := res _ keep
  obtain ⟨hit,use⟩ := hf _ (mem_biUnion.mpr ⟨T,keep,ha⟩)
  exact ⟨a,ha,f a,(mem_filter.mp hit).1,use,miss⟩

theorem RBoard.obstruction (q : RBoard s V W F) (n : ¬ RSolvable s V W F) :
    ∃ C ⊆ V, OddCore (binaryGraph s) C ∧ Tiny W (endsOf C W) := by
  have bad := mt q.finish n
  unfold Parity at bad
  push Not at bad
  obtain ⟨R,sr,tiny,no⟩ := bad
  have sub : arms V W ∪ R ⊆ V := union_subset (filter_subset _ _) (sr.trans (filter_subset _ _))
  obtain ⟨C,sc,o⟩ := find_core (q.degree.shrink sub) no
  have inside : endsOf C W ⊆ R := by
    intro x hx
    obtain ⟨h,k⟩ := mem_filter.mp hx
    exact (mem_union.mp (sc h)).resolve_left (fun mem => k (mem_filter.mp mem).2)
  have le := card_le_card inside
  refine ⟨C,sc.trans sub,o,?_⟩
  rcases tiny with h | ⟨h,g⟩
  · exact Or.inl (le.trans h)
  exact Or.inr ⟨le.trans h,fun _ mem => g _ (inside mem)⟩

end Tuza.Overlap
