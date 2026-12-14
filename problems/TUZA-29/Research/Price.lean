import Mathlib.Algebra.BigOperators.Pi
import Research.Select

/-! Exact integration of the per-threshold exchanges followed by a single half-weight cut. -/
namespace Tuza.Label
open Finset
open scoped Classical
noncomputable section
variable {V : Type*} [DecidableEq V]
variable {F C : Finset (Finset V)}
variable {w a y : Finset V → ℝ}

private def earn (χ : V → Bool) (a y w : Finset V → ℝ) (c : Finset V) : ℝ → ℝ :=
  w c • (bar (spanEnd (a c) (y c)) - if Cross χ c then 0 else bar (cutEnd (a c) (y c)))

omit [DecidableEq V] in
private theorem earn_apply (χ : V → Bool) (a y w : Finset V → ℝ) (c : Finset V) (t : ℝ) :
    earn χ a y w c t = if Drop χ a y t c then w c else 0 := by
  by_cases x : Cross χ c
  · simp [earn,x,Drop,bar]
  by_cases e : t < spanEnd (a c) (y c)
  · by_cases l : y c ≤ t
    · simp [earn,x,Drop,bar,cutEnd,e,l,not_lt.mpr l]
    simp [earn,x,Drop,bar,cutEnd,e,l,lt_of_not_ge l]
  simp [earn,x,Drop,bar,cutEnd,e]

private theorem span_identity (a y : ℝ) (hy : 0 ≤ y) :
    2 * spanEnd a y - cutEnd a y = max 0 (a - y) := by
  unfold cutEnd spanEnd
  rcases le_total a y with h|h
  · have e : a-y ≤ 0 := by linarith
    rw [max_eq_left ((min_le_left _ _).trans e), max_eq_left e, min_eq_left hy]
    ring
  rw [max_eq_right (by linarith : 0 ≤ a - y), max_eq_right (le_min (by linarith) (by linarith))]
  rcases le_total a (2*y) with k|k
  · rw [min_eq_left (show a-y ≤ a/2 by linarith), min_eq_left (by linarith)]
    ring
  rw [min_eq_right (show a/2 ≤ a-y by linarith), min_eq_right (by linarith)]
  ring

omit [DecidableEq V] in
private theorem earn_eval (χ : V → Bool) (a y w : Finset V → ℝ) (c : Finset V)
    (L : Eval) (hf : L (bar (spanEnd (a c) (y c))) = spanEnd (a c) (y c))
    (hg : L (bar (cutEnd (a c) (y c))) = cutEnd (a c) (y c)) :
    L (earn χ a y w c) =
    w c * (spanEnd (a c) (y c) - cutEnd (a c) (y c)) +
      (if Cross χ c then w c * cutEnd (a c) (y c) else 0) := by
  by_cases h : Cross χ c <;> simp [earn,h,hf,hg]; ring

theorem price_bound [Fintype V] (f : Triangles F) (opt : Opt F C w)
    (p : Price F C a y) (hy : ∀ e, 0 ≤ y e) :
    (∑ c ∈ C, w c * max 0 (a c - y c)) ≤ 2 * ∑ e ∈ support F \ C, w e * y e := by
  let U := support F \ C
  let u (e : Finset V) := spanEnd (a e) (y e)
  let v (e : Finset V) := cutEnd (a e) (y e)
  let s := (C.image u ∪ C.image v) ∪ U.image y
  have hC (e) (he : e ∈ C) : e.card = 2 := by
    obtain ⟨T,_,h⟩ := mem_biUnion.mp (opt.1 he)
    exact (mem_edges.mp h).2
  obtain ⟨χ,hχ⟩ := half_cut C hC (fun e => w e * v e)
  have pos (r) (hr : r ∈ s) : 0 ≤ r := by
    simp only [s,mem_union,mem_image] at hr
    rcases hr with (⟨e,_,rfl⟩|⟨e,_,rfl⟩)|⟨e,_,rfl⟩
    · exact le_max_left .. 
    · exact le_min (le_max_left ..) (hy _)
    exact hy _
  obtain ⟨L,good,ev⟩ := quadrature s pos
  have pt (t : ℝ) (ht : 0 ≤ t) :
      (∑ c ∈ C, earn χ a y w c) t ≤ (∑ e ∈ U, w e • bar (y e)) t := by
    rw [sum_apply,sum_apply]
    simpa only [earn_apply,Pi.smul_apply,smul_eq_mul,bar,mul_ite,mul_one,mul_zero] using
      threshold f opt p χ t ht
  have b := good _ _ pt
  rw [map_sum,map_sum] at b
  have eu (e) (he : e ∈ U) : L (w e • bar (y e)) = w e * y e := by
    rw [map_smul, ev _ (mem_union_right _ (mem_image_of_mem y he)),smul_eq_mul]
  have ec (c) (hc : c ∈ C) : L (earn χ a y w c) =
      w c * (u c - v c) + (if Cross χ c then w c * v c else 0) :=
    earn_eval χ a y w c L
      (ev _ (mem_union_left _ (mem_union_left _ (mem_image_of_mem u hc))))
      (ev _ (mem_union_left _ (mem_union_right _ (mem_image_of_mem v hc))))
  rw [sum_congr rfl eu, sum_congr rfl ec, sum_add_distrib] at b
  have ar (c) (_ : c ∈ C) :
      w c * max 0 (a c - y c) = 2 * (w c * (u c - v c)) + w c * v c := by
    rw [← span_identity (a c) (y c) (hy _)]
    dsimp only [u,v]
    ring
  rw [sum_congr rfl ar, sum_add_distrib, ← mul_sum]
  change _ ≤ 2 * ∑ e ∈ U, w e * y e
  linarith only [b,hχ]

end
end Tuza.Label
