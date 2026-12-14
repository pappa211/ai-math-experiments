import Overlap.Retire

/-! An expensive singleton spoke becomes a two-terminal item. Its two
ends carry all the slots. If either end contributed a pair slot the new
target is one. The item uses the name of the retired spoke. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α]
variable {G : SimpleGraph α} {U R S T C : Finset α} {x y z w : α}
variable {L K : Finset (Finset α)}

variable {A H D : Finset α} {wt : α → ℕ}
variable {β : Type*} [DecidableEq β] {B : Finset (Finset β)} {owner : β → α}

def joinTerm (H : Finset α) (x y z : α) := insert x (H \ {y,z})

def joinCost (wt : α → ℕ) (x y z a : α) : ℕ :=
  if a = x then wt y + wt z - 6 else wt a

def joinOwner (owner : β → α) (x y z : α) (t : β) :=
  if owner t = y ∨ owner t = z then x else owner t

theorem join_load (s : SlotData H B owner wt) (nx : x ∉ H) (ne : y ≠ z)
    {E : Finset β} (es : E ⊆ touched B) :
    loadAt (joinOwner owner x y z) E x = loadAt owner E y + loadAt owner E z := by
  have eq : (E.filter fun t => joinOwner owner x y z t = x) =
      (E.filter fun t => owner t = y) ∪ (E.filter fun t => owner t = z) := by
    ext t
    simp only [mem_union,mem_filter]
    unfold joinOwner
    by_cases he : t ∈ E
    · have n : owner t ≠ x := fun e => nx (e ▸ s.inside _ (es he))
      by_cases h : owner t = y ∨ owner t = z
      · rw [if_pos h]
        tauto
      rw [if_neg h]
      tauto
    simp [he]
  have d : Disjoint (E.filter fun t => owner t = y) (E.filter fun t => owner t = z) :=
    disjoint_left.mpr fun _ h k => ne ((mem_filter.mp h).2.symm.trans (mem_filter.mp k).2)
  unfold loadAt
  rw [eq,card_union_of_disjoint d]

theorem join_unchanged (owner : β → α) (E : Finset β) (nx : w ≠ x) (ny : w ≠ y) (nz : w ≠ z) :
    loadAt (joinOwner owner x y z) E w = loadAt owner E w := by
  unfold loadAt
  congr 1
  ext t
  simp only [mem_filter]
  unfold joinOwner
  split
  · rename_i h
    rcases h with h | h
    · simp [h,nx.symm,ny.symm]
    simp [h,nx.symm,nz.symm]
  rfl

theorem SlotData.joined (s : SlotData H B owner wt) (nx : x ∉ H)
    (hy : y ∈ H) (hz : z ∈ H) (ne : y ≠ z) (over : 6 < wt y + wt z) :
    SlotData (joinTerm H x y z) B (joinOwner owner x y z) (joinCost wt x y z) := by
  refine ⟨s.distinct,s.sizes,?_,?_⟩
  · intro t ht
    unfold joinTerm joinOwner
    split
    · exact mem_insert_self _ _
    rename_i n
    exact mem_insert_of_mem (mem_sdiff.mpr ⟨s.inside t ht,by simpa using n⟩)
  intro w hw
  rcases mem_insert.mp hw with eq | hw
  · subst w
    rw [join_load s nx ne Subset.rfl,join_load s nx ne paired_subset]
    have a := s.valid y hy
    have b := s.valid z hz
    simp only [joinCost,if_true]
    unfold Profile at a b ⊢
    omega
  obtain ⟨h,n⟩ := mem_sdiff.mp hw
  have nx' : w ≠ x := fun e => nx (e ▸ h)
  simp only [mem_insert,mem_singleton,not_or] at n
  rw [join_unchanged _ _ nx' n.1 n.2,join_unchanged _ _ nx' n.1 n.2]
  simpa only [joinCost,if_neg nx'] using s.valid w h

theorem joined_sum (wt : α → ℕ) (nx : x ∉ H) (hy : y ∈ H) (hz : z ∈ H)
    (ne : y ≠ z) (over : 6 < wt y + wt z) :
    (∑ t ∈ joinTerm H x y z, joinCost wt x y z t) + 6 = ∑ t ∈ H, wt t := by
  have nx' : x ∉ H \ {y,z} := fun h => nx (mem_sdiff.mp h).1
  have eq : ∀ t ∈ H \ {y,z}, joinCost wt x y z t = wt t := by
    intro t h
    unfold joinCost
    exact if_neg (show t ≠ x from fun e => nx' (e ▸ h))
  have cost := sum_sdiff (insert_subset hy (singleton_subset_iff.mpr hz)) (f := wt)
  rw [sum_pair ne] at cost
  rw [joinTerm,sum_insert nx',sum_congr rfl eq]
  simp only [joinCost,if_true]
  rw [Nat.add_right_comm,Nat.sub_add_cancel over.le,add_comm,cost]

theorem costly_pair (p : PathData G A H wt B owner) (hx : x ∈ A)
    (cost : 6 < ∑ t ∈ neighbors G H x, wt t) :
    ∃ y z, y ∈ H ∧ z ∈ H ∧ y ≠ z ∧ neighbors G H x = {y,z} ∧
      6 < wt y + wt z ∧ ¬ G.Adj y z := by
  have le := p.cheap (neighbor_sub G H x)
  have bound := p.small_neighbors hx
  obtain ⟨y,z,ne,eq⟩ := card_eq_two.mp (show (neighbors G H x).card = 2 by omega)
  have yy := neighbor_iff.mp (show y ∈ neighbors G H x by rw [eq]; simp)
  have zz := neighbor_iff.mp (show z ∈ neighbors G H x by rw [eq]; simp)
  rw [eq,sum_pair ne] at cost
  have ay := p.top yy.1
  have az := p.top zz.1
  exact ⟨y,z,yy.1,zz.1,ne,eq,cost,p.par.between hx yy.1 zz.1 (by omega) (by omega) yy.2 zz.2⟩

end Tuza.Overlap
