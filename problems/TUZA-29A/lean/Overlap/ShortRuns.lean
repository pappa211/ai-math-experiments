import Overlap.RequestReturn

/-! A short spoke run prevents an odd core with only original variables
and at most one terminal. This test is made before every projection. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α]
variable {G : SimpleGraph α} {U R S T C : Finset α} {x y z w : α}
variable {L K : Finset (Finset α)}

variable {A H D : Finset α} {wt : α → ℕ}
variable {β : Type*} [DecidableEq β] {B : Finset (Finset β)} {owner : β → α}

theorem OddCore.other (o : OddCore G C) (hy : y ∈ C) (x : α) :
    ∃ z ∈ C, G.Adj y z ∧ z ≠ x := by
  obtain ⟨z,h,n⟩ := exists_mem_notMem_of_card_lt_card
    (s := ({x} : Finset α)) (t := neighbors G C y) (by rw [o.full hy,card_singleton]; decide)
  obtain ⟨h,e⟩ := neighbor_iff.mp h
  exact ⟨z,h,e,fun eq => n (mem_singleton.mpr eq)⟩

theorem OddCore.only (o : OddCore G C) (hx : x ∈ C) (hy : y ∈ C) (hz : z ∈ C)
    (e : G.Adj x y) (f : G.Adj x z) (n : y ≠ z) (hw : w ∈ C) (g : G.Adj x w) :
    w = y ∨ w = z := by
  have eq : ({y,z} : Finset α) = neighbors G C x :=
    eq_of_subset_of_card_le (insert_subset (neighbor_iff.mpr ⟨hy,e⟩)
      (singleton_subset_iff.mpr (neighbor_iff.mpr ⟨hz,f⟩))) (by rw [o.full hx,card_pair n])
  have mem : w ∈ ({y,z} : Finset α) := by rw [eq]; exact neighbor_iff.mpr ⟨hw,g⟩
  simpa using mem

theorem OddCore.noSquare (o : OddCore G C) (big : 5 ≤ C.card)
    (hx : x ∈ C) (hy : y ∈ C) (hz : z ∈ C) (hw : w ∈ C)
    (e : G.Adj x y) (f : G.Adj y z) (g : G.Adj z w) (h : G.Adj w x)
    (xz : x ≠ z) (yw : y ≠ w) : False := by
  let B : Finset α := {x,y,z,w}
  have step : ∀ a ∈ C, a ∈ B → ∀ b ∈ C, G.Adj a b → b ∈ B := by
    intro a _ ha b hb i
    simp only [B,mem_insert,mem_singleton] at ha ⊢
    rcases ha with rfl | rfl | rfl | rfl
    · have k := o.only hx hy hw e h.symm yw hb i
      tauto
    · have k := o.only hy hx hz e.symm f xz hb i
      tauto
    · have k := o.only hz hy hw f.symm g yw hb i
      tauto
    · have k := o.only hw hx hz h g.symm xz hb i
      tauto
  have sub : C ⊆ B := fun b hb => o.spread hx (mem_insert_self _ _) step b hb
  have small : B.card ≤ 4 := by
    exact (card_insert_le _ _).trans (Nat.add_le_add_right
      ((card_insert_le _ _).trans (Nat.add_le_add_right ((card_insert_le _ _).trans (by simp)) 1)) 1)
  exact (show ¬ 5 ≤ 4 by decide) (big.trans ((card_le_card sub).trans small))

theorem OddCore.noTri (o : OddCore G C) (big : 5 ≤ C.card) (hx : x ∈ C) (hy : y ∈ C)
    (hz : z ∈ C) (e : G.Adj x y) (f : G.Adj y z) (g : G.Adj x z) : False := by
  have sub : ({x,y,z} : Finset α) ⊆ C := insert_subset hx (insert_subset hy (singleton_subset_iff.mpr hz))
  have ne : ({x,y,z} : Finset α) ≠ C := by
    intro eq
    have sz := card_insert_le x ({y,z} : Finset α)
    rw [eq,card_pair f.ne] at sz
    omega
  exact (o.small _ sub ne).noTriangle (by simp) (by simp) (by simp) e f g

theorem OddCore.run (o : OddCore G C) (big : 5 ≤ C.card) (hx : x ∈ C) :
    ∃ a ∈ C.erase x, ∃ b ∈ C.erase x, ∃ c ∈ C.erase x, ∃ d ∈ C.erase x,
    G.Adj a b ∧ G.Adj b c ∧ G.Adj c d ∧ a ≠ c ∧ b ≠ d ∧ a ≠ d := by
  obtain ⟨a,ha,e,ax⟩ := o.other hx x
  obtain ⟨b,hb,f,bx⟩ := o.other ha x
  obtain ⟨c,hc,g,ca⟩ := o.other hb a
  obtain ⟨d,hd,h,db⟩ := o.other hc b
  have cx : c ≠ x := by
    rintro rfl
    exact o.noTri big hx ha hb e f g.symm
  have dx : d ≠ x := by
    rintro rfl
    exact o.noSquare big hx ha hb hc e f g h bx.symm ca.symm
  have ad : a ≠ d := by
    rintro rfl
    exact o.noTri big ha hb hc f g h.symm
  exact ⟨a,mem_erase.mpr ⟨ax,ha⟩,b,mem_erase.mpr ⟨bx,hb⟩,c,mem_erase.mpr ⟨cx,hc⟩,
    d,mem_erase.mpr ⟨dx,hd⟩,f,g,h,ca.symm,db.symm,ad⟩

end Tuza.Overlap
