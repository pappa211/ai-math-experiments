import Overlap.SpokeCore

/-! The three-vertex case. Select the older bundle and release one
new base using exactly its leg. No artificial binary edges are needed. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α] {s : Scheme α}
variable {V C S N L D H A : Finset (Finset α)} {x y z t r : Finset α}
variable {W : Finset α → ℕ} {F : Finset α → Finset α}
variable {a b c d k j : α} {E P : Finset α}
variable {w : ℕ} {U R Y : Finset (Finset α)} {K : Finset α}

theorem Board.triangle_step (q : Board s V W F) (sc : C ⊆ V)
    (o : OddCore (binaryGraph s) C) (tiny : Tiny W (endsOf C W))
    (two : (endsOf C W).card = 2) (size : C.card = 3) : Reduces s C W F := by
  obtain ⟨fit,cost⟩ := q.two_fee sc two tiny
  have count := arm_counts C W
  obtain ⟨y,hy⟩ := card_pos.mp (show 0 < (arms C W).card by omega)
  obtain ⟨yc,wy⟩ := mem_filter.mp hy
  obtain ⟨a,ha,rfl⟩ := q.single (sc yc) wy
  obtain ⟨d,x,hx,u⟩ := q.triangle_bundle sc o size
  have ne : x ≠ {a} := fun h => u.notSpoke q.valid ⟨a,ha,h⟩
  obtain ⟨_,i,hi,j,hj,h⟩ := o.three size hx yc ne
  rw [mem_singleton] at hj
  subst j
  obtain ⟨k,g⟩ := u.marks i hi
  obtain ⟨b,m⟩ := q.valid.propagate i k d g a ha h
  have pack : Bundle s {b} d := by
    refine ⟨singleton_nonempty _,by simp,?_⟩
    intro z hz
    rw [mem_singleton.mp hz]
    exact ⟨a,m⟩
  have current : ∀ t ∈ ({b} : Finset α), ∃ a, s.mark t a d ∧ ({a} : Finset α) ∈ C := by
    intro t ht
    rw [mem_singleton.mp ht]
    exact ⟨a,m,yc⟩
  have p := single_plan o pack current fit
  refine ⟨_,_,_,p,?_⟩
  intro U un
  by_cases empty : U = ∅
  · subst U
    exact mode_none o tiny (by simpa [CycleCost] using cost) d
  have eq : U = {{b}} := by
    apply eq_of_subset_of_card_le un
    rw [card_singleton]
    exact card_pos.mpr (nonempty_iff_ne_empty.mpr empty)
  subst U
  have stable : Stable (binaryGraph s) {x} := by
    intro i hi j hj e
    exact e.ne ((mem_singleton.mp hi).trans (mem_singleton.mp hj).symm)
  refine ⟨{x},∅,singleton_subset_iff.mpr hx,stable,?_,fun n => (n rfl).elim,
    fun _ => Or.inr ⟨x,mem_singleton_self _,u⟩,?_⟩
  · intro z hz c h hc
    have zb : z = b := by simpa [touched] using hz
    subst z
    have ca := (q.valid.unique _ _ _ _ _ h m).1
    subst c
    exact ne (mem_singleton.mp hc).symm
  simp [touched]
  omega

theorem Board.reduce (q : Board s V W F) (sc : C ⊆ V)
    (o : OddCore (binaryGraph s) C) (tiny : Tiny W (endsOf C W)) : Reduces s C W F := by
  have count := arm_counts C W
  have three := o.size
  by_cases empty : (endsOf C W).card = 0
  · exact q.spoke_step sc o tiny empty
  by_cases one : (endsOf C W).card = 1
  · obtain ⟨w,fit,cost⟩ := q.one_fee sc one
    exact q.pair_step sc o tiny (o.adjacent (filter_subset _ _) (by omega)) fit cost
  have two : (endsOf C W).card = 2 := by
    rcases tiny with h | ⟨h,_⟩ <;> omega
  by_cases size : C.card = 3
  · exact q.triangle_step sc o tiny two size
  obtain ⟨fit,cost⟩ := q.two_fee sc two tiny
  exact q.pair_step sc o tiny (o.adjacent (filter_subset _ _) (by omega)) fit cost

theorem Board.solve (q : Board s V W F) : Solvable s V W F :=
  q.induct (fun _ _ _ r _ sc o tiny => r.reduce sc o tiny)

end Tuza.Overlap
