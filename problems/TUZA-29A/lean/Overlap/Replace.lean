import Overlap.FinishB

/-! One reversible reduction. The new choices have the same weight and
carry all old slots. When there are two choices there are no old slots. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α] {s : Scheme α}
variable {V C S N L D H A : Finset (Finset α)} {x y z t r : Finset α}
variable {W : Finset α → ℕ} {F : Finset α → Finset α}
variable {a b c d k j : α} {E P : Finset α}
variable {w : ℕ} {U R Y : Finset (Finset α)} {K : Finset α}

def afterSet (V C N : Finset (Finset α)) := V \ C ∪ N
def afterCost (N : Finset (Finset α)) (W : Finset α → ℕ) (w : ℕ) :=
  fun x => if x ∈ N then w else W x
def afterSlots (N C : Finset (Finset α)) (F : Finset α → Finset α) :=
  fun x => if x ∈ N then C.biUnion F else F x

structure PlanB (s : Scheme α) (C N : Finset (Finset α)) (d : α)
    (F : Finset α → Finset α) (w : ℕ) : Prop where
  nonempty : N.Nonempty
  smaller : N.card < C.card
  apart : Apart N
  bundles : ∀ x ∈ N, Bundle s x d
  current : ∀ b ∈ touched N, ∃ a, s.mark b a d ∧ ({a} : Finset α) ∈ C
  fits : WeightSlots w (C.biUnion F).card

/-- A mode for the subset U of choices actually selected. L gives
the selected cycle vertices and K the extra payments. -/
structure Mode (s : Scheme α) (C N : Finset (Finset α)) (d : α)
    (W : Finset α → ℕ) (w : ℕ) (U L : Finset (Finset α)) (K : Finset α) : Prop where
  sub : L ⊆ C
  stable : Stable (binaryGraph s) L
  blocked : ∀ b ∈ touched U, ∀ a, s.mark b a d → ({a} : Finset α) ∉ L
  absent : U ≠ N → ∀ x ∈ L, W x = 6
  leg : U.Nonempty → d ∈ K ∨ Bonus s L d
  cost : (∑ x ∈ C, W x) + 12 * (U.card + K.card) ≤
    N.card * w + 12 * (L.card + (touched U).card)

def Modes (s : Scheme α) (C N : Finset (Finset α)) (d : α)
    (W : Finset α → ℕ) (w : ℕ) :=
  ∀ U ⊆ N, ∃ L K, Mode s C N d W w U L K

theorem PlanB.clear (p : PlanB s C N d F w) (q : Board s V W F) (sc : C ⊆ V) :
    Disjoint (touched N) (touched V) := by
  apply disjoint_left.mpr
  intro b hb
  obtain ⟨a,h,k⟩ := p.current _ hb
  exact q.unused _ _ _ h (sc k)

theorem PlanB.fresh (p : PlanB s C N d F w) (q : Board s V W F) (sc : C ⊆ V) :
    Disjoint V N := by
  apply disjoint_left.mpr
  intro x hx h
  obtain ⟨b,hb⟩ := (p.bundles _ h).present
  exact disjoint_left.mp (p.clear q sc) (mem_biUnion.mpr ⟨x,h,hb⟩) (mem_biUnion.mpr ⟨x,hx,hb⟩)

theorem PlanB.cross (p : PlanB s C N d F w) (q : Board s V W F) (sc : C ⊆ V)
    (hx : x ∈ N) (hy : y ∈ V) : Disjoint x y := by
  apply disjoint_left.mpr
  intro b hb k
  exact disjoint_left.mp (p.clear q sc) (mem_biUnion.mpr ⟨x,hx,hb⟩) (mem_biUnion.mpr ⟨y,hy,k⟩)

theorem PlanB.previous (p : PlanB s C N d F w) (q : Board s V W F)
    (ha : a ∈ s.spokes) (h : ({a} : Finset α) ∈ afterSet V C N) :
    ({a} : Finset α) ∈ V ∧ ({a} : Finset α) ∉ C := by
  rcases mem_union.mp h with h | h
  · exact mem_sdiff.mp h
  exact ((p.bundles _ h).notSpoke q.valid ⟨a,ha,rfl⟩).elim

