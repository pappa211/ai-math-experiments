import Research.Family
import Research.Integrate
import Mathlib.Data.Fintype.Pi

/-! Binary point cuts avoid deleting all three sides of any member. -/
namespace Tuza.Label
open Finset
open scoped Classical
noncomputable section
variable {V : Type*}

def Cross (χ : V → Bool) (e : Finset V) : Prop :=
  ∃ x ∈ e, ∃ z ∈ e, χ x ≠ χ z

private theorem pair_cross [DecidableEq V] (χ : V → Bool) (x z : V) :
    Cross χ {x,z} ↔ χ x ≠ χ z := by
  unfold Cross
  simp [ne_comm]

theorem no_tricut (χ : V → Bool) (T : Finset V) (h : T.card = 3) :
    ¬∀ e ∈ edges T, Cross χ e := by
  intro hh
  obtain ⟨x,y,z,xy,xz,yz,rfl⟩ := card_eq_three.mp h
  have a := (pair_cross χ x y).mp (hh _ (mem_edges.mpr ⟨by simp,by simp [xy]⟩))
  have b := (pair_cross χ x z).mp (hh _ (mem_edges.mpr ⟨by simp,by simp [xz]⟩))
  have c := (pair_cross χ y z).mp (hh _ (mem_edges.mpr ⟨by simp,by simp [yz]⟩))
  cases hx : χ x <;> cases hy : χ y <;> cases hz : χ z <;> simp_all

private theorem cross_sum [Fintype V] (e : Finset V) (he : e.card = 2) (b : ℝ) :
    2 * ∑ χ : V → Bool, (if Cross χ e then b else 0) =
      (Fintype.card (V → Bool) : ℝ) * b := by
  obtain ⟨x,z,xz,rfl⟩ := card_eq_two.mp he
  let d (χ : V → Bool) (u : V) := if u = x then !(χ u) else χ u
  have inv : Function.Involutive d := by
    intro χ
    funext u
    by_cases ux : u = x <;> simp [d,ux]
  let f (χ : V → Bool) := if Cross χ {x,z} then b else 0
  have eq (χ : V → Bool) : f χ + f (d χ) = b := by
    simp only [f,d,pair_cross, ↓reduceIte, if_neg (Ne.symm xz)]
    cases χ x <;> cases χ z <;> simp
  change 2 * ∑ χ, f χ = _
  rw [two_mul]
  conv_lhs =>
    rhs
    rw [← Equiv.sum_comp (Function.Involutive.toPerm d inv) f]
  change (∑ χ, f χ) + (∑ χ, f (d χ)) = _
  rw [← sum_add_distrib]
  simp [eq]

theorem half_cut [Fintype V] (C : Finset (Finset V))
    (h : ∀ e ∈ C, e.card = 2) (g : Finset V → ℝ) :
    ∃ χ : V → Bool, (∑ e ∈ C, g e) ≤ 2 * ∑ e ∈ C, (if Cross χ e then g e else 0) := by
  by_contra! no
  have a := sum_lt_sum_of_nonempty (univ_nonempty (α := V → Bool))
    (fun χ _ => no χ)
  rw [← mul_sum, sum_comm, mul_sum] at a
  have eq (e) (he : e ∈ C) := cross_sum e (h e he) (g e)
  rw [sum_congr rfl eq, ← mul_sum] at a
  simp at a

end
end Tuza.Label
