import Overlap.ShortRuns

/-! The admissible residual weights from the original terminal profiles.
No two direct-pair slots are ever transferred to the same low choice. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α] {s : Scheme α}
variable {V C S N L D H A : Finset (Finset α)} {x y z t r : Finset α}
variable {W : Finset α → ℕ} {F : Finset α → Finset α}
variable {a b c d k j : α} {E P : Finset α}
variable {w : ℕ} {U R Y : Finset (Finset α)} {K : Finset α}

theorem RBoard.no_heavy_triangle (q : RBoard s V W F) (sc : C ⊆ V)
    (o : OddCore (binaryGraph s) C) (size : C.card = 3) (heavy : ∀ x ∈ C, 3 ≤ W x) : False := by
  have old : ∀ x ∈ C, Ordinary s x := by
    intro x hx
    rcases q.form _ (sc hx) with h | ⟨le,_⟩
    · exact h
    have hi := heavy _ hx
    omega
  obtain ⟨x,y,z,xy,xz,yz,eq⟩ := card_eq_three.mp size
  have hx : x ∈ C := by rw [eq]; simp
  have hy : y ∈ C := by rw [eq]; simp
  have hz : z ∈ C := by rw [eq]; simp
  obtain ⟨a,_,rfl⟩ := old _ hx
  obtain ⟨b,_,rfl⟩ := old _ hy
  obtain ⟨c,_,rfl⟩ := old _ hz
  obtain ⟨ab,e⟩ := single_binary.mp (o.three size hx hy xy)
  obtain ⟨bc,f⟩ := single_binary.mp (o.three size hy hz yz)
  obtain ⟨ca,g⟩ := single_binary.mp (o.three size hz hx xz.symm)
  exact q.valid.simple a b c ab bc ca e f g


theorem RBoard.must_low (q : RBoard s V W F) (sc : C ⊆ V)
    (o : OddCore (binaryGraph s) C) (hx : x ∈ C)
    (rest : ∀ y ∈ C.erase x, W y = 6) : W x ≤ 2 := by
  by_contra high
  have heavy : ∀ y ∈ C, 3 ≤ W y := by
    intro y hy
    by_cases yx : y = x
    · subst y; omega
    rw [rest y (mem_erase.mpr ⟨yx,hy⟩)]
    decide
  have size := o.size
  obtain ⟨k,sz⟩ := o.oddSize
  have n : C.card ≠ 3 := fun h => q.no_heavy_triangle sc o h heavy
  obtain ⟨i,hi,j,hj,l,hl,r,hr,e,f,g,il,jr,ir⟩ := o.run (by omega) hx
  obtain ⟨a,ha,rfl⟩ := q.single (sc (mem_erase.mp hi).2) (rest _ hi)
  obtain ⟨b,hb,rfl⟩ := q.single (sc (mem_erase.mp hj).2) (rest _ hj)
  obtain ⟨c,hc,rfl⟩ := q.single (sc (mem_erase.mp hl).2) (rest _ hl)
  obtain ⟨d,hd,rfl⟩ := q.single (sc (mem_erase.mp hr).2) (rest _ hr)
  have bad := q.valid.shortRun _ ha _ hb _ hc _ hd
    (single_binary.mp e).2 (single_binary.mp f).2 (single_binary.mp g).2
  rcases bad with rfl | rfl | rfl
  · exact il rfl
  · exact jr rfl
  · exact ir rfl

theorem RBoard.carry (q : RBoard s V W F) (sc : C ⊆ V) :
    C.biUnion F = (endsOf C W).biUnion F := by
  ext a
  constructor
  · intro h
    obtain ⟨x,hx,g⟩ := mem_biUnion.mp h
    have n : W x ≠ 6 := fun eq => notMem_empty _ ((card_eq_zero.mp (q.slot_bound (sc hx) eq)) ▸ g)
    exact mem_biUnion.mpr ⟨x,mem_filter.mpr ⟨hx,n⟩,g⟩
  intro h
  obtain ⟨x,hx,g⟩ := mem_biUnion.mp h
  exact mem_biUnion.mpr ⟨x,(mem_filter.mp hx).1,g⟩

theorem RBoard.feeOne (q : RBoard s V W F) (sc : C ⊆ V)
    (o : OddCore (binaryGraph s) C) (one : (endsOf C W).card = 1) :
    ∃ w, w ≤ 2 ∧ slotProfile s w (C.biUnion F) ∧
      (∑ x ∈ C, W x) + 6 ≤ 6 * C.card + w := by
  obtain ⟨x,hx⟩ := card_eq_one.mp one
  have mem : x ∈ endsOf C W := by rw [hx]; simp
  obtain ⟨h,n⟩ := mem_filter.mp mem
  have fit := q.fin (sc h) n
  have count := arm_counts C W
  have cost := arm_weights C W
  rw [hx,sum_singleton] at cost
  refine ⟨W x,q.must_low sc o h ?_,?_,by omega⟩
  · intro y hy
    by_contra k
    have ye : y ∈ endsOf C W := mem_filter.mpr ⟨(mem_erase.mp hy).2,k⟩
    rw [hx,mem_singleton] at ye
    exact (mem_erase.mp hy).1 ye
  simpa [q.carry sc,hx] using fit

theorem RBoard.feeTwo (q : RBoard s V W F) (sc : C ⊆ V)
    (o : OddCore (binaryGraph s) C) (two : (endsOf C W).card = 2) (tiny : Tiny W (endsOf C W)) :
    5 ≤ C.card ∧ ((∑ x ∈ C, W x) + 6 ≤ 6 * C.card ∨
      ∃ w, w ≤ 2 ∧ slotProfile s w (C.biUnion F) ∧
        (∑ x ∈ C, W x) + 6 ≤ 6 * C.card + w) := by
  have heavy : ∀ y ∈ C, 3 ≤ W y := by
    intro y hy
    by_cases n : W y = 6
    · omega
    exact (tiny.resolve_left (by omega)).2 _ (mem_filter.mpr ⟨hy,n⟩)
  have size := o.size
  obtain ⟨k,sz⟩ := o.oddSize
  have nt : C.card ≠ 3 := fun h => q.no_heavy_triangle sc o h heavy
  refine ⟨by omega,?_⟩
  obtain ⟨x,y,ne,eq⟩ := card_eq_two.mp two
  have hx : x ∈ endsOf C W := by rw [eq]; simp
  have hy : y ∈ endsOf C W := by rw [eq]; simp
  obtain ⟨cx,nx⟩ := mem_filter.mp hx
  obtain ⟨cy,ny⟩ := mem_filter.mp hy
  have fx := q.fin (sc cx) nx
  have fy := q.fin (sc cy) ny
  have ax := heavy _ cx
  have ay := heavy _ cy
  have count := arm_counts C W
  have cost := arm_weights C W
  rw [eq,sum_pair ne] at cost
  by_cases low : W x + W y ≤ 6
  · exact Or.inl (by omega)
  have sum : C.biUnion F = F x ∪ F y := by rw [q.carry sc,eq]; simp
  have bound := card_union_le (F x) (F y)
  have pairs : ((F x ∪ F y) ∩ pairedSlots s.triples).card ≤
      (F x ∩ pairedSlots s.triples).card + (F y ∩ pairedSlots s.triples).card := by
    rw [union_inter_distrib_right]
    exact card_union_le _ _
  unfold slotProfile Profile at fx fy
  right
  refine ⟨W x + W y - 6,by omega,?_,by omega⟩
  rw [sum]
  unfold slotProfile Profile
  omega

end Tuza.Overlap
