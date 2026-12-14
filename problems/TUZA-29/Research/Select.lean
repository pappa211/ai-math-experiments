import Research.Cut

/-! Threshold exchange at a weighted minimum cover. -/
namespace Tuza.Label
open Finset
open scoped Classical
noncomputable section
set_option linter.unusedSectionVars false
variable {V : Type*} [DecidableEq V]
variable {F C : Finset (Finset V)}
variable {w a y : Finset V → ℝ}

/-- The price a is a lower bound on the sum of the two partner prices. -/
def Price (F C : Finset (Finset V)) (a y : Finset V → ℝ) : Prop :=
  ∀ T ∈ F, ∀ c ∈ C, c ∈ edges T → a c + y c ≤ ∑ e ∈ edges T, y e

def Opt (F C : Finset (Finset V)) (w : Finset V → ℝ) : Prop :=
  C ⊆ support F ∧ Covers F C ∧
  ∀ D, Covers F D → (∑ c ∈ C, w c) ≤ ∑ d ∈ D, w d

def spanEnd (a y : ℝ) := max 0 (min (a-y) (a/2))
def cutEnd (a y : ℝ) := min (spanEnd a y) y

def Drop (χ : V → Bool) (a y : Finset V → ℝ) (t : ℝ) (c : Finset V) : Prop :=
  t < spanEnd (a c) (y c) ∧ (Cross χ c ∨ y c ≤ t)

private theorem exposed (χ : V → Bool) {t : ℝ} (ht : 0 ≤ t)
    {c : Finset V} (h : Drop χ a y t c) :
    t < a c - y c ∧ 2*t < a c := by
  have d := lt_min_iff.mp ((lt_max_iff.mp h.1).resolve_left (not_lt.mpr ht))
  exact ⟨d.1, by linarith [d.2]⟩

theorem threshold_cover (f : Triangles F) (cov : Covers F C) (p : Price F C a y)
    (χ : V → Bool) (t : ℝ) (ht : 0 ≤ t) :
    Covers F ((C \ C.filter (Drop χ a y t)) ∪ ((support F \ C).filter (fun e => t < y e))) := by
  intro T hT
  by_contra! no
  have del (c : Finset V) (hc : c ∈ edges T) (b : c ∈ C) : Drop χ a y t c := by
    by_contra notdel
    exact no c (mem_union_left _ (mem_sdiff.mpr
      ⟨b,fun h => notdel (mem_filter.mp h).2⟩)) hc
  have high (c : Finset V) (hc : c ∈ edges T) (k : t < y c) : c ∈ C := by
    by_contra notc
    have h : c ∈ support F := mem_biUnion.mpr ⟨T,hT,hc⟩
    exact no c (mem_union_right _ (mem_filter.mpr ⟨mem_sdiff.mpr ⟨h,notc⟩,k⟩)) hc
  have aux (c : Finset V) (hc : c ∈ edges T) (b : c ∈ C) :
      y c + 2*t < ∑ e ∈ edges T, y e ∧
      2*y c + t < ∑ e ∈ edges T, y e := by
    have d := exposed χ ht (del c hc b)
    have l := p _ hT _ b hc
    constructor <;> linarith
  obtain ⟨c,hcC,hc⟩ := cov _ hT
  have n : ((edges T).erase c).card = 2 := by
    rw [card_erase_of_mem hc]
    simp [edges,f T hT]
  obtain ⟨d,e,de,s⟩ := card_eq_two.mp n
  have hd : d ∈ edges T := mem_of_mem_erase (a := c) (by rw [s]; simp)
  have he : e ∈ edges T := mem_of_mem_erase (a := c) (by rw [s]; simp)
  have sy : (∑ i ∈ edges T, y i) = y c + (y d + y e) := by
    rw [← add_sum_erase _ y hc, s, sum_insert (by simp [de]),sum_singleton]
  have ac := aux c hc hcC
  have ld : t < y d := by
    by_contra! le
    have le' : t < y e := by linarith
    have ae := aux _ he (high _ he le')
    linarith
  have ad := aux _ hd (high _ hd ld)
  have le : t < y e := by linarith
  have ae := aux _ he (high _ he le)
  have lc : t < y c := by linarith
  apply no_tricut χ T (f _ hT)
  intro i hi
  have lt : t < y i := by
    rw [← insert_erase hc,s] at hi
    simp only [mem_insert,mem_singleton] at hi
    rcases hi with rfl|rfl|rfl <;> assumption
  exact (del i hi (high _ hi lt)).2.resolve_right (not_le.mpr lt)

theorem threshold (f : Triangles F) (opt : Opt F C w) (p : Price F C a y)
    (χ : V → Bool) (t : ℝ) (ht : 0 ≤ t) :
    (∑ c ∈ C, if Drop χ a y t c then w c else 0) ≤
    ∑ e ∈ support F \ C, if t < y e then w e else 0 := by
  let D := C.filter (Drop χ a y t)
  let A := (support F \ C).filter (fun e => t < y e)
  have b := opt.2.2 _ (threshold_cover f opt.2.1 p χ t ht)
  have dis : Disjoint (C \ D) A := by
    refine disjoint_left.mpr (fun _ hx ha => ?_)
    exact (mem_sdiff.mp (mem_filter.mp ha).1).2 (mem_sdiff.mp hx).1
  change _ ≤ ∑ e ∈ (C \ D) ∪ A, w e at b
  rw [sum_union dis, ← sum_sdiff (f := w) (show D ⊆ C from filter_subset ..)] at b
  rw [← sum_filter, ← sum_filter]
  exact le_of_add_le_add_left b

end
end Tuza.Label
