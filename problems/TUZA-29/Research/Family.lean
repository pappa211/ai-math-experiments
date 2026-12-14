import Research.Base

/-! Arbitrary finite families. Only their members have size three.
`outside F A` removes all members using any pair in A.
`F.erase T` instead removes just the specified member. -/
namespace Tuza.Family
open Finset
set_option linter.unusedSectionVars false
variable {V : Type*} [DecidableEq V]
variable {F K A B : Finset (Finset V)} {T e : Finset V}

def Bounded (F : Finset (Finset V)) : Prop := tau F ≤ 2 * nu F
def Critical (F : Finset (Finset V)) : Prop := ∀ t ∈ F, tau (F.erase t) < tau F

/-- Every loss of packing rank costs at least three in the best subfamily. -/
def Jump (F : Finset (Finset V)) : Prop :=
  F.Nonempty ∧ ∀ K ⊆ F, nu K < nu F → tau K + 3 ≤ tau F

def TightJump (F : Finset (Finset V)) : Prop :=
  Triangles F ∧ tau F = 2 * nu F ∧ Jump F

def StrictMin (F : Finset (Finset V)) : Prop :=
  Triangles F ∧ 2 * nu F < tau F ∧ ∀ K ⊂ F, Bounded K

noncomputable def outside (F A : Finset (Finset V)) : Finset (Finset V) := by
  classical
  exact F.filter (fun u => Disjoint (edges u) A)

@[simp] theorem mem_outside : T ∈ outside F A ↔ T ∈ F ∧ Disjoint (edges T) A := by
  classical
  exact mem_filter

theorem outside_sub (F A : Finset (Finset V)) : outside F A ⊆ F :=
  fun _ h => (mem_outside.mp h).1

theorem old_plus (hc : Covers (outside F A) B) : Covers F (B ∪ A) := by
  intro t ht
  by_cases d : Disjoint (edges t) A
  · obtain ⟨p,hp,he⟩ := hc t (mem_outside.mpr ⟨ht,d⟩)
    exact ⟨p,mem_union_left _ hp,he⟩
  obtain ⟨p,he,hp⟩ := not_disjoint_iff.mp d
  exact ⟨p,mem_union_right _ hp,he⟩

theorem pay (f : Triangles F) (A : Finset (Finset V)) :
    tau F ≤ tau (outside F A) + A.card := by
  obtain ⟨C,h,e⟩ := exists_min_cover (triangles_mono (outside_sub F A) f)
  exact (tau_le_card (old_plus h)).trans ((card_union_le ..).trans (by rw [e]))

theorem append_member (f : Triangles F) (ht : T ∈ F) :
    1 + nu (outside F (edges T)) ≤ nu F := by
  have x := nu_union_lower f (packing_singleton ht) (K := outside F (edges T))
    (by
      intro s hs u hu
      rw [mem_singleton.mp hs]
      exact (mem_outside.mp hu).2.symm)
  simpa only [card_singleton, union_eq_left.mpr (outside_sub ..)] using x

theorem drop_at_most_three (f : Triangles F) (ht : T ∈ F) :
    nu (outside F (edges T)) < nu F ∧ tau F ≤ tau (outside F (edges T)) + 3 := by
  have a := append_member f ht
  have b := pay f (edges T)
  have n : (edges T).card = 3 := by simp [edges,f T ht]
  omega

theorem single_restore (f : Triangles F) (ht : T ∈ F) :
    tau F ≤ tau (F.erase T) + 1 := by
  obtain ⟨C,h,e⟩ := exists_min_cover (triangles_mono (erase_subset T F) f)
  obtain ⟨p,hp⟩ := edges_nonempty (s := T) (by rw [f T ht]; decide)
  have cov : Covers F (insert p C) := by
    intro u hu
    by_cases eq : u = T
    · exact ⟨p,mem_insert_self ..,eq.symm ▸ hp⟩
    obtain ⟨q,hq,hqu⟩ := h u (mem_erase.mpr ⟨eq,hu⟩)
    exact ⟨q,mem_insert_of_mem hq,hqu⟩
  have d := tau_le_card cov
  have c := card_insert_le p C
  omega

theorem least (p : Finset (Finset V) → Prop) (h : p F) :
    ∃ K ⊆ F, p K ∧ ∀ L ⊂ K, ¬ p L := by
  classical
  let q (n : ℕ) := ∃ K ⊆ F, p K ∧ K.card = n
  have ex : ∃ n, q n := ⟨_, F, Subset.rfl, h, rfl⟩
  obtain ⟨K,sub,hp,e⟩ := Nat.find_spec ex
  refine ⟨K,sub,hp,fun L l hl => ?_⟩
  have low := Nat.find_min' ex (show q L.card from ⟨L,l.1.trans sub,hl,rfl⟩)
  have small := card_lt_card l
  omega

