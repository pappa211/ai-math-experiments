import Overlap.Paths

/-! Project a long clause across a cut with no old edge crossing.
A closed set grown from one entry has room for at most two more
incidences in total. This handles repeated entries without expansion. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α]
variable {G : SimpleGraph α} {U R S T C : Finset α} {x y z w : α}
variable {L K : Finset (Finset α)}

variable {A H D : Finset α} {wt : α → ℕ}
variable {β : Type*} [DecidableEq β] {B : Finset (Finset β)} {owner : β → α}

def NoCross (G : SimpleGraph α) (U S : Finset α) : Prop :=
  ∀ a ∈ S, ∀ b ∈ U, G.Adj a b → b ∈ S

def ConnectedBound (G : SimpleGraph α) (S : Finset α) : Prop :=
  2 * S.card ≤ (∑ a ∈ S, (neighbors G S a).card) + 2

theorem ConnectedBound.step (c : ConnectedBound G S) (hx : x ∈ S) (ny : y ∉ S)
    (e : G.Adj x y) : ConnectedBound G (insert y S) := by
  have old : (∑ a ∈ S, (neighbors G S a).card) <
      ∑ a ∈ S, (neighbors G (insert y S) a).card := by
    refine sum_lt_sum (fun a _ => card_le_card (neighbor_mono _ _ (subset_insert _ _))) ?_
    refine ⟨x,hx,card_lt_card ⟨neighbor_mono _ _ (subset_insert _ _),?_⟩⟩
    intro h
    exact ny (neighbor_iff.mp (h (neighbor_iff.mpr ⟨mem_insert_self _ _,e⟩))).1
  have new : 0 < (neighbors G (insert y S) y).card :=
    card_pos.mpr ⟨x,neighbor_iff.mpr ⟨mem_insert_of_mem hx,e.symm⟩⟩
  unfold ConnectedBound at c ⊢
  rw [card_insert_of_notMem ny,sum_insert ny]
  omega

theorem grow_cut (G : SimpleGraph α) (hx : x ∈ U) :
    ∃ S ⊆ U, x ∈ S ∧ NoCross G U S ∧ ConnectedBound G S := by
  classical
  let F := U.powerset.filter fun S => x ∈ S ∧ ConnectedBound G S
  have ok : ({x} : Finset α) ∈ F := by
    refine mem_filter.mpr ⟨mem_powerset.mpr (singleton_subset_iff.mpr hx),by simp,?_⟩
    unfold ConnectedBound
    rw [card_singleton]
    omega
  obtain ⟨S,hs,best⟩ := exists_max_image F card ⟨_,ok⟩
  obtain ⟨ss,xs,c⟩ := mem_filter.mp hs
  have sub := mem_powerset.mp ss
  refine ⟨S,sub,xs,?_,c⟩
  intro a ha b hb e
  by_contra n
  have h := best (insert b S) (mem_filter.mpr
    ⟨mem_powerset.mpr (insert_subset hb sub),mem_insert_of_mem xs,c.step ha n e⟩)
  rw [card_insert_of_notMem n] at h
  omega

theorem long_cut {M : Multiset α} (len : 3 ≤ M.card) (inside : ∀ x ∈ M, x ∈ U)
    (room : ∀ x ∈ U, (neighbors G U x).card + M.count x ≤ 2) :
    ∃ x ∈ M, ∃ y ∈ M, x ≠ y ∧ ∃ D, x ∈ D ∧ y ∉ D ∧ NoCross G U D := by
  have nz : M ≠ 0 := Multiset.card_pos.mp (by omega)
  obtain ⟨x,hx⟩ := Multiset.exists_mem_of_ne_zero nz
  obtain ⟨D,sd,xd,cut,c⟩ := grow_cut G (inside _ hx)
  have out : ¬ ∀ y ∈ M, y ∈ D := by
    intro all
    have cap : ∀ a ∈ D, (neighbors G D a).card + M.count a ≤ 2 := by
      intro a ha
      exact (Nat.add_le_add_right (card_le_card (neighbor_mono _ _ sd)) _).trans (room _ (sd ha))
    have h := sum_le_sum cap
    rw [sum_add_distrib,Multiset.sum_count_eq_card all,sum_const,smul_eq_mul] at h
    unfold ConnectedBound at c
    omega
  push Not at out
  obtain ⟨y,hy,ny⟩ := out
  exact ⟨x,hx,y,hy,fun e => ny (e ▸ xd),D,xd,ny,cut⟩

theorem TwoColors.bridge (colors : TwoColors G S) (sub : S ⊆ U)
    (cut : NoCross G U D) (hx : x ∈ D) (hy : y ∉ D) : TwoColors (bond G x y) S := by
  obtain ⟨c,hc⟩ := colors
  suffices good : ∃ d : α → Bool, d x ≠ d y ∧ ∀ a ∈ S, ∀ b ∈ S, G.Adj a b → d a ≠ d b by
    obtain ⟨d,ne,ok⟩ := good
    refine ⟨d,?_⟩
    intro a ha b hb h
    rcases h with e | ⟨n,ax | ay,bx | by'⟩
    · exact ok _ ha _ hb e
    · exact (n (ax.trans bx.symm)).elim
    · rwa [ax,by']
    · rw [ay,bx]
      exact ne.symm
    · exact (n (ay.trans by'.symm)).elim
  by_cases n : c x = c y
  · refine ⟨fun a => if a ∈ D then !c a else c a,by simp [hx,hy,n],?_⟩
    intro a ha b hb e
    have ne := hc _ ha _ hb e
    by_cases ad : a ∈ D
    · have bd := cut _ ad _ (sub hb) e
      simp [ad,bd,ne]
    have bd : b ∉ D := fun h => ad (cut _ h _ (sub ha) e.symm)
    simp [ad,bd,ne]
  exact ⟨c,n,hc⟩

theorem Parity.bridge (p : Parity G A H wt)
    (cut : NoCross G (A ∪ H) D) (hx : x ∈ D) (hy : y ∉ D) :
    Parity (bond G x y) A H wt := fun _ sr tiny =>
  (p _ sr tiny).bridge (union_subset_union Subset.rfl sr) cut hx hy

end Tuza.Overlap
