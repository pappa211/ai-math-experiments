import Overlap.Cuts

/-! The numerical and feasibility conclusion of Lemma 4. J contains
the clauses of length at least three, with actual multiplicity. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α]
variable {G : SimpleGraph α} {U R S T C : Finset α} {x y z w : α}
variable {L K : Finset (Finset α)}

variable {A H D : Finset α} {wt : α → ℕ}
variable {β : Type*} [DecidableEq β] {B : Finset (Finset β)} {owner : β → α}
variable {J : Finset (Multiset α)} {M : Multiset α}

def uses (J : Finset (Multiset α)) (x : α) := ∑ M ∈ J, M.count x

def Hits (J : Finset (Multiset α)) (S : Finset α) : Prop :=
  ∀ M ∈ J, ∃ x ∈ M, x ∉ S

def LongOn (U : Finset α) (J : Finset (Multiset α)) : Prop :=
  ∀ M ∈ J, 3 ≤ M.card ∧ ∀ x ∈ M, x ∈ U

def Capacity (G : SimpleGraph α) (U : Finset α) (J : Finset (Multiset α)) : Prop :=
  ∀ x ∈ U, (neighbors G U x).card + uses J x ≤ 2

theorem uses_erase (h : M ∈ J) (x : α) :
    uses (J.erase M) x + M.count x = uses J x := sum_erase_add J (fun N => N.count x) h

theorem bond_increase (G : SimpleGraph α) (U : Finset α) (x y a : α) :
    (neighbors (bond G x y) U a).card ≤ (neighbors G U a).card + 1 := by
  by_cases ax : a = x
  · subst a
    apply le_trans _ (card_insert_le y _)
    apply card_le_card
    intro b hb
    obtain ⟨hb,e⟩ := neighbor_iff.mp hb
    rcases e with f | ⟨n,_,h⟩
    · exact mem_insert_of_mem (neighbor_iff.mpr ⟨hb,f⟩)
    exact mem_insert.mpr (Or.inl (h.resolve_left n.symm))
  by_cases ay : a = y
  · subst a
    apply le_trans _ (card_insert_le x _)
    apply card_le_card
    intro b hb
    obtain ⟨hb,e⟩ := neighbor_iff.mp hb
    rcases e with f | ⟨n,_,h⟩
    · exact mem_insert_of_mem (neighbor_iff.mpr ⟨hb,f⟩)
    exact mem_insert.mpr (Or.inl (h.resolve_right n.symm))
  rw [neighbor_bond_off ax ay]
  omega

theorem Capacity.project (cap : Capacity G U J) (h : M ∈ J) (hx : x ∈ M) (hy : y ∈ M) :
    Capacity (bond G x y) U (J.erase M) := by
  intro a ha
  have c := cap a ha
  have eq := uses_erase h a
  by_cases inside : a ∈ M
  · have pos := Multiset.count_pos.mpr inside
    have le := bond_increase G U x y a
    omega
  rw [neighbor_bond_off (fun e : a = x => inside (e.symm ▸ hx)) (fun e : a = y => inside (e.symm ▸ hy))]
  omega

theorem project_selection {G : SimpleGraph α} {J : Finset (Multiset α)}
    (sep : Disjoint A H) (par : Parity G A H wt) (slots : SlotData H B owner wt)
    (long : LongOn (A ∪ H) J) (cap : Capacity G (A ∪ H) J) :
    ∃ S ⊆ A ∪ H, Stable G S ∧ Hits J S ∧ (∀ T ∈ B, ∃ t ∈ T, owner t ∉ S) ∧
      6 * A.card + (∑ x ∈ H, wt x) ≤ 12 * S.card := by
  classical
  by_cases eq : J = ∅
  · subst J
    have deg : LowDegree G (A ∪ H) 2 := by
      intro x hx
      exact (Nat.le_add_right _ _).trans (cap _ hx)
    obtain ⟨S,ss,st,res,sz⟩ := path_selection (⟨sep,deg,par,slots⟩ : PathData G A H wt B owner)
    exact ⟨S,ss,st,fun _ h => (notMem_empty _ h).elim,res,sz⟩
  obtain ⟨M,hM⟩ := nonempty_iff_ne_empty.mpr eq
  have room : ∀ x ∈ A ∪ H, (neighbors G (A ∪ H) x).card + M.count x ≤ 2 := by
    intro x hx
    have c := cap _ hx
    have eq' := uses_erase hM x
    omega
  obtain ⟨x,hx,y,hy,ne,D,xd,ny,cut⟩ := long_cut (long _ hM).1 (long _ hM).2 room
  have long' : LongOn (A ∪ H) (J.erase M) := fun _ h => long _ (mem_erase.mp h).2
  obtain ⟨S,ss,st,hits,res,sz⟩ :=
    project_selection sep (par.bridge cut xd ny) slots long' (cap.project hM hx hy)
  refine ⟨S,ss,st.unbond,?_,res,sz⟩
  intro N hn
  by_cases nm : N = M
  · subst N
    by_cases xs : x ∈ S
    · exact ⟨y,hy,fun ys => st x xs y ys (Or.inr ⟨ne,Or.inl rfl,Or.inr rfl⟩)⟩
    exact ⟨x,hx,xs⟩
  exact hits _ (mem_erase.mpr ⟨nm,hn⟩)
termination_by J.card
decreasing_by exact card_erase_lt_of_mem hM

end Tuza.Overlap
