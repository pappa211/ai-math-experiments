import Overlap.RequestFinish

/-! Reduction for A. The only new variable, if any, is low.
The empty replacement is allowed when two weights of three cancel. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α] {s : Scheme α}
variable {V C S N L D H A : Finset (Finset α)} {x y z t r : Finset α}
variable {W : Finset α → ℕ} {F : Finset α → Finset α}
variable {a b c d k j : α} {E P : Finset α}
variable {w : ℕ} {U R Y : Finset (Finset α)} {K : Finset α}

structure RPlan (s : Scheme α) (C N : Finset (Finset α)) (d : α)
    (F : Finset α → Finset α) (w : ℕ) : Prop where
  smaller : N.card < C.card
  apart : Apart N
  bundles : ∀ x ∈ N, Bundle s x d
  current : ∀ b ∈ touched N, ∃ a, s.mark b a d ∧ ({a} : Finset α) ∈ C
  fits : N.Nonempty → w ≤ 2 ∧ slotProfile s w (C.biUnion F)
  avoid : ∀ {x}, x ∈ N → ∀ {a b}, a ∈ x → b ∈ x → ({a,b} : Finset α) ∉ s.clauses

def RModes (s : Scheme α) (C N : Finset (Finset α)) (d : α)
    (W : Finset α → ℕ) (w : ℕ) :=
  ∀ U ⊆ N, ∃ L K, Mode s C N d W w U L K ∧ (U = ∅ → ∀ x ∈ L, W x = 6)

theorem RPlan.clear (p : RPlan s C N d F w) (q : RBoard s V W F) (sc : C ⊆ V) :
    Disjoint (touched N) (touched V) := by
  apply disjoint_left.mpr
  intro b hb
  obtain ⟨a,h,k⟩ := p.current _ hb
  exact q.unused _ _ _ h (sc k)

theorem RPlan.fresh (p : RPlan s C N d F w) (q : RBoard s V W F) (sc : C ⊆ V) :
    Disjoint V N := by
  apply disjoint_left.mpr
  intro x hx h
  obtain ⟨b,hb⟩ := (p.bundles _ h).present
  exact disjoint_left.mp (p.clear q sc) (mem_biUnion.mpr ⟨x,h,hb⟩) (mem_biUnion.mpr ⟨x,hx,hb⟩)

theorem RPlan.cross (p : RPlan s C N d F w) (q : RBoard s V W F) (sc : C ⊆ V)
    (hx : x ∈ N) (hy : y ∈ V) : Disjoint x y := by
  apply disjoint_left.mpr
  intro b hb k
  exact disjoint_left.mp (p.clear q sc) (mem_biUnion.mpr ⟨x,hx,hb⟩) (mem_biUnion.mpr ⟨y,hy,k⟩)

theorem RPlan.previous (p : RPlan s C N d F w) (q : RBoard s V W F)
    (ha : a ∈ s.spokes) (h : ({a} : Finset α) ∈ afterSet V C N) :
    ({a} : Finset α) ∈ V ∧ ({a} : Finset α) ∉ C := by
  rcases mem_union.mp h with h | h
  · exact mem_sdiff.mp h
  exact ((p.bundles _ h).notSpokeReq q.valid ⟨a,ha,rfl⟩).elim

theorem RPlan.next (p : RPlan s C N d F w) (q : RBoard s V W F) (sc : C ⊆ V) :
    RBoard s (afterSet V C N) (afterCost N W w) (afterSlots N C F) := by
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
    · rw [afterCost,if_neg (disjoint_left.mp dis (mem_sdiff.mp hx).1)]
      exact q.form x (mem_sdiff.mp hx).1
    exact Or.inr ⟨by rw [afterCost,if_pos hx]; exact (p.fits ⟨x,hx⟩).1,d,p.bundles _ hx⟩
  · intro x hx
    rcases mem_union.mp hx with hx | hx
    · have m := (mem_sdiff.mp hx).1
      simpa only [afterCost,if_neg (disjoint_left.mp dis m)] using q.spoke x m
    have f := (p.fits ⟨x,hx⟩).1
    rw [afterCost,if_pos hx]
    exact iff_of_false (by omega) ((p.bundles _ hx).notSpokeReq q.valid)
  · intro x hx
    rcases mem_union.mp hx with hx | hx
    · have m := (mem_sdiff.mp hx).1
      simpa only [afterCost,afterSlots,if_neg (disjoint_left.mp dis m)] using q.size x m
    rw [afterCost,afterSlots,if_pos hx,if_pos hx]
    exact Or.inr (p.fits ⟨x,hx⟩).2
  · intro b a e m h t
    obtain ⟨aV,na⟩ := p.previous q (q.valid.target _ _ _ m) h
    obtain ⟨x,hx,k⟩ := mem_biUnion.mp t
    rcases mem_union.mp hx with hx | hx
    · exact q.unused _ _ _ m aV (mem_biUnion.mpr ⟨x,(mem_sdiff.mp hx).1,k⟩)
    obtain ⟨c,f,g⟩ := p.current b (mem_biUnion.mpr ⟨x,hx,k⟩)
    exact na ((q.valid.unique _ _ _ _ _ f m).1 ▸ g)
  intro x hx a b ha hb
  rcases mem_union.mp hx with h | h
  · exact q.noPair (mem_sdiff.mp h).1 ha hb
  exact p.avoid h ha hb

theorem RPlan.decrease (p : RPlan s C N d F w) (sc : C ⊆ V) :
    (afterSet V C N).card < V.card := by
  have count := card_sdiff_add_card_eq_card sc
  have n := p.smaller
  exact lt_of_le_of_lt (card_union_le _ _) (by omega)

theorem RPlan.sum (p : RPlan s C N d F w) (q : RBoard s V W F) (sc : C ⊆ V) :
    (∑ x ∈ afterSet V C N, afterCost N W w x) + (∑ x ∈ C, W x) =
      (∑ x ∈ V, W x) + N.card * w := by
  have dis := p.fresh q sc
  have eq : ∀ x ∈ V \ C, afterCost N W w x = W x :=
    fun _ h => if_neg (disjoint_left.mp dis (mem_sdiff.mp h).1)
  have eq' : ∀ x ∈ N, afterCost N W w x = w := fun _ h => if_pos h
  rw [afterSet,sum_union (dis.mono_left sdiff_subset),sum_congr rfl eq,sum_congr rfl eq',
    sum_const,smul_eq_mul,add_right_comm,sum_sdiff sc]

end Tuza.Overlap
