import Overlap.Restore

/-! A single common-label payment suffices even when two disjoint
two-base choices are selected. Avoid all nominated spokes at once. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α] {s : Scheme α}
variable {V C S N L D H A : Finset (Finset α)} {x y z t r : Finset α}
variable {W : Finset α → ℕ} {F : Finset α → Finset α}
variable {a b c d k j : α} {E P : Finset α}
variable {w : ℕ} {U R Y : Finset (Finset α)} {K : Finset α}

def CycleCost (C N : Finset (Finset α)) (W : Finset α → ℕ) (w : ℕ) :=
  (∑ x ∈ C, W x) + 6 ≤ 6 * C.card + N.card * w

theorem mode_none (o : OddCore (binaryGraph s) C) (tiny : Tiny W (endsOf C W))
    (cost : CycleCost C N W w) (d : α) :
    ∃ L K, Mode s C N d W w ∅ L K := by
  have size : (endsOf C W).card ≤ 2 * 1 := by
    rcases tiny with h | ⟨h,_⟩ <;> omega
  obtain ⟨L,sub,st,sep,le⟩ := o.avoid (filter_subset _ _) (by decide : 0 < 1) size
  refine ⟨L,∅,sub,st,?_,?_,?_,?_⟩
  · simp [touched]
  · intro _ x hx
    by_contra n
    exact disjoint_right.mp sep hx (mem_filter.mpr ⟨sub hx,n⟩)
  · exact fun h => (Finset.not_nonempty_empty h).elim
  unfold CycleCost at cost
  simp only [card_empty]
  omega

theorem touched_count (a : Apart N) (un : U ⊆ N) (two : ∀ x ∈ N, x.card = 2) :
    (touched U).card = 2 * U.card := by
  have d : (↑U : Set (Finset α)).PairwiseDisjoint id :=
    fun _ h _ k => a _ (un h) _ (un k)
  have eq : ∀ x ∈ U, (id x).card = 2 := fun _ h => two _ (un h)
  rw [touched,card_biUnion d,sum_congr rfl eq,sum_const,smul_eq_mul,mul_comm]

theorem PlanB.block_list (p : PlanB s C N d F w) (v : s.Valid) (un : U ⊆ N) :
    ∃ D ⊆ C, D.card ≤ (touched U).card ∧
      ∀ b ∈ touched U, ∀ a, s.mark b a d → ({a} : Finset α) ∈ D := by
  have find : ∀ b ∈ touched U, ∃ x ∈ C, ∀ a, s.mark b a d → x = {a} := by
    intro b hb
    obtain ⟨a,h,ac⟩ := p.current b (touched_sub un hb)
    exact ⟨{a},ac,fun k g => congrArg (fun i => ({i} : Finset α)) (v.unique _ _ _ _ _ h g).1⟩
  choose! f hf using find
  refine ⟨(touched U).image f,?_,card_image_le,?_⟩
  · intro y hy
    obtain ⟨b,hb,rfl⟩ := mem_image.mp hy
    exact (hf _ hb).1
  intro b hb a m
  exact mem_image.mpr ⟨b,hb,(hf _ hb).2 _ m⟩

theorem PlanB.pair_modes (p : PlanB s C N d F w) (v : s.Valid)
    (o : OddCore (binaryGraph s) C) (tiny : Tiny W (endsOf C W))
    (cost : CycleCost C N W w) (two : ∀ x ∈ N, x.card = 2)
    (many : 2 ≤ N.card → ∀ x ∈ C, W x = 6) :
    Modes s C N d W w := by
  intro U un
  by_cases empty : U = ∅
  · subst U
    exact mode_none o tiny cost d
  have pos := card_pos.mpr (nonempty_iff_ne_empty.mpr empty)
  have size := touched_count p.apart un two
  obtain ⟨D,sc,cap,blocks⟩ := p.block_list v un
  obtain ⟨L,sub,st,sep,le⟩ := o.avoid sc pos (cap.trans size.le)
  refine ⟨L,{d},sub,st,?_,?_,fun _ => Or.inl (mem_singleton_self _),?_⟩
  · exact fun b hb a m => disjoint_left.mp sep (blocks b hb a m)
  · intro n x hx
    have lt := card_lt_card (show U ⊂ N from ⟨un,fun sub' => n (Subset.antisymm un sub')⟩)
    exact many (by omega) _ (sub hx)
  rw [card_singleton]
  unfold CycleCost at cost
  omega

end Tuza.Overlap
