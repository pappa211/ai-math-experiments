import Overlap.Unfold

/-! With disjoint slot restrictions, process forced binary bonds before
unfunded ternary ones. Three low-degree vertices always contain a safe pair. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α]
variable {G : SimpleGraph α} {U R S T C : Finset α} {x y z w : α}
variable {L K : Finset (Finset α)}

def Respects (L : Finset (Finset α)) (S : Finset α) := ∀ T ∈ L, ¬ T ⊆ S

def FreeSlots (G : SimpleGraph α) (U : Finset α) (L : Finset (Finset α)) : Prop :=
  ∀ T ∈ L, T ⊆ U ∧ ∀ x ∈ T, (neighbors G U x).card ≤ 2

def Apart (L : Finset (Finset α)) : Prop :=
  ∀ T ∈ L, ∀ C ∈ L, T ≠ C → Disjoint T C

theorem Apart.erase (a : Apart L) (T : Finset α) : Apart (L.erase T) :=
  fun _ h _ g => a _ (mem_erase.mp h).2 _ (mem_erase.mp g).2

theorem Stable.unbond (st : Stable (bond G x y) S) : Stable G S :=
  fun _ h _ k e => st _ h _ k (Or.inl e)

theorem Stable.miss (st : Stable (bond G x y) S) (ne : x ≠ y) (hx : x ∈ T) (hy : y ∈ T) :
    ¬ T ⊆ S := fun sub => st x (sub hx) y (sub hy) (Or.inr ⟨ne,Or.inl rfl,Or.inr rfl⟩)

theorem neighbor_bond_off (hx : z ≠ x) (hy : z ≠ y) :
    neighbors (bond G x y) U z = neighbors G U z := by
  ext v
  rw [neighbor_iff,neighbor_iff]
  refine ⟨?_,fun h => ⟨h.1,Or.inl h.2⟩⟩
  rintro ⟨hv,e | e⟩
  · exact ⟨hv,e⟩
  · exact (e.2.1.elim hx hy).elim

theorem FreeSlots.bond_rest (free : FreeSlots G U L) (sep : Apart L) (ht : T ∈ L)
    (hx : x ∈ T) (hy : y ∈ T) : FreeSlots (bond G x y) U (L.erase T) := by
  intro C hc
  obtain ⟨ne,hc⟩ := mem_erase.mp hc
  have d := sep C hc T ht ne
  refine ⟨(free _ hc).1,?_⟩
  intro z hz
  have nx : z ≠ x := fun eq => disjoint_left.mp d hz (eq.symm ▸ hx)
  have ny : z ≠ y := fun eq => disjoint_left.mp d hz (eq.symm ▸ hy)
  rw [neighbor_bond_off nx ny]
  exact (free _ hc).2 z hz

theorem Respects.unbond (res : Respects (L.erase T) S) (st : Stable (bond G x y) S)
    (ne : x ≠ y) (hx : x ∈ T) (hy : y ∈ T) : Respects L S := by
  intro C hc
  by_cases eq : C = T
  · subst C
    exact st.miss ne hx hy
  · exact res C (mem_erase.mpr ⟨eq,hc⟩)

theorem safe_three (deg : LowDegree G U 3) (no : NoComplete G U 4) (sub : T ⊆ U)
    (tri : T.card = 3) (room : ∀ x ∈ T, (neighbors G U x).card ≤ 2) :
    ∃ x ∈ T, ∃ y ∈ T, x ≠ y ∧ NoComplete (bond G x y) U 4 := by
  obtain ⟨x,y,z,xy,xz,yz,eq⟩ := card_eq_three.mp tri
  have hx : x ∈ T := by rw [eq]; simp
  have hy : y ∈ T := by rw [eq]; simp
  have hz : z ∈ T := by rw [eq]; simp
  by_cases a : NoComplete (bond G x y) U 4
  · exact ⟨x,hx,y,hy,xy,a⟩
  by_cases b : NoComplete (bond G x z) U 4
  · exact ⟨x,hx,z,hz,xz,b⟩
  have bad := bond_obstruction deg no xy (room _ hx) (room _ hy) a
  exact (bad.2.2 z (sub hz) xz.symm yz.symm
    (bond_obstruction deg no xz (room _ hx) (room _ hz) b).2.1).elim

theorem stable_triples (deg : LowDegree G U 3) (no : NoComplete G U 4) (free : FreeSlots G U L)
    (sep : Apart L) (triples : ∀ T ∈ L, T.card = 3) :
    ∃ S ⊆ U, Stable G S ∧ Respects L S ∧ U.card ≤ 3 * S.card := by
  classical
  induction L using Finset.strongInductionOn generalizing G with
  | _ L ih =>
    by_cases empty : L = ∅
    · obtain ⟨S,ss,st,sz⟩ := stable_subcubic deg no
      exact ⟨S,ss,st,by simp [Respects,empty],sz⟩
    obtain ⟨T,ht⟩ := nonempty_of_ne_empty empty
    obtain ⟨sub,room⟩ := free _ ht
    obtain ⟨x,hx,y,hy,n,safe⟩ := safe_three deg no sub (triples _ ht) room
    obtain ⟨S,ss,st,res,sz⟩ := ih (L.erase T) (erase_ssubset ht)
      (bond_deg deg (room _ hx) (room _ hy)) safe (free.bond_rest sep ht hx hy)
      (sep.erase T) (fun _ hc => triples _ (mem_erase.mp hc).2)
    exact ⟨S,ss,st.unbond,res.unbond st n hx hy,sz⟩

end Tuza.Overlap
