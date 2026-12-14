import Research.Family

/-! Logical transfer from a local lifting theorem for a structural class.
The class and all its lifting properties are arguments, not axioms.
Nothing in this module asserts that the jump obstruction is impossible. -/
namespace Tuza.Family
open Finset
set_option linter.unusedSectionVars false
variable {V : Type*} [DecidableEq V]
variable {F K : Finset (Finset V)}
variable {D : Finset (Finset V) → Prop}

def Good (D : Finset (Finset V) → Prop) (F : Finset (Finset V)) : Prop :=
  Bounded F ∧ (tau F = 2 * nu F → D F)

/-- Three externally visible requirements for the forward transfer.
Here D should include the allowed enlargements of the cores. -/
structure Lifting (D : Finset (Finset V) → Prop) : Prop where
  empty : D ∅
  extend : ∀ {K F}, Triangles F → K ⊆ F → D K → tau K = 2 * nu K →
    nu K = nu F → D F ∧ Bounded F
  neighbor : ∀ {F}, Triangles F → Critical F → tau F = 2 * nu F →
    (∀ K ⊂ F, Good D K) →
    (∃ K ⊆ F, nu K + 1 = nu F ∧ tau K = 2 * nu K) → D F

def StepDown (D : Finset (Finset V) → Prop) : Prop :=
  ∀ F, Triangles F → F.Nonempty → D F → tau F = 2 * nu F →
    ∃ K ⊆ F, nu K + 1 = nu F ∧ tau K = 2 * nu K

theorem shrink_bad (lift : Lifting D) (f : Triangles F) (bad : ¬ Good D F) :
    ∃ H ⊆ F, TightJump H ∧ Critical H ∧ ¬ D H ∧ ∀ K ⊂ H, Good D K := by
  obtain ⟨H,sub,err,mn⟩ := least (fun H => ¬ Good D H) bad
  have v := triangles_mono sub f
  have sm : ∀ K ⊂ H, Good D K := fun K lt => Classical.byContradiction (mn K lt)
  have ne : H.Nonempty := by
    by_contra n
    apply err
    rw [not_nonempty_iff_eq_empty.mp n]
    exact ⟨by simp [Bounded],fun _ => lift.empty⟩
  have lower : 2 * nu H ≤ tau H := by
    by_contra! l
    exact err ⟨le_of_lt l,fun eq => False.elim (l.ne eq)⟩
  have tight : tau H = 2 * nu H := by
    by_contra d
    obtain ⟨t,ht⟩ := ne
    have u := sm _ (erase_ssubset ht)
    have y := single_restore v ht
    have k := nu_mono (erase_subset t H)
    have b := u.1
    unfold Bounded at b
    have q : tau (H.erase t) = 2 * nu (H.erase t) := by omega
    have ext := lift.extend v (erase_subset t H) (u.2 q) q (by omega)
    exact err ⟨ext.2,fun _ => ext.1⟩
  have out : ¬ D H := fun c => err ⟨tight.le,fun _ => c⟩
  have cr : Critical H := by
    intro t ht
    by_contra! l
    have u := sm _ (erase_ssubset ht)
    have k := nu_mono (erase_subset t H)
    have b := u.1
    unfold Bounded at b
    have q : tau (H.erase t) = 2 * nu (H.erase t) := by omega
    exact out (lift.extend v (erase_subset t H) (u.2 q) q (by omega)).1
  refine ⟨H,sub,⟨v,tight,ne,?_⟩,cr,out,sm⟩
  intro K sk drop
  have g := (sm K ⟨sk,fun rev => (not_le.mpr drop) (nu_mono rev)⟩).1
  unfold Bounded at g
  by_contra! low
  exact out (lift.neighbor v cr tight sm ⟨K,sk,by omega,by omega⟩)

theorem threshold_iff (lift : Lifting D) (step : StepDown D) :
    (∀ F, Triangles F → Good D F) ↔
    (∀ F : Finset (Finset V), ¬ TightJump F) := by
  constructor
  · intro goal F hj
    obtain ⟨v,eq,ne,j⟩ := hj
    obtain ⟨K,sk,r,b⟩ := step F v ne ((goal F v).2 eq) eq
    have u := j K sk (by omega)
    omega
  · intro no F v
    by_contra err
    obtain ⟨K,_,j,_⟩ := shrink_bad lift v err
    exact no K j

theorem graph_by_tight_jump [Fintype V] (lift : Lifting D)
    (no : ∀ F : Finset (Finset V), Critical F → ¬ TightJump F)
    (G : SimpleGraph V) : tau (triangles G) ≤ 2 * nu (triangles G) := by
  by_contra bad
  have x : ¬ Good D (triangles G) := fun g => bad g.1
  obtain ⟨F,_,j,c,_⟩ := shrink_bad lift (triangles_valid G) x
  exact no F c j

/-- A separate sufficient condition that needs no structural classification at all. -/
theorem graph_by_strict_jump [Fintype V]
    (no : ∀ F : Finset (Finset V), Triangles F → Critical F →
      tau F = 2 * nu F + 1 → ¬ Jump F)
    (G : SimpleGraph V) : tau (triangles G) ≤ 2 * nu (triangles G) := by
  by_contra fail
  obtain ⟨H,_,m⟩ := strict_minimum (triangles_valid G) fail
  obtain ⟨a,b,c⟩ := strict_profile m
  exact no H m.1 b a c

end Tuza.Family
