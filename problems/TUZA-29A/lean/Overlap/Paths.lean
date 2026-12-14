import Overlap.JoinGraph

/-! Weighted rounding from the two-color test. Eliminate spokes one at a
time or in adjacent pairs. This proof also allows shared terminals, missing
attachments, doubled edges after simplifying, and isolated spokes. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α]
variable {G : SimpleGraph α} {U R S T C : Finset α} {x y z w : α}
variable {L K : Finset (Finset α)}

variable {A H D : Finset α} {wt : α → ℕ}
variable {β : Type*} [DecidableEq β] {B : Finset (Finset β)} {owner : β → α}

theorem joined_lift (p : PathData G A H wt B owner) (st : Stable G A)
    (hx : x ∈ A) (hy : y ∈ H) (hz : z ∈ H) (ne : y ≠ z) (eq : neighbors G H x = {y,z})
    (over : 6 < wt y + wt z) (free : ¬ G.Adj y z)
    (small : Picks (joinGraph G x y z) (A.erase x) (joinTerm H x y z)
      (joinCost wt x y z) B (joinOwner owner x y z)) :
    Picks G A H wt B owner := by
  obtain ⟨S,ss,s,res,le⟩ := small
  have sub : S ⊆ A ∪ H := ss.trans (joined_sub hx)
  obtain ⟨ny,nz,isol⟩ := joined_free p.sep st hx hy hz eq
  have yn : y ∉ S := fun h => ny (ss h)
  have zn : z ∉ S := fun h => nz (ss h)
  have lower : 6 * A.card + (∑ t ∈ H, wt t) ≤ 12 * (S.card + 1) := by
    have cost := joined_sum wt (disjoint_left.mp p.sep hx) hy hz ne over
    have count := card_erase_add_one hx
    omega
  have stable : Stable G S := fun a ha b hb e => s a ha b hb (Or.inl e)
  by_cases picked : x ∈ S
  · have rem : Stable G (S.erase x) :=
      fun a ha b hb => stable _ (mem_erase.mp ha).2 _ (mem_erase.mp hb).2
    have both : Stable G (insert y (insert z (S.erase x))) := by
      have zfree : ∀ t ∈ S.erase x, ¬ G.Adj z t := by
        intro t ht e
        obtain ⟨n,h⟩ := mem_erase.mp ht
        exact s x picked t h (Or.inr ⟨n.symm,Or.inl ⟨rfl,Or.inr e⟩⟩)
      apply (rem.extend zfree).extend
      intro t ht e
      rcases mem_insert.mp ht with rfl | ht
      · exact free e
      obtain ⟨n,h⟩ := mem_erase.mp ht
      exact s x picked t h (Or.inr ⟨n.symm,Or.inl ⟨rfl,Or.inl e⟩⟩)
    refine ⟨_,insert_subset (mem_union_right _ hy) (insert_subset (mem_union_right _ hz)
      ((erase_subset x _).trans sub)),both,?_,?_⟩
    · intro T hT
      obtain ⟨t,ht,miss⟩ := res _ hT
      refine ⟨t,ht,?_⟩
      intro h
      apply miss
      unfold joinOwner
      split
      · exact picked
      rename_i n
      rw [mem_insert,mem_insert,mem_erase] at h
      tauto
    have n₁ : z ∉ S.erase x := fun h => zn (mem_erase.mp h).2
    have n₂ : y ∉ insert z (S.erase x) := fun h =>
      (mem_insert.mp h).elim ne (fun hh => yn (mem_erase.mp hh).2)
    rw [card_insert_of_notMem n₂,card_insert_of_notMem n₁,card_erase_add_one picked]
    exact lower
  refine ⟨insert x S,insert_subset (mem_union_left _ hx) sub,
    stable.extend (fun _ h => isol _ (ss h)),?_,by rwa [card_insert_of_notMem picked]⟩
  intro T hT
  obtain ⟨t,ht,miss⟩ := res _ hT
  have ins := p.slots.inside t (mem_biUnion.mpr ⟨_,hT,ht⟩)
  refine ⟨t,ht,?_⟩
  intro h
  rcases mem_insert.mp h with k | k
  · exact disjoint_right.mp p.sep ins (k.symm ▸ hx)
  by_cases u : owner t = y ∨ owner t = z
  · rcases u with r | r
    · exact yn (r ▸ k)
    exact zn (r ▸ k)
  exact miss (by simpa only [joinOwner,if_neg u] using k)

/-- Lemma 3 in the parity formulation. Parallel conflicts have one
independence condition, so the underlying simple graph is sufficient. -/
theorem path_selection {G : SimpleGraph α} {A H : Finset α} {wt : α → ℕ}
    {B : Finset (Finset β)} {owner : β → α} (p : PathData G A H wt B owner) : Picks G A H wt B owner := by
  classical
  by_cases st : Stable G A
  · by_cases empty : A = ∅
    · subst A
      have deg := p.deg
      rw [empty_union] at deg
      simpa [Picks] using slot_selection p.slots deg
    obtain ⟨x,hx⟩ := nonempty_iff_ne_empty.mpr empty
    by_cases cheap : (∑ t ∈ neighbors G H x, wt t) ≤ 6
    · have ss : ({x} : Finset α) ⊆ A := singleton_subset_iff.mpr hx
      apply retire_lift p st ss (neighbor_sub G H x)
      · intro t ht
        rw [mem_singleton.mp ht]
      · simpa using cheap
      exact path_selection (p.retire {x} (neighbors G H x))
    obtain ⟨y,z,hy,hz,ne,eq,cost,free⟩ := costly_pair p hx (Nat.lt_of_not_ge cheap)
    exact joined_lift p st hx hy hz ne eq cost free
      (path_selection (p.joined st hx hy hz ne eq cost))
  unfold Stable at st
  push Not at st
  obtain ⟨x,hx,y,hy,e⟩ := st
  exact splice_lift p hx hy e (path_selection (p.splice_pair hx hy e))
termination_by A.card
decreasing_by
  · have h := card_sdiff_add_card_eq_card ss
    rw [card_singleton] at h
    omega
  · exact card_erase_lt_of_mem hx
  · have h := card_sdiff_add_card_eq_card (insert_subset hx (singleton_subset_iff.mpr hy))
    rw [card_pair e.ne] at h
    omega

end Tuza.Overlap
