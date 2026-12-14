import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Module.Pi
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Data.Finset.Max

/-! A positive finite sum of evaluations integrating a finite list of initial intervals.
This avoids any use of infinite integrals for the threshold exchange. -/
namespace Tuza.Label
open Finset
noncomputable section

def bar (r t : ℝ) : ℝ := if t < r then 1 else 0

abbrev Eval := (ℝ → ℝ) →ₗ[ℝ] ℝ

def Good (L : Eval) : Prop :=
  ∀ f g : ℝ → ℝ, (∀ t, 0 ≤ t → f t ≤ g t) → L f ≤ L g

private def addSlice (L : Eval) (m a : ℝ) : Eval where
  toFun f := L f + (a-m) * f m
  map_add' f g := by simp [mul_add]; ring
  map_smul' c f := by simp; ring

private theorem quadrature_aux (s : Finset ℝ) (hn : ∀ r ∈ s, 0 ≤ r) :
    ∃ (m : ℝ) (L : Eval), 0 ≤ m ∧ (m = 0 ∨ m ∈ s) ∧ Good L ∧
      (∀ r ∈ s, L (bar r) = r) ∧ ∀ r, m ≤ r → L (bar r) = m := by
  induction s using Finset.strongInductionOn with
  | _ s ih =>
    rcases s.eq_empty_or_nonempty with rfl|hs
    · exact ⟨0, 0, le_rfl, Or.inl rfl, fun _ _ _ => le_rfl, by simp, by simp⟩
    let a := s.max' hs
    have ha : a ∈ s := max'_mem s hs
    have upper : ∀ r ∈ s, r ≤ a := fun r hr => le_max' s r hr
    obtain ⟨m,L,hm,hmem,pos,atS,above⟩ := ih (s.erase a) (erase_ssubset ha)
      (fun r hr => hn _ (mem_of_mem_erase hr))
    have ma : m ≤ a := hmem.elim (fun e => e.symm ▸ hn _ ha)
      (fun h => upper m (mem_of_mem_erase h))
    have bound : ∀ r ∈ s.erase a, r ≤ m := by
      intro r hr
      by_contra! gt
      exact gt.ne ((above r gt.le).symm.trans (atS r hr))
    have endval (r : ℝ) (hr : a ≤ r) : addSlice L m a (bar r) = a := by
      change L (bar r) + (a-m) * bar r m = a
      rw [above r (ma.trans hr)]
      rcases ma.eq_or_lt with e | lt
      · rw [e]; ring
      simp [bar, lt_of_lt_of_le lt hr]
    refine ⟨a,addSlice L m a,hn _ ha,Or.inr ha,?_,?_,endval⟩
    · intro f g h
      exact add_le_add (pos _ _ h)
        (mul_le_mul_of_nonneg_left (h _ hm) (sub_nonneg.mpr ma))
    intro r hr
    by_cases e : r = a
    · exact (endval _ e.ge).trans e.symm
    have x := mem_erase.mpr ⟨e,hr⟩
    change L (bar r) + (a-m) * bar r m = r
    rw [atS r x]
    simp [bar, not_lt.mpr (bound r x)]

theorem quadrature (s : Finset ℝ) (hn : ∀ r ∈ s, 0 ≤ r) :
    ∃ L : Eval, Good L ∧ ∀ r ∈ s, L (bar r) = r := by
  obtain ⟨_,L,_,_,h,g,_⟩ := quadrature_aux s hn
  exact ⟨L,h,g⟩

end
end Tuza.Label
