import Overlap.Board

/-! Charge each neighbor to an original binary clause. Any surviving
variable has at most two incidences, including both ends if two entries
in the same long clause are bundled together. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α] {s : Scheme α}
variable {V C S N L D H A : Finset (Finset α)} {x y z t r : Finset α}
variable {W : Finset α → ℕ} {F : Finset α → Finset α}
variable {a b c d k j : α} {E P : Finset α}

def contactSum (x : Finset α) (L : Finset (Finset α)) := ∑ M ∈ L, (M ∩ x).card

theorem contact_count (x : Finset α) (L : Finset (Finset α)) :
    contactSum x L = ∑ a ∈ x, (occurrences L a).card := by
  have eq : ∀ M ∈ L, (M ∩ x).card = ∑ a ∈ x, if a ∈ M then 1 else 0 := by
    intro M _
    rw [← sum_filter,sum_const,smul_eq_mul,mul_one,inter_comm]
    congr 1
  unfold contactSum
  rw [sum_congr rfl eq,sum_comm]
  apply sum_congr rfl
  intro a _
  rw [← sum_filter,sum_const,smul_eq_mul,mul_one]
  rfl

theorem Board.limit (q : Board s V W F) (hx : x ∈ V) :
    contactSum x s.clauses ≤ 2 := by
  rw [contact_count]
  rcases q.form _ hx with ⟨a,ha,rfl⟩ | ⟨d,u⟩
  · rw [sum_singleton]
    exact q.valid.two _ ha
  have one : ∀ a ∈ x, (occurrences s.clauses a).card ≤ 1 :=
    fun _ h => q.valid.one _ (u.base q.valid h)
  exact (sum_le_sum one).trans (by simpa using u.size)

theorem Board.distinct (q : Board s V W F) (hx : x ∈ V) (hy : y ∈ V)
    (hz : z ∈ V) (xy : x ≠ y) (_ha : a ∈ x) (hb : b ∈ y)
    (hc : c ∈ x) (hk : k ∈ z) (eq : ({a,b} : Finset α) = {c,k}) : y = z := by
  have bc : b ≠ c := fun e => xy (q.ne hx hy hc (e ▸ hb))
  have ins : b ∈ ({c,k} : Finset α) := by rw [← eq]; simp
  have bk := mem_singleton.mp ((mem_insert.mp ins).resolve_left bc)
  exact q.ne hy hz hb (bk.symm ▸ hk)

theorem Board.charge (q : Board s V W F) (hx : x ∈ V) (sub : C ⊆ V)
    (allowed : ∀ y ∈ C, y ≠ x → ∀ a ∈ x, ∀ b ∈ y, ({a,b} : Finset α) ∈ s.clauses → {a,b} ∈ L) :
    (neighbors (binaryGraph s) C x).card ≤ contactSum x L := by
  classical
  let D := L.filter fun M => (M ∩ x).Nonempty
  have find : ∀ y ∈ neighbors (binaryGraph s) C x, ∃ a ∈ x, ∃ b ∈ y, ({a,b} : Finset α) ∈ D := by
    intro y hy
    obtain ⟨yc,ne,a,ha,b,hb,h⟩ := neighbor_iff.mp hy
    exact ⟨a,ha,b,hb,mem_filter.mpr ⟨allowed y yc ne.symm a ha b hb h,
      a,mem_inter.mpr ⟨by simp,ha⟩⟩⟩
  have existsf : ∀ y ∈ neighbors (binaryGraph s) C x, ∃ M ∈ D, ∃ a ∈ x, ∃ b ∈ y, M = {a,b} := by
    intro y hy
    obtain ⟨a,ha,b,hb,h⟩ := find _ hy
    exact ⟨_,h,a,ha,b,hb,rfl⟩
  choose! f ff using existsf
  have inj : Set.InjOn f (↑(neighbors (binaryGraph s) C x) : Set (Finset α)) := by
    intro y hy z hz eq
    obtain ⟨_,a,ha,b,hb,fy⟩ := ff y hy
    obtain ⟨_,c,hc,k,hk,fz⟩ := ff z hz
    exact q.distinct hx (sub (neighbor_iff.mp hy).1) (sub (neighbor_iff.mp hz).1)
      (neighbor_iff.mp hy).2.ne ha hb hc hk (fy.symm.trans (eq.trans fz))
  have le : (neighbors (binaryGraph s) C x).card ≤ D.card :=
    card_le_card_of_injOn f (fun _ hy => (ff _ hy).1) inj
  have one : ∀ M ∈ D, 1 ≤ (M ∩ x).card :=
    fun _ h => card_pos.mpr (mem_filter.mp h).2
  have le' : D.card ≤ contactSum x D := by simpa [contactSum] using sum_le_sum one
  exact le.trans (le'.trans (sum_le_sum_of_subset_of_nonneg (filter_subset _ _) (by intros; omega)))

theorem Board.degree (q : Board s V W F) : LowDegree (binaryGraph s) V 2 := by
  intro x hx
  exact (q.charge hx Subset.rfl (fun _ _ _ _ _ _ _ h => h)).trans (q.limit hx)

theorem Board.saturated (q : Board s V W F) (sub : C ⊆ V) (o : OddCore (binaryGraph s) C)
    (hx : x ∈ C) (ha : a ∈ x) (ht : t ∈ s.clauses) (hat : a ∈ t) :
    ∃ y ∈ C, y ≠ x ∧ ∃ b ∈ y, b ∈ t ∧ (binaryGraph s).Adj x y := by
  by_contra n
  have le : (neighbors (binaryGraph s) C x).card ≤ contactSum x (s.clauses.erase t) := by
    apply q.charge (sub hx) sub
    intro y hy ne i hi b hb h
    refine mem_erase.mpr ⟨?_,h⟩
    intro eq
    exact n ⟨y,hy,ne,b,hb,by rw [← eq]; simp,ne.symm,i,hi,b,hb,h⟩
  have pos : 0 < (t ∩ x).card := card_pos.mpr ⟨a,mem_inter.mpr ⟨hat,ha⟩⟩
  have eq : contactSum x (s.clauses.erase t) + (t ∩ x).card = contactSum x s.clauses :=
    sum_erase_add _ (fun M => (M ∩ x).card) ht
  rw [o.full hx] at le
  have h := q.limit (sub hx)
  omega

end Tuza.Overlap
