import Overlap.Assignments

/-! A direct independence argument to supply the subcubic estimate used
in Lemma 2. This section proves the triangle-free case by a local exchange. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α]
variable {G : SimpleGraph α} {U R S T C : Finset α} {x y z w : α}

noncomputable def neighbors (G : SimpleGraph α) (U : Finset α) (x : α) : Finset α := by
  classical
  exact U.filter (G.Adj x)

@[simp] theorem neighbor_iff : y ∈ neighbors G U x ↔ y ∈ U ∧ G.Adj x y := by
  classical
  exact mem_filter

def Stable (G : SimpleGraph α) (S : Finset α) : Prop :=
  ∀ x ∈ S, ∀ y ∈ S, ¬ G.Adj x y

def LowDegree (G : SimpleGraph α) (U : Finset α) (n : ℕ) : Prop :=
  ∀ x ∈ U, (neighbors G U x).card ≤ n

def NoComplete (G : SimpleGraph α) (U : Finset α) (n : ℕ) : Prop :=
  ∀ C ⊆ U, ¬ G.IsNClique n C

def Largest (G : SimpleGraph α) (U S : Finset α) : Prop :=
  S ⊆ U ∧ Stable G S ∧ ∀ Z ⊆ U, Stable G Z → Z.card ≤ S.card

theorem largest_exists (G : SimpleGraph α) (U : Finset α) : ∃ S, Largest G U S := by
  classical
  let options := U.powerset.filter (Stable G)
  have ok : ∅ ∈ options :=
    mem_filter.mpr ⟨mem_powerset.mpr (empty_subset _),fun _ h => (notMem_empty _ h).elim⟩
  obtain ⟨S,hs,hS⟩ := exists_max_image options card ⟨∅,ok⟩
  obtain ⟨sub,st⟩ := mem_filter.mp hs
  exact ⟨S,mem_powerset.mp sub,st,fun Z hz sz => hS Z (mem_filter.mpr ⟨mem_powerset.mpr hz,sz⟩)⟩

theorem Stable.extend (st : Stable G S) (h : ∀ y ∈ S, ¬ G.Adj x y) : Stable G (insert x S) := by
  intro a ha b hb
  rcases mem_insert.mp ha with rfl | ha₁ <;> rcases mem_insert.mp hb with rfl | hb₁
  · exact fun e => e.ne rfl
  · exact h _ hb₁
  · exact fun e => h _ ha₁ e.symm
  · exact st _ ha₁ _ hb₁

theorem Largest.dominates (m : Largest G U S) (hx : x ∈ U \ S) :
    1 ≤ (neighbors G S x).card := by
  by_contra hn
  have h : ∀ y ∈ S, ¬ G.Adj x y := by
    intro y hy e
    exact hn (card_pos.mpr ⟨y,neighbor_iff.mpr ⟨hy,e⟩⟩)
  obtain ⟨hu,ns⟩ := mem_sdiff.mp hx
  have le := m.2.2 _ (insert_subset hu m.1) (m.2.1.extend h)
  rw [card_insert_of_notMem ns] at le
  omega

noncomputable def privateSet (G : SimpleGraph α) (U S : Finset α) :=
  (U \ S).filter fun x => (neighbors G S x).card = 1

theorem private_avoids (hx : x ∈ privateSet G U S) (hz : z ∈ S) (e : G.Adj z x) :
    ∀ y ∈ S.erase z, ¬ G.Adj x y := by
  intro y hy adj
  obtain ⟨ne,hs⟩ := mem_erase.mp hy
  have eq := (mem_filter.mp hx).2
  exact ne (card_le_one_iff.mp eq.le (neighbor_iff.mpr ⟨hs,adj⟩) (neighbor_iff.mpr ⟨hz,e.symm⟩))

theorem Largest.private_pair (m : Largest G U S) (hz : z ∈ S)
    (hx : x ∈ privateSet G U S) (hy : y ∈ privateSet G U S)
    (ex : G.Adj z x) (ey : G.Adj z y) (ne : x ≠ y) : G.Adj x y := by
  by_contra hn
  have p := private_avoids hx hz ex
  have q := private_avoids hy hz ey
  have st : Stable G (S.erase z) :=
    fun a ha b hb => m.2.1 a (mem_erase.mp ha).2 b (mem_erase.mp hb).2
  have st' : Stable G (insert x (insert y (S.erase z))) := by
    apply (st.extend q).extend
    intro a ha
    rcases mem_insert.mp ha with rfl | ha
    · exact hn
    · exact p a ha
  obtain ⟨xu,nx⟩ := mem_sdiff.mp (mem_filter.mp hx).1
  obtain ⟨yu,ny⟩ := mem_sdiff.mp (mem_filter.mp hy).1
  have le := m.2.2 _ (insert_subset xu (insert_subset yu ((erase_subset _ _).trans m.1))) st'
  have ny' : y ∉ S.erase z := fun h => ny (mem_erase.mp h).2
  have nx' : x ∉ insert y (S.erase z) := fun h =>
    (mem_insert.mp h).elim ne (fun hs => nx (mem_erase.mp hs).2)
  rw [card_insert_of_notMem nx',card_insert_of_notMem ny',card_erase_of_mem hz] at le
  omega