theorem PlanB.next (p : PlanB s C N d F w) (q : Board s V W F) (sc : C ⊆ V) :
    Board s (afterSet V C N) (afterCost N W w) (afterSlots N C F) := by
  have dis := p.fresh q sc
  refine ⟨q.valid,?_,?_,?_,?_,?_,?_⟩
  · intro x hx y hy n
    rcases mem_union.mp hx with hx | hx <;> rcases mem_union.mp hy with hy | hy
    · exact q.apart _ (mem_sdiff.mp hx).1 _ (mem_sdiff.mp hy).1 n
    · exact (p.cross q sc hy (mem_sdiff.mp hx).1).symm
    · exact p.cross q sc hx (mem_sdiff.mp hy).1
    exact p.apart x hx y hy n
  · intro x hx
    rcases mem_union.mp hx with hx | hx
    · exact q.form x (mem_sdiff.mp hx).1
    exact Or.inr ⟨d,p.bundles _ hx⟩
  · intro x hx
    rcases mem_union.mp hx with hx | hx
    · have m := (mem_sdiff.mp hx).1
      simpa only [afterCost,if_neg (disjoint_left.mp dis m)] using q.spoke x m
    have f := p.fits
    unfold WeightSlots at f
    rw [afterCost,if_pos hx]
    exact iff_of_false (by omega) ((p.bundles _ hx).notSpoke q.valid)
  · intro x hx
    rcases mem_union.mp hx with hx | hx
    · have m := (mem_sdiff.mp hx).1
      simpa only [afterCost,afterSlots,if_neg (disjoint_left.mp dis m)] using q.size x m
    rw [afterCost,afterSlots,if_pos hx,if_pos hx]
    exact Or.inr p.fits
  · intro a ha
    obtain ⟨x,hx,h⟩ := q.slots _ ha
    by_cases xc : x ∈ C
    · obtain ⟨y,hy⟩ := p.nonempty
      refine ⟨y,mem_union_right _ hy,?_⟩
      rw [afterSlots,if_pos hy]
      exact mem_biUnion.mpr ⟨x,xc,h⟩
    refine ⟨x,mem_union_left _ (mem_sdiff.mpr ⟨hx,xc⟩),?_⟩
    rwa [afterSlots,if_neg (disjoint_left.mp dis hx)]
  intro b a e m h t
  obtain ⟨aV,na⟩ := p.previous q (q.valid.target _ _ _ m) h
  obtain ⟨x,hx,k⟩ := mem_biUnion.mp t
  rcases mem_union.mp hx with hx | hx
  · exact q.unused _ _ _ m aV (mem_biUnion.mpr ⟨x,(mem_sdiff.mp hx).1,k⟩)
  obtain ⟨c,f,g⟩ := p.current b (mem_biUnion.mpr ⟨x,hx,k⟩)
  exact na ((q.valid.unique _ _ _ _ _ f m).1 ▸ g)

theorem PlanB.decrease (p : PlanB s C N d F w) (sc : C ⊆ V) :
    (afterSet V C N).card < V.card := by
  have count := card_sdiff_add_card_eq_card sc
  have n := p.smaller
  exact lt_of_le_of_lt (card_union_le _ _) (by omega)

theorem PlanB.sum (p : PlanB s C N d F w) (q : Board s V W F) (sc : C ⊆ V) :
    (∑ x ∈ afterSet V C N, afterCost N W w x) + (∑ x ∈ C, W x) =
      (∑ x ∈ V, W x) + N.card * w := by
  have dis := p.fresh q sc
  have eq : ∀ x ∈ V \ C, afterCost N W w x = W x :=
    fun _ h => if_neg (disjoint_left.mp dis (mem_sdiff.mp h).1)
  have eq' : ∀ x ∈ N, afterCost N W w x = w := fun _ h => if_pos h
  rw [afterSet,sum_union (dis.mono_left sdiff_subset),sum_congr rfl eq,sum_congr rfl eq',
    sum_const,smul_eq_mul,add_right_comm,sum_sdiff sc]

end Tuza.Overlap
