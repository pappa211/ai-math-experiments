import Overlap.LongB

/-! When there is no remaining odd obstruction, invoke the shared
rounding result. This buys every still-unrepresented base. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α] {s : Scheme α}
variable {V C S N L D H A : Finset (Finset α)} {x y z t r : Finset α}
variable {W : Finset α → ℕ} {F : Finset α → Finset α}
variable {a b c d k j : α} {E P : Finset α}

theorem Board.place (q : Board s V W F) :
    ∃ f : α → Finset α, ∀ a ∈ s.high, f a ∈ endsOf V W ∧ a ∈ F (f a) := by
  classical
  choose! f h using q.slots
  refine ⟨f,?_⟩
  intro a ha
  obtain ⟨mem,here⟩ := h a ha
  refine ⟨mem_filter.mpr ⟨mem,?_⟩,here⟩
  intro eq
  have nil := card_eq_zero.mp (q.slot_bound mem eq)
  exact notMem_empty _ (nil ▸ here)

theorem Board.placed (q : Board s V W F) {f : α → Finset α}
    (fit : ∀ a ∈ s.high, f a ∈ endsOf V W ∧ a ∈ F (f a)) :
    SlotData (endsOf V W) s.triples f W := by
  have high : touched s.triples ⊆ s.high := by
    intro a ha
    obtain ⟨t,h,h'⟩ := mem_biUnion.mp ha
    exact (q.valid.slots _ h).1 h'
  refine ⟨q.valid.separate,fun _ h => Or.inr (q.valid.slots _ h).2,
    fun _ h => (fit _ (high h)).1,?_⟩
  intro x hx
  obtain ⟨mem,n⟩ := mem_filter.mp hx
  have cap : loadAt f (touched s.triples) x ≤ (F x).card := by
    apply card_le_card
    intro a ha
    obtain ⟨h,e⟩ := mem_filter.mp ha
    exact e ▸ (fit _ (high h)).2
  have pairs : pairedSlots s.triples = ∅ := by
    apply eq_empty_of_forall_notMem
    intro a ha
    obtain ⟨t,ht,_⟩ := mem_biUnion.mp ha
    obtain ⟨h,k⟩ := mem_filter.mp ht
    have g := (q.valid.slots _ h).2
    omega
  have no : loadAt f (pairedSlots s.triples) x = 0 := by simp [loadAt,pairs]
  have profile := q.fin mem n
  unfold Profile
  unfold WeightSlots at profile
  omega

theorem Board.finish (q : Board s V W F)
    (par : Parity (binaryGraph s) (arms V W) (endsOf V W) W) : Solvable s V W F := by
  obtain ⟨f,hf⟩ := q.place
  have long := original_long q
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
  intro T ht
  obtain ⟨a,ha,miss⟩ := res _ ht
  obtain ⟨hit,use⟩ := hf _ ((q.valid.slots _ ht).1 ha)
  exact ⟨a,ha,f a,(mem_filter.mp hit).1,use,miss⟩

theorem Board.obstruction (q : Board s V W F) (n : ¬ Solvable s V W F) :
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
