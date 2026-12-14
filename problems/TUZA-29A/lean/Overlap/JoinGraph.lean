import Overlap.Joined

/-! Replace a spoke and its two high neighbors by a low terminal.
An old spoke adjacent to this new terminal causes no difficulty. Any
parity test using it as a terminal contains no other terminals. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α]
variable {G : SimpleGraph α} {U R S T C : Finset α} {x y z w : α}
variable {L K : Finset (Finset α)}

variable {A H D : Finset α} {wt : α → ℕ}
variable {β : Type*} [DecidableEq β] {B : Finset (Finset β)} {owner : β → α}

def joinGraph (G : SimpleGraph α) (x y z : α) : SimpleGraph α where
  Adj a b := G.Adj a b ∨ (a ≠ b ∧
    ((a = x ∧ (G.Adj y b ∨ G.Adj z b)) ∨ (b = x ∧ (G.Adj y a ∨ G.Adj z a))))
  symm := by
    constructor
    intro a b h
    rcases h with h | ⟨n,h⟩
    · exact Or.inl h.symm
    · exact Or.inr ⟨n.symm,h.symm⟩
  loopless := ⟨fun _ h => h.elim (fun e => G.irrefl e) (fun e => e.1 rfl)⟩

theorem join_degree (deg : LowDegree G U 2) (sub : S ⊆ U) (hx : x ∈ U)
    (hy : y ∈ U) (hz : z ∈ U) (ny : y ∉ S) (nz : z ∉ S)
    (e : G.Adj x y) (f : G.Adj x z) (free : ∀ a ∈ S, ¬ G.Adj x a) :
    LowDegree (joinGraph G x y z) S 2 := by
  intro a ha
  by_cases eq : a = x
  · subst a
    have sub' : neighbors (joinGraph G x y z) S x ⊆
        neighbors G (S.erase x) y ∪ neighbors G (S.erase x) z := by
      intro b hb
      obtain ⟨hb,g⟩ := neighbor_iff.mp hb
      rcases g with g | ⟨n,⟨_,g⟩ | ⟨eq,_⟩⟩
      · exact (free b hb g).elim
      · have ins := mem_erase.mpr ⟨n.symm,hb⟩
        rcases g with g | g
        · exact mem_union_left _ (neighbor_iff.mpr ⟨ins,g⟩)
        exact mem_union_right _ (neighbor_iff.mpr ⟨ins,g⟩)
      exact (n eq.symm).elim
    have su : S.erase x ⊆ U := (erase_subset _ _).trans sub
    exact (card_le_card sub').trans ((card_union_le _ _).trans
      (Nat.add_le_add (degree_loss deg su hy hx (notMem_erase _ _) e.symm)
        (degree_loss deg su hz hx (notMem_erase _ _) f.symm)))
  by_cases links : G.Adj y a ∨ G.Adj z a
  · have small : (neighbors G S a).card ≤ 1 := by
      rcases links with g | g
      · exact degree_loss deg sub (sub ha) hy ny g.symm
      exact degree_loss deg sub (sub ha) hz nz g.symm
    have sub' : neighbors (joinGraph G x y z) S a ⊆ insert x (neighbors G S a) := by
      intro b hb
      obtain ⟨hb,g⟩ := neighbor_iff.mp hb
      rcases g with g | ⟨_,⟨r,_⟩ | ⟨r,_⟩⟩
      · exact mem_insert_of_mem (neighbor_iff.mpr ⟨hb,g⟩)
      · exact (eq r).elim
      exact mem_insert.mpr (Or.inl r)
    exact (card_le_card sub').trans ((card_insert_le _ _).trans (by omega))
  apply le_trans _ (deg.shrink sub a ha)
  apply card_le_card
  intro b hb
  obtain ⟨hb,g⟩ := neighbor_iff.mp hb
  rcases g with g | ⟨_,⟨r,_⟩ | ⟨_,k⟩⟩
  · exact neighbor_iff.mpr ⟨hb,g⟩
  · exact (eq r).elim
  · exact (links k).elim

theorem join_parity (par : Parity G A H wt) (st : Stable G A)
    (low : wt y + wt z - 6 ≤ 2) :
    Parity (joinGraph G x y z) (A.erase x) (joinTerm H x y z) (joinCost wt x y z) := by
  intro R sr tiny
  by_cases hx : x ∈ R
  · have one : R.card ≤ 1 := by
      rcases tiny with h | ⟨_,h⟩
      · exact h
      have le := h x hx
      simp only [joinCost,if_true] at le
      exact (Nat.not_lt_of_le low le).elim
    have all : ∀ a ∈ A.erase x ∪ R, a ≠ x → a ∈ A := by
      intro a h n
      rcases mem_union.mp h with h | h
      · exact (mem_erase.mp h).2
      exact (n (card_le_one_iff.mp one h hx)).elim
    refine ⟨fun a => decide (a = x),?_⟩
    intro a ha b hb e
    by_cases ax : a = x
    · have n : b ≠ x := fun r => e.ne (ax.trans r.symm)
      simp [ax,n]
    by_cases bx : b = x
    · simp [ax,bx]
    rcases e with g | ⟨_,⟨r,_⟩ | ⟨r,_⟩⟩
    · exact (st _ (all _ ha ax) _ (all _ hb bx) g).elim
    · exact (ax r).elim
    · exact (bx r).elim
  have no : ∀ a ∈ R, a ≠ x := fun a h eq => hx (eq ▸ h)
  have hs : R ⊆ H := by
    intro a ha
    exact (mem_sdiff.mp ((mem_insert.mp (sr ha)).resolve_left (no a ha))).1
  have tiny' : Tiny wt R := by
    rcases tiny with h | ⟨h,k⟩
    · exact Or.inl h
    exact Or.inr ⟨h,fun a ha => by simpa [joinCost,no a ha] using k a ha⟩
  obtain ⟨c,hc⟩ := par.shrink (erase_subset x A) Subset.rfl _ hs tiny'
  have miss : x ∉ A.erase x ∪ R := by simp [hx]
  refine ⟨c,?_⟩
  intro a ha b hb e
  rcases e with g | ⟨_,⟨r,_⟩ | ⟨r,_⟩⟩
  · exact hc a ha b hb g
  · exact (miss (r ▸ ha)).elim
  · exact (miss (r ▸ hb)).elim

theorem joined_sub (hx : x ∈ A) :
    A.erase x ∪ joinTerm H x y z ⊆ A ∪ H := by
  apply union_subset ((erase_subset _ _).trans subset_union_left)
  exact insert_subset (mem_union_left _ hx) (sdiff_subset.trans subset_union_right)

theorem joined_free (sep : Disjoint A H) (st : Stable G A) (hx : x ∈ A) (hy : y ∈ H)
    (hz : z ∈ H) (eq : neighbors G H x = {y,z}) :
    y ∉ A.erase x ∪ joinTerm H x y z ∧ z ∉ A.erase x ∪ joinTerm H x y z ∧
      ∀ a ∈ A.erase x ∪ joinTerm H x y z, ¬ G.Adj x a := by
  have a := disjoint_right.mp sep hy
  have b := disjoint_right.mp sep hz
  have ny : y ≠ x := fun e => a (e.symm ▸ hx)
  have nz : z ≠ x := fun e => b (e.symm ▸ hx)
  refine ⟨by simp [joinTerm,a,ny],by simp [joinTerm,b,nz],?_⟩
  intro t ht e
  rcases mem_union.mp ht with h | h
  · exact st _ hx _ (mem_erase.mp h).2 e
  rcases mem_insert.mp h with rfl | k
  · exact G.irrefl e
  exact (mem_sdiff.mp k).2 (eq ▸ neighbor_iff.mpr ⟨(mem_sdiff.mp k).1,e⟩)

theorem PathData.joined (p : PathData G A H wt B owner) (st : Stable G A)
    (hx : x ∈ A) (hy : y ∈ H) (hz : z ∈ H) (ne : y ≠ z) (eq : neighbors G H x = {y,z})
    (over : 6 < wt y + wt z) :
    PathData (joinGraph G x y z) (A.erase x) (joinTerm H x y z)
      (joinCost wt x y z) B (joinOwner owner x y z) := by
  have e := (neighbor_iff.mp (show y ∈ neighbors G H x by rw [eq]; simp)).2
  have f := (neighbor_iff.mp (show z ∈ neighbors G H x by rw [eq]; simp)).2
  obtain ⟨ny,nz,free⟩ := joined_free p.sep st hx hy hz eq
  have a := p.top hy
  have b := p.top hz
  refine ⟨?_,join_degree p.deg (joined_sub hx) (mem_union_left _ hx) (mem_union_right _ hy)
    (mem_union_right _ hz) ny nz e f free,join_parity p.par st (by omega),
    p.slots.joined (disjoint_left.mp p.sep hx) hy hz ne over⟩
  apply disjoint_left.mpr
  intro t ht h
  rcases mem_insert.mp h with rfl | k
  · exact (mem_erase.mp ht).1 rfl
  exact disjoint_left.mp p.sep (mem_erase.mp ht).2 (mem_sdiff.mp k).1

end Tuza.Overlap
