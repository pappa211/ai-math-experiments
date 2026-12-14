import Overlap.Scene

namespace Tuza.Overlap
open Finset Tuza.Campaign
set_option linter.unusedSectionVars false
universe u
variable {V : Type u} [DecidableEq V]
variable {F P Q : Finset (Finset V)} {s t e f g : Finset V}
variable [Fintype V] {G : SimpleGraph V}
variable {I J W Z X b c a k : Finset V} {D R M : Finset (Finset V)}
variable {x y z d d' : V}

variable {A B C U T Y L : Finset V} {S H N : Finset (Finset V)}

namespace Contract

variable (m : Contract G P)

def Drop (G : SimpleGraph V) (P D R : Finset (Finset V)) (U : Finset V) :=
  U ∈ blocks G ∧ blockLevel G (changed P D R) U < blockLevel G P U

def Debit (G : SimpleGraph V) (P D R N : Finset (Finset V)) :=
  ∀ U, Drop G P D R U → ∃ e ∈ N, e ∈ graphEdges G U

theorem incoming : taken G (changed P D R) U \ taken G P U ⊆ taken G R U := by
  intro e he
  obtain ⟨h,n⟩ := mem_sdiff.mp he
  obtain ⟨eu,ep⟩ := mem_inter.mp h
  obtain ⟨t,ht,et⟩ := support_iff.mp ep
  rcases mem_union.mp ht with r | s
  · exact mem_inter.mpr ⟨eu,support_iff.mpr ⟨t,r,et⟩⟩
  exact (n (mem_inter.mpr ⟨eu,support_iff.mpr ⟨t,(mem_sdiff.mp s).1,et⟩⟩)).elim

theorem trouble (q : Batch m.rows P D R) (h : Drop G P D R U) :
    (∃ t ∈ R, ∃ e ∈ m.danger t, e ∈ graphEdges G U) ∨
      (Single G U ∧ ¬ Star (taken G R U)) := by
  have pk : Packing (exposedRows G) (changed P D R) :=
    ((q.liftA m.scene).realize ext_sz m.peak.pk).1
  rcases ((m.rules _ h.1).losses _ pk h.2).2 with alarm | ⟨s,no⟩
  · obtain ⟨e,he,alt⟩ := not_disjoint_iff.mp alarm
    obtain ⟨eu,ep⟩ := mem_inter.mp (incoming he)
    obtain ⟨t,ht,et⟩ := support_iff.mp ep
    have miss := disjoint_left.mp (m.info (q.pack.1 ht)).2.2 et
    have risk := (mem_union.mp alt).resolve_left (fun he => miss (mem_biUnion.mpr ⟨_,h.1,he⟩))
    have n : blockLevel G P U ≠ 0 := (Nat.zero_lt_of_lt h.2).ne'
    have a : e ∈ m.alerts := mem_biUnion.mpr ⟨_,h.1,by simpa [n] using risk⟩
    exact Or.inl ⟨t,ht,e,mem_inter.mpr ⟨et,a⟩,eu⟩
  exact Or.inr ⟨s,fun st => no (st.sub incoming)⟩

theorem book (q : Batch m.rows P D R)
    (record : ∀ t ∈ R, m.danger t ⊆ N)
    (star : ∀ U, Drop G P D R U → Single G U → Star (taken G R U)) : Debit G P D R N := by
  intro U h
  rcases m.trouble q h with ⟨t,ht,e,et,eu⟩ | ⟨s,no⟩
  · exact ⟨e,record _ ht et,eu⟩
  exact (no (star _ h s)).elim

theorem balance (q : Batch m.rows P D R) (cost : Debit G P D R N)
    (sub : H ⊆ blocks G) (gain : ∀ U ∈ H, blockLevel G P U < blockLevel G (changed P D R) U) :
    rankScore G P + H.card ≤ rankScore G (changed P D R) + N.card := by
  classical
  let losses := (blocks G).filter (Drop G P D R)
  have get : ∀ U ∈ losses, ∃ e ∈ N, e ∈ graphEdges G U :=
    fun _ h => cost _ (mem_filter.mp h).2
  have le : losses.card ≤ N.card := by
    have existsF : ∀ U, ∃ e, U ∈ losses → e ∈ N ∧ e ∈ graphEdges G U := by
      intro U
      by_cases hu : U ∈ losses
      · obtain ⟨e,he,eu⟩ := get _ hu
        exact ⟨e,fun _ => ⟨he,eu⟩⟩
      exact ⟨∅,fun h => (hu h).elim⟩
    choose f hf using existsF
    apply card_le_card_of_injOn f (fun _ h => (hf _ h).1)
    intro U hu T ht eq
    exact tag_unique m.peak.cap (mem_filter.mp hu).1 (mem_filter.mp ht).1 (hf _ hu).2
      (eq.symm ▸ (hf _ ht).2)
  apply le_trans _ (Nat.add_le_add_left le (rankScore G (changed P D R)))
  apply ranks_compare sub
  intro U hu
  by_cases hh : U ∈ H
  · have lt := gain U hh
    rw [if_pos hh]
    omega
  rw [if_neg hh]
  by_cases d : blockLevel G (changed P D R) U < blockLevel G P U
  · have mem : U ∈ losses := mem_filter.mpr ⟨hu,hu,d⟩
    rw [if_pos mem,add_zero]
    exact ((m.rules _ hu).losses (changed P D R)
      ((q.liftA m.scene).realize ext_sz m.peak.pk).1 d).1
  omega

theorem balance0 (q : Batch m.rows P D R) (cost : Debit G P D R N) :
    rankScore G P ≤ rankScore G (changed P D R) + N.card := by
  simpa using m.balance q cost (empty_subset _) (by simp)

theorem balance1 (q : Batch m.rows P D R) (cost : Debit G P D R N)
    (hu : U ∈ blocks G) (gain : blockLevel G P U < blockLevel G (changed P D R) U) :
    rankScore G P + 1 ≤ rankScore G (changed P D R) + N.card := by
  simpa only [card_singleton] using m.balance q cost (singleton_subset_iff.mpr hu) (by simpa using gain)

theorem improve (q : Batch m.rows P D R) (cost : Debit G P D R N)
    (hd : D ⊆ P) (more : D.card < R.card) : 2 ≤ N.card := by
  have le := m.balance0 q cost
  by_contra! lt
  exact (not_le_of_gt more) (m.peak.test (q.liftA m.scene) hd (by omega)).1

theorem recover (q : Batch m.rows P D R) (cost : Debit G P D R N)
    (hd : D ⊆ P) (more : D.card < R.card) (hu : U ∈ blocks G)
    (gain : blockLevel G P U < blockLevel G (changed P D R) U) : 3 ≤ N.card := by
  have le := m.balance1 q cost hu gain
  by_contra! lt
  exact (not_le_of_gt more) (m.peak.test (q.liftA m.scene) hd (by omega)).1

end Contract

end Tuza.Overlap