theorem strict_minimum (f : Triangles F) (bad : ¬ Bounded F) :
    ∃ H ⊆ F, StrictMin H := by
  obtain ⟨H,sub,h,sm⟩ := least (fun H => ¬ Bounded H) bad
  exact ⟨H,sub,triangles_mono sub f,lt_of_not_ge h,
    fun K hk => Classical.byContradiction (sm K hk)⟩

theorem strict_profile (m : StrictMin F) :
    tau F = 2 * nu F + 1 ∧ Critical F ∧ Jump F := by
  obtain ⟨f,bad,sm⟩ := m
  have ne : F.Nonempty := by
    by_contra g
    simp [not_nonempty_iff_eq_empty.mp g] at bad
  obtain ⟨t,ht⟩ := ne
  have a := single_restore f ht
  have b := sm _ (erase_ssubset ht)
  have c := nu_mono (erase_subset t F)
  unfold Bounded at b
  refine ⟨by omega,?_,⟨⟨t,ht⟩,?_⟩⟩
  · intro u hu
    have d := sm _ (erase_ssubset hu)
    have e := nu_mono (erase_subset u F)
    unfold Bounded at d
    omega
  · intro K sub lt
    have d := sm K ⟨sub,fun rev => (not_le.mpr lt) (nu_mono rev)⟩
    unfold Bounded at d
    omega

theorem strict_residual (m : StrictMin F) (ht : T ∈ F) :
    let R := outside F (edges T)
    nu R + 1 = nu F ∧ tau R = 2 * nu R := by
  have a := drop_at_most_three m.1 ht
  have d := m.2.2 _ ⟨outside_sub F (edges T),fun rev => (not_le.mpr a.1) (nu_mono rev)⟩
  have b := m.2.1
  unfold Bounded at d
  dsimp only
  omega

theorem jump_avoid_two (f : Triangles F) (j : Jump F)
    (A : Finset (Finset V)) (a : A.card ≤ 2) :
    ∃ P, Packing F P ∧ P.card = nu F ∧ Disjoint (support P) A := by
  have upper := nu_mono (outside_sub F A)
  have eq : nu (outside F A) = nu F := by
    by_contra ne
    have lo := j.2 _ (outside_sub F A) (by omega)
    have k := pay f A
    omega
  obtain ⟨P,hp,sz⟩ := exists_max_packing (outside F A)
  refine ⟨P,packing_mono (outside_sub F A) hp,sz.trans eq,disjoint_left.mpr ?_⟩
  intro e he ha
  obtain ⟨u,hu,hue⟩ := mem_biUnion.mp he
  exact disjoint_left.mp (mem_outside.mp (hp.1 hu)).2 hue ha

theorem jump_buy (f : Triangles F) (j : Jump F) (A : Finset (Finset V))
    (a : A.card ≤ 3) (drop : nu (outside F A) < nu F) :
    tau (outside F A) + 3 = tau F ∧
      ∃ C, Covers F C ∧ C.card = tau F ∧ A ⊆ C := by
  have lo := j.2 _ (outside_sub F A) drop
  have y := pay f A
  obtain ⟨C,hc,sz⟩ := exists_min_cover (triangles_mono (outside_sub F A) f)
  have upper := card_union_le C A
  have lower := tau_le_card (old_plus hc)
  exact ⟨by omega,C ∪ A,old_plus hc,by omega,subset_union_right⟩

theorem jump_all_sides (f : Triangles F) (j : Jump F) (ht : T ∈ F) :
    ∃ C, Covers F C ∧ C.card = tau F ∧ edges T ⊆ C := by
  have n : (edges T).card = 3 := by simp [edges,f T ht]
  exact (jump_buy f j (edges T) n.le (drop_at_most_three f ht).1).2

theorem tight_jump_residual (h : TightJump F) (good : ∀ K ⊆ F, Bounded K)
    (ht : T ∈ F) :
    let R := outside F (edges T)
    nu R + 1 = nu F ∧ tau R + 1 = 2 * nu R := by
  have a := drop_at_most_three h.1 ht
  have y := h.2.2.2 _ (outside_sub ..) a.1
  have b := h.2.1
  have g := good _ (outside_sub F (edges T))
  unfold Bounded at g
  dsimp only
  omega

end Tuza.Family
