import Research.Separation
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Choose

namespace Tuza.Label
open Finset
open scoped Classical
noncomputable section
variable {I : Type*}

private def mix (i : I) (p : (I → ℝ) × (I → ℝ)) : I → ℝ :=
  (- p.2 i / (p.1 i - p.2 i)) • p.1 + (p.1 i / (p.1 i - p.2 i)) • p.2

private theorem feasible (B : Finset I) (S : Finset (I → ℝ)) (K : Set (I → ℝ))
    (conv : Convex ℝ K) (sub : ∀ x ∈ S, x ∈ K)
    (good : ∀ y : I → ℝ, (∀ j, 0 ≤ y j) → ∃ x ∈ S, (∑ j ∈ B, x j * y j) ≤ 0) :
    ∃ x ∈ K, ∀ j ∈ B, x j ≤ 0 := by
  induction B using Finset.induction_on generalizing S K with
  | empty =>
    obtain ⟨x,h,_⟩ := good 0 (fun _ => le_rfl)
    exact ⟨x,sub _ h,by simp⟩
  | @insert i B hi ih =>
    let L := {x | x ∈ K ∧ x i ≤ (0 : ℝ)}
    have cv : Convex ℝ L := by
      intro x hx z hz a b ha hb eq
      exact ⟨conv hx.1 hz.1 ha hb eq, add_nonpos (mul_nonpos_of_nonneg_of_nonpos ha hx.2)
        (mul_nonpos_of_nonneg_of_nonpos hb hz.2)⟩
    let Z := S.filter (fun z => z i ≤ 0)
    let P := (S ×ˢ S).filter (fun p => 0 < p.1 i ∧ p.2 i < 0)
    let R := Z ∪ P.image (mix i)
    have sr (w : I → ℝ) (hw : w ∈ R) : w ∈ L := by
      rcases mem_union.mp hw with h|h
      · exact ⟨sub _ (mem_filter.mp h).1,(mem_filter.mp h).2⟩
      obtain ⟨⟨x,z⟩,m,rfl⟩ := mem_image.mp h
      obtain ⟨a,dx,dz⟩ := mem_filter.mp m
      obtain ⟨sx,sz⟩ := mem_product.mp a
      change 0 < x i at dx
      change z i < 0 at dz
      have pos : 0 < x i - z i := sub_pos.mpr (dz.trans dx)
      constructor
      · exact conv (sub _ sx) (sub _ sz) (div_nonneg (neg_nonneg.mpr dz.le) pos.le)
          (div_nonneg dx.le pos.le) (by rw [← add_div,neg_add_eq_sub,div_self pos.ne'])
      simp only [mix,Pi.add_apply,Pi.smul_apply,smul_eq_mul]
      exact le_of_eq (by ring)
    have step (y : I → ℝ) (hy : ∀ j, 0 ≤ y j) :
        ∃ w ∈ R, (∑ j ∈ B, w j * y j) ≤ 0 := by
      let f (x : I → ℝ) := ∑ j ∈ B, x j * y j
      have line (t : ℝ) (ht : 0 ≤ t) : ∃ x ∈ S, f x + x i * t ≤ 0 := by
        let y' (j) := if j = i then t else y j
        obtain ⟨x,hx,xp⟩ := good y' (fun j => by unfold y'; split; exact ht; exact hy j)
        refine ⟨x,hx,?_⟩
        have same : (∑ j ∈ B, x j * y' j) = f x := by
          refine sum_congr rfl ?_
          intro j hj
          have ne : j ≠ i := by rintro rfl; contradiction
          simp [y',ne]
        rw [sum_insert hi, same] at xp
        simpa [y',add_comm] using xp
      rcases scalar_alternative S (fun x => x i) f line with ⟨z,hz,dz,b⟩ | ⟨x,hx,z,hz,dx,dz,b⟩
      · exact ⟨z,mem_union_left _ (mem_filter.mpr ⟨hz,dz⟩),b⟩
      have mem : (x,z) ∈ P := mem_filter.mpr ⟨mem_product.mpr ⟨hx,hz⟩,dx,dz⟩
      refine ⟨_,mem_union_right _ (mem_image_of_mem (mix i) mem),?_⟩
      have eq : (∑ j ∈ B, mix i (x,z) j * y j) =
          (-z i * f x + x i * f z) / (x i - z i) := by
        simp only [mix,Pi.add_apply,Pi.smul_apply,smul_eq_mul,add_mul,mul_assoc,sum_add_distrib,
          ← mul_sum]
        dsimp only [f]
        ring
      rw [eq]
      exact div_nonpos_of_nonpos_of_nonneg b (sub_nonneg.mpr (dz.trans dx).le)
    obtain ⟨x,hx,hh⟩ := ih R L cv sr step
    exact ⟨x,hx.1,fun j hj => (mem_insert.mp hj).elim (fun e => e.symm ▸ hx.2) (hh _)⟩

theorem finite_mixture {A : Type*} [Fintype I] [Fintype A]
    (P : A → Prop) (l : A → I → ℝ) (b : I → ℝ)
    (good : ∀ y : I → ℝ, (∀ i, 0 ≤ y i) →
      ∃ a, P a ∧ (∑ i, l a i * y i) ≤ ∑ i, b i * y i) :
    ∃ (J : Type) (_ : Fintype J) (p : J → ℝ) (a : J → A),
      (∀ j, 0 ≤ p j) ∧ (∑ j, p j) = 1 ∧ (∀ j, P (a j)) ∧
      ∀ i, (∑ j, p j * l (a j) i) ≤ b i := by
  let g (a) (i) := l a i - b i
  let S := (univ.filter P).image g
  have sub (x) (hx : x ∈ S) := subset_convexHull ℝ (S : Set (I → ℝ)) hx
  have dual (y : I → ℝ) (hy : ∀ i, 0 ≤ y i) : ∃ x ∈ S, (∑ i, x i * y i) ≤ 0 := by
    obtain ⟨a,h,c⟩ := good y hy
    exact ⟨g a,mem_image_of_mem g (mem_filter.mpr ⟨mem_univ a,h⟩),by
      simpa only [g,sub_mul,sum_sub_distrib,sub_nonpos] using c⟩
  obtain ⟨x,hx,le⟩ := feasible univ S _ (convex_convexHull ℝ _) sub dual
  obtain ⟨J,inst,p,z,hp,one,hz,eq⟩ := mem_convexHull_iff_exists_fintype.mp hx
  have choose_rep (j) : ∃ a, P a ∧ g a = z j := by
    obtain ⟨a,h,e⟩ := mem_image.mp (show z j ∈ S from hz j)
    exact ⟨a,(mem_filter.mp h).2,e⟩
  choose a ha he using choose_rep
  refine ⟨J,inst,p,a,hp,one,ha,?_⟩
  intro i
  have ei := congrFun eq i
  simp only [sum_apply,Pi.smul_apply,smul_eq_mul,← he,g,mul_sub,sum_sub_distrib,
    ← sum_mul,one,one_mul] at ei
  exact sub_nonpos.mp (ei.le.trans (le i (mem_univ i)))

end
end Tuza.Label