theorem triangle_of_neighbors (hx : x ∈ U) (hy : y ∈ U) (hz : z ∈ U)
    (e : G.Adj x y) (f : G.Adj x z) (g : G.Adj y z) : ¬ NoComplete G U 3 := by
  intro no
  have pair : G.IsNClique 2 {y,z} := by
    refine ⟨?_,card_pair g.ne⟩
    intro a ha b hb n
    simp only [Finset.mem_coe,mem_insert,mem_singleton] at ha hb
    rcases ha with rfl | rfl <;> rcases hb with rfl | rfl
    · exact (n rfl).elim
    · exact g
    · exact g.symm
    · exact (n rfl).elim
  apply no _ (insert_subset hx (insert_subset hy (singleton_subset_iff.mpr hz)))
  apply pair.insert
  intro a ha
  rcases mem_insert.mp ha with rfl | h
  · exact e
  · rwa [mem_singleton.mp h]

theorem neighbor_sum (G : SimpleGraph α) (U S : Finset α) :
    (∑ x ∈ U, (neighbors G S x).card) = ∑ y ∈ S, (neighbors G U y).card := by
  classical
  have nn : ∀ A x, (neighbors G A x).card = ∑ y ∈ A, if G.Adj x y then 1 else 0 := by
    intro A x
    simp [neighbors]
  simp_rw [nn]
  rw [sum_comm]
  apply sum_congr rfl
  intro y _
  apply sum_congr rfl
  intro x _
  simp [G.adj_comm]

theorem Largest.private_bound (m : Largest G U S) (tri : NoComplete G U 3) :
    (privateSet G U S).card ≤ S.card := by
  have eq : (privateSet G U S).card = ∑ x ∈ privateSet G U S, (neighbors G S x).card := by
    have hh : ∀ x ∈ privateSet G U S, (neighbors G S x).card = 1 := fun _ hx => (mem_filter.mp hx).2
    rw [sum_congr rfl hh]
    simp
  rw [eq,neighbor_sum]
  have le : ∀ z ∈ S, (neighbors G (privateSet G U S) z).card ≤ 1 := by
    intro z hz
    apply card_le_one_iff.mpr
    intro x y hx hy
    obtain ⟨hx,ex⟩ := neighbor_iff.mp hx
    obtain ⟨hy,ey⟩ := neighbor_iff.mp hy
    by_contra ne
    exact triangle_of_neighbors (m.1 hz) (mem_sdiff.mp (mem_filter.mp hx).1).1
      (mem_sdiff.mp (mem_filter.mp hy).1).1 ex ey (m.private_pair hz hx hy ex ey ne) tri
  simpa using sum_le_sum le

theorem stable_triangle_free (deg : LowDegree G U 3) (tri : NoComplete G U 3) :
    ∃ S ⊆ U, Stable G S ∧ U.card ≤ 3 * S.card := by
  classical
  obtain ⟨S,m⟩ := largest_exists G U
  have low : ∀ x ∈ U \ S, 2 ≤ (neighbors G S x).card +
      if (neighbors G S x).card = 1 then 1 else 0 := by
    intro x hx
    have le := m.dominates hx
    split <;> omega
  have h₁ := sum_le_sum low
  rw [sum_add_distrib,← sum_filter,neighbor_sum] at h₁
  simp only [sum_const,smul_eq_mul,mul_one] at h₁
  have h₂ := m.private_bound tri
  unfold privateSet at h₂
  have h₃ : (∑ y ∈ S, (neighbors G (U \ S) y).card) ≤ S.card * 3 := by
    have le : ∀ y ∈ S, (neighbors G (U \ S) y).card ≤ 3 := by
      intro y hy
      apply le_trans _ (deg _ (m.1 hy))
      apply card_le_card
      intro w hw
      obtain ⟨hh,he⟩ := neighbor_iff.mp hw
      exact neighbor_iff.mpr ⟨(mem_sdiff.mp hh).1,he⟩
    simpa only [sum_const,smul_eq_mul] using sum_le_sum le
  have sz := card_sdiff_add_card_eq_card m.1
  exact ⟨S,m.1,m.2.1,by omega⟩

end Tuza.Overlap
