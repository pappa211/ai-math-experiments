import Research.Price
import Research.Convex

/-! Simultaneous weighted fractional representation of every optimal pair cover. -/
namespace Tuza.Label
open Finset
open scoped Classical
noncomputable section
variable {V : Type*} [DecidableEq V] [Fintype V]
variable {F C : Finset (Finset V)} {w : Finset V → ℝ}

/-- A representative of each label in C. Values outside C are immaterial. -/
def Represents (F C : Finset (Finset V)) (r : Finset V → Finset V) : Prop :=
  ∀ c ∈ C, r c ∈ F ∧ c ∈ edges (r c)

/-- All uses are charged, including the designated edge c and coincident choices. -/
def load (C : Finset (Finset V)) (w : Finset V → ℝ)
    (r : Finset V → Finset V) (e : Finset V) : ℝ :=
  ∑ c ∈ C, if e ∈ edges (r c) then w c else 0

private theorem charge (r : Finset V → Finset V) (y : Finset V → ℝ) :
    (∑ e, load C w r e * y e) = ∑ c ∈ C, w c * ∑ e ∈ edges (r c), y e := by
  simp only [load,sum_mul]
  rw [sum_comm]
  refine sum_congr rfl (fun c _ => ?_)
  simp only [ite_mul,zero_mul,← sum_filter]
  rw [← mul_sum]
  have filtereq : univ.filter (fun e => e ∈ edges (r c)) = edges (r c) := by
    ext e
    simp only [mem_filter,mem_univ,true_and]
  rw [filtereq]

private theorem cheap (f : Triangles F) (opt : Opt F C w) (hw : ∀ e, 0 ≤ w e)
    (y : Finset V → ℝ) (hy : ∀ e, 0 ≤ y e) :
    ∃ r, Represents F C r ∧ (∑ e, load C w r e * y e) ≤ ∑ e, (2*w e) * y e := by
  let cost (T) := ∑ e ∈ edges T, y e
  have local_min (c) : ∃ T, c ∈ C → T ∈ F ∧ c ∈ edges T ∧
      ∀ Q ∈ F, c ∈ edges Q → cost T ≤ cost Q := by
    by_cases b : c ∈ C
    · let M := F.filter (fun T => c ∈ edges T)
      obtain ⟨Q,hQ,q⟩ := mem_biUnion.mp (opt.1 b)
      obtain ⟨T,hT,lb⟩ := exists_min_image M cost ⟨Q,mem_filter.mpr ⟨hQ,q⟩⟩
      obtain ⟨h1,h2⟩ := mem_filter.mp hT
      exact ⟨T, fun _ => ⟨h1,h2,fun Q hQ q => lb Q (mem_filter.mpr ⟨hQ,q⟩)⟩⟩
    exact ⟨∅,fun h => (b h).elim⟩
  choose r hr using local_min
  refine ⟨r,fun c h => ⟨(hr c h).1,(hr c h).2.1⟩,?_⟩
  let a (c) := cost (r c) - y c
  have p : Price F C a y := by
    intro T hT c hc h
    unfold a
    rw [sub_add_cancel]
    exact (hr _ hc).2.2 T hT h
  have bound := price_bound f opt p hy
  have one (c) (_ : c ∈ C) :
      w c * cost (r c) ≤ w c * max 0 (a c - y c) + 2 * (w c * y c) := by
    have v := mul_le_mul_of_nonneg_left (le_max_right (0:ℝ) (a c - y c)) (hw c)
    dsimp only [a] at v
    linarith
  have inc : (∑ e ∈ support F, w e * y e) ≤ ∑ e, w e * y e :=
    sum_le_sum_of_subset_of_nonneg (subset_univ _) (fun e _ _ => mul_nonneg (hw e) (hy e))
  rw [← sum_sdiff (f := fun e => w e * y e) opt.1] at inc
  rw [charge]
  simp only [mul_assoc,← mul_sum]
  have op := sum_le_sum one
  rw [sum_add_distrib, ← mul_sum] at op
  change (∑ c ∈ C, w c * cost (r c)) ≤ _
  linarith only [op,bound,inc]

/-- There is a distribution on simultaneous representative maps with expected
pair load at most twice the pair cost. No integrality conclusion is implicit. -/
theorem weighted_representation (f : Triangles F) (opt : Opt F C w) (hw : ∀ e, 0 ≤ w e) :
    ∃ (J : Type) (_ : Fintype J) (p : J → ℝ) (r : J → Finset V → Finset V),
      (∀ j, 0 ≤ p j) ∧ (∑ j, p j) = 1 ∧ (∀ j, Represents F C (r j)) ∧
      ∀ e, (∑ j, p j * load C w (r j) e) ≤ 2 * w e :=
  finite_mixture _ _ _ (cheap f opt hw)

theorem unit_representation (f : Triangles F) (sub : C ⊆ support F)
    (cov : Covers F C) (sz : C.card = tau F) :
    ∃ (J : Type) (_ : Fintype J) (p : J → ℝ) (r : J → Finset V → Finset V),
      (∀ j, 0 ≤ p j) ∧ (∑ j, p j) = 1 ∧ (∀ j, Represents F C (r j)) ∧
      ∀ e, (∑ j, p j * load C (fun _ => 1) (r j) e) ≤ 2 := by
  have opt : Opt F C (fun _ => 1) := by
    refine ⟨sub,cov,?_⟩
    intro D hd
    simpa [sz] using (tau_le_card hd : tau F ≤ D.card)
  simpa using weighted_representation f opt (fun _ => zero_le_one)

end
end Tuza.Label
