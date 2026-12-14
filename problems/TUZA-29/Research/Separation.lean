import Mathlib.Analysis.Convex.Combination
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Data.Finset.Max
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Elementary finite separation by eliminating one coordinate at a time. -/
namespace Tuza.Label
open Finset
open scoped Classical
noncomputable section

private theorem boundary {A : Type*} (S : Finset A) (d f : A → ℝ) (q : ℝ)
    (h : ∀ t : ℝ, q < t → ∃ z ∈ S, d z < 0 ∧ f z + d z * t ≤ 0) :
    ∃ z ∈ S, d z < 0 ∧ f z + d z * q ≤ 0 := by
  let Z := S.filter (fun z => d z < 0)
  have ne : Z.Nonempty := by
    obtain ⟨z,hz,neg,_⟩ := h (q+1) (by linarith)
    exact ⟨z,mem_filter.mpr ⟨hz,neg⟩⟩
  let r (z : A) := f z / (- d z)
  obtain ⟨z,hz,minz⟩ := exists_min_image Z r ne
  obtain ⟨s,neg⟩ := mem_filter.mp hz
  refine ⟨z,s,neg,?_⟩
  have cut : r z ≤ q := by
    by_contra! lt
    obtain ⟨w,hw,nw,p⟩ := h ((q+r z)/2) (by linarith)
    have u : r w ≤ (q+r z)/2 := (div_le_iff₀ (neg_pos.mpr nw)).mpr (by linarith)
    have b := minz w (mem_filter.mpr ⟨hw,nw⟩)
    linarith
  have a := (div_le_iff₀ (neg_pos.mpr neg)).mp cut
  linarith

theorem scalar_alternative {A : Type*} (S : Finset A) (d f : A → ℝ)
    (h : ∀ t : ℝ, 0 ≤ t → ∃ z ∈ S, f z + d z * t ≤ 0) :
    (∃ z ∈ S, d z ≤ 0 ∧ f z ≤ 0) ∨
    (∃ x ∈ S, ∃ z ∈ S, 0 < d x ∧ d z < 0 ∧ - d z * f x + d x * f z ≤ 0) := by
  by_cases single : ∃ z ∈ S, d z ≤ 0 ∧ f z ≤ 0
  · exact .inl single
  right
  let X := S.filter (fun x => 0 < d x)
  obtain ⟨b,hb,fb⟩ := h 0 le_rfl
  simp only [mul_zero, add_zero] at fb
  have db : 0 < d b := lt_of_not_ge (fun k => single ⟨b,hb,k,fb⟩)
  have mem : b ∈ X := mem_filter.mpr ⟨hb,db⟩
  let r (x : A) := -f x / d x
  obtain ⟨x,hx,mx⟩ := exists_max_image X r ⟨b,mem⟩
  obtain ⟨sx,dx⟩ := mem_filter.mp hx
  have q : 0 ≤ r x := le_trans (div_nonneg (neg_nonneg.mpr fb) db.le) (mx _ mem)
  have lim (t) (ht : r x < t) : ∃ z ∈ S, d z < 0 ∧ f z + d z * t ≤ 0 := by
    obtain ⟨z,hz,hf⟩ := h t (q.trans ht.le)
    refine ⟨z,hz,?_,hf⟩
    by_contra! ge
    rcases ge.eq_or_lt with eq|lt
    · exact single ⟨z,hz,eq.ge,by rw [← eq] at hf; linarith⟩
    have l : t ≤ r z := (le_div_iff₀ lt).mpr (by linarith)
    exact ht.not_ge (l.trans (mx _ (mem_filter.mpr ⟨hz,lt⟩)))
  obtain ⟨z,hz,dz,hf⟩ := boundary S d f (r x) lim
  refine ⟨x,sx,z,hz,dx,dz,?_⟩
  have a := mul_nonpos_of_nonpos_of_nonneg hf dx.le
  have g : r x * d x = - f x := div_mul_cancel₀ _ dx.ne'
  rw [add_mul,mul_assoc,g] at a
  linarith

end
end Tuza.Label
