import Overlap.Sparse

/-! Adding one bond to a graph of maximum degree three. If this creates a
four-clique, the two endpoints have the same two remaining neighbors.
A third endpoint with that neighborhood would exceed degree three. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α]
variable {G : SimpleGraph α} {U R S T C : Finset α} {x y z w : α}

def bond (G : SimpleGraph α) (x y : α) : SimpleGraph α where
  Adj a b := G.Adj a b ∨ (a ≠ b ∧ (a = x ∨ a = y) ∧ (b = x ∨ b = y))
  symm := ⟨fun _ _ h => h.elim (fun he => Or.inl he.symm)
    (fun h => Or.inr ⟨h.1.symm,h.2.2,h.2.1⟩)⟩
  loopless := ⟨fun _ h => h.elim (fun e => G.irrefl e) (fun e => e.1 rfl)⟩

theorem neighbor_mono (G : SimpleGraph α) (x : α) (h : R ⊆ U) :
    neighbors G R x ⊆ neighbors G U x := by
  intro v hv
  exact neighbor_iff.mpr ⟨h (neighbor_iff.mp hv).1,(neighbor_iff.mp hv).2⟩

theorem LowDegree.shrink {n : ℕ} (deg : LowDegree G U n) (h : R ⊆ U) :
    LowDegree G R n := fun x hx => (card_le_card (neighbor_mono _ _ h)).trans (deg x (h hx))

theorem NoComplete.shrink {n : ℕ} (no : NoComplete G U n) (h : R ⊆ U) :
    NoComplete G R n := fun C sub => no C (sub.trans h)

theorem bond_deg (deg : LowDegree G U 3) (hx : (neighbors G U x).card ≤ 2)
    (hy : (neighbors G U y).card ≤ 2) : LowDegree (bond G x y) U 3 := by
  intro v hv
  by_cases vx : v = x
  · subst v
    have sub : neighbors (bond G x y) U x ⊆ insert y (neighbors G U x) := by
      intro w hw
      obtain ⟨hw,e⟩ := neighbor_iff.mp hw
      rcases e with h | ⟨n,_,h⟩
      · exact mem_insert.mpr (Or.inr (neighbor_iff.mpr ⟨hw,h⟩))
      · exact mem_insert.mpr (Or.inl (h.resolve_left n.symm))
    exact (card_le_card sub).trans ((card_insert_le _ _).trans (by omega))
  by_cases vy : v = y
  · subst v
    have sub : neighbors (bond G x y) U y ⊆ insert x (neighbors G U y) := by
      intro w hw
      obtain ⟨hw,e⟩ := neighbor_iff.mp hw
      rcases e with h | ⟨n,_,h⟩
      · exact mem_insert.mpr (Or.inr (neighbor_iff.mpr ⟨hw,h⟩))
      · exact mem_insert.mpr (Or.inl (h.resolve_right n.symm))
    exact (card_le_card sub).trans ((card_insert_le _ _).trans (by omega))
  apply le_trans _ (deg _ hv)
  apply card_le_card
  intro w hw
  obtain ⟨hw,e⟩ := neighbor_iff.mp hw
  rcases e with h | h
  · exact neighbor_iff.mpr ⟨hw,h⟩
  · exact (h.2.1.elim vx vy).elim

theorem new_clique_ends (no : NoComplete G U 4) (sub : C ⊆ U)
    (cl : (bond G x y).IsNClique 4 C) : x ∈ C ∧ y ∈ C ∧ ¬ G.Adj x y := by
  by_contra n
  apply no C sub
  refine ⟨?_,cl.card_eq⟩
  intro a ha b hb ne
  rcases cl.isClique ha hb ne with adj | ⟨_,ax | ay,bx | by'⟩
  · exact adj
  · exact (ne (ax.trans bx.symm)).elim
  · subst a; subst b
    exact by_contra fun na => n ⟨ha,hb,na⟩
  · subst a; subst b
    exact by_contra fun na => n ⟨hb,ha,fun e => na e.symm⟩
  · exact (ne (ay.trans by'.symm)).elim

theorem bond_obstruction (deg : LowDegree G U 3) (no : NoComplete G U 4) (ne : x ≠ y)
    (hx : (neighbors G U x).card ≤ 2) (hy : (neighbors G U y).card ≤ 2)
    (bad : ¬ NoComplete (bond G x y) U 4) :
    (neighbors G U x).card = 2 ∧ neighbors G U x = neighbors G U y ∧
      ∀ z ∈ U, z ≠ x → z ≠ y → neighbors G U x ≠ neighbors G U z := by
  unfold NoComplete at bad
  push Not at bad
  obtain ⟨C,sub,cl⟩ := bad
  obtain ⟨xc,yc,_⟩ := new_clique_ends no sub cl
  let A := C \ {x,y}
  have sz : A.card = 2 := by
    have ss : ({x,y} : Finset α) ⊆ C := insert_subset xc (singleton_subset_iff.mpr yc)
    have eq := card_sdiff_add_card_eq_card ss
    rw [card_pair ne,cl.card_eq] at eq
    unfold A
    omega
  have clear : ∀ k ∈ A, ∀ v ∈ C, k ≠ v → G.Adj k v := by
    intro k hk v hv n
    obtain ⟨kc,kn⟩ := mem_sdiff.mp hk
    rcases cl.isClique kc hv n with e | e
    · exact e
    · exact (kn (mem_insert.mpr (e.2.1.imp_right mem_singleton.mpr))).elim
  have eqx : A = neighbors G U x := by
    refine eq_of_subset_of_card_le ?_ (by omega)
    intro k hk
    have nk : k ≠ x := fun eq => (mem_sdiff.mp hk).2 (mem_insert.mpr (Or.inl eq))
    exact neighbor_iff.mpr ⟨sub (mem_sdiff.mp hk).1,(clear _ hk _ xc nk).symm⟩
  have eqy : A = neighbors G U y := by
    refine eq_of_subset_of_card_le ?_ (by omega)
    intro k hk
    have nk : k ≠ y := fun eq => (mem_sdiff.mp hk).2
      (mem_insert.mpr (Or.inr (mem_singleton.mpr eq)))
    exact neighbor_iff.mpr ⟨sub (mem_sdiff.mp hk).1,(clear _ hk _ yc nk).symm⟩
  refine ⟨eqx ▸ sz,eqx.symm.trans eqy,?_⟩
  intro z hz zx zy same
  obtain ⟨k,hk⟩ := card_pos.mp (show 0 < A.card by omega)
  have kz := (neighbor_iff.mp (show k ∈ neighbors G U z by rw [← same,← eqx]; exact hk)).2.symm
  have kC := (mem_sdiff.mp hk).1
  have full : C.erase k = neighbors G U k := by
    apply eq_of_subset_of_card_le
    · intro v hv
      obtain ⟨nk,vc⟩ := mem_erase.mp hv
      exact neighbor_iff.mpr ⟨sub vc,clear _ hk _ vc nk.symm⟩
    · rw [card_erase_of_mem kC,cl.card_eq]
      exact deg k (sub kC)
  have zc : z ∈ C := (mem_erase.mp (show z ∈ C.erase k by rw [full]; exact neighbor_iff.mpr ⟨hz,kz⟩)).2
  have za : z ∈ A := mem_sdiff.mpr ⟨zc,by simp [zx,zy]⟩
  have zz := (neighbor_iff.mp (show z ∈ neighbors G U z by rw [← same,← eqx]; exact za)).2
  exact zz.ne rfl

end Tuza.Overlap
