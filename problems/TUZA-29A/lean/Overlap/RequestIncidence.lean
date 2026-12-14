import Overlap.Requests

/-! Incidence and saturation for the weaker request hypotheses of A.
A pair of bases from different choices may interact in a binary clause. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α] {s : Scheme α}
variable {V C S N L D H A : Finset (Finset α)} {x y z t r : Finset α}
variable {W : Finset α → ℕ} {F : Finset α → Finset α}
variable {a b c d k j : α} {E P : Finset α}
variable {w : ℕ} {U R Y : Finset (Finset α)} {K : Finset α}

theorem RBoard.limit (q : RBoard s V W F) (hx : x ∈ V) :
    contactSum x s.clauses ≤ 2 := by
  rw [contact_count]
  rcases q.form _ hx with ⟨a,ha,rfl⟩ | ⟨_,d,u⟩
  · rw [sum_singleton]
    exact q.valid.two _ ha
  have one : ∀ a ∈ x, (occurrences s.clauses a).card ≤ 1 :=
    fun _ h => q.valid.one _ (u.baseReq q.valid h)
  exact (sum_le_sum one).trans (by simpa using u.size)

theorem RBoard.distinct (q : RBoard s V W F) (hx : x ∈ V) (hy : y ∈ V)
    (hz : z ∈ V) (xy : x ≠ y) (_ha : a ∈ x) (hb : b ∈ y)
    (hc : c ∈ x) (hk : k ∈ z) (eq : ({a,b} : Finset α) = {c,k}) : y = z := by
  have bc : b ≠ c := fun e => xy (q.ne hx hy hc (e ▸ hb))
  have ins : b ∈ ({c,k} : Finset α) := by rw [← eq]; simp
  have bk := mem_singleton.mp ((mem_insert.mp ins).resolve_left bc)
  exact q.ne hy hz hb (bk.symm ▸ hk)

theorem RBoard.charge (q : RBoard s V W F) (hx : x ∈ V) (sub : C ⊆ V)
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

theorem RBoard.degree (q : RBoard s V W F) : LowDegree (binaryGraph s) V 2 := by
  intro x hx
  exact (q.charge hx Subset.rfl (fun _ _ _ _ _ _ _ h => h)).trans (q.limit hx)

theorem RBoard.saturated (q : RBoard s V W F) (sub : C ⊆ V) (o : OddCore (binaryGraph s) C)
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


theorem RBoard.home_eq (q : RBoard s V W F) (hx : x ∈ V) (ha : a ∈ touched V) :
    x = home V a ↔ a ∈ x := by
  obtain ⟨h,k⟩ := at_home ha
  exact ⟨fun e => e.symm ▸ k,fun g => q.ne hx h g k⟩


theorem request_long (q : RBoard s V W F) : LongOn V (remainingLong s V) := by
  intro M h
  obtain ⟨T,ht,rfl⟩ := mem_image.mp h
  obtain ⟨h,n,sub⟩ := mem_filter.mp ht
  refine ⟨?_,?_⟩
  · have le := q.valid.arity _ h
    rw [toLong,Multiset.card_map,Finset.card_val]
    omega
  intro x hx
  obtain ⟨a,ha,rfl⟩ := Multiset.mem_map.mp hx
  exact (at_home (sub (mem_val.mp ha))).1

theorem request_count (q : RBoard s V W F) (hx : x ∈ V) (sub : t ⊆ touched V) :
    (toLong V t).count x = (t ∩ x).card := by
  have eq : t.filter (fun a => x = home V a) = t ∩ x := by
    ext a
    rw [mem_filter,mem_inter]
    exact and_congr_right (fun h => q.home_eq hx (sub h))
  rw [toLong,Multiset.count_map,← Finset.filter_val,Finset.card_val,eq]


theorem RBoard.capacity (q : RBoard s V W F) : Capacity (binaryGraph s) V (remainingLong s V) := by
  intro x hx
  let J := awakeLong s V
  have cap : uses (remainingLong s V) x ≤ contactSum x J := by
    apply (image_sum_le_nat (toLong V) (fun M => M.count x) J).trans
    exact sum_le_sum (fun _ h => (request_count q hx (mem_filter.mp h).2.2).le)
  have bound : (neighbors (binaryGraph s) V x).card ≤ contactSum x (s.clauses \ J) := by
    apply q.charge hx Subset.rfl
    intro y hy ne a ha b hb hp
    have n : a ≠ b := fun e => ne (q.ne hy hx hb (e ▸ ha))
    exact mem_sdiff.mpr ⟨hp,fun h => (mem_filter.mp h).2.1 (card_pair n)⟩
  have sub : J ⊆ s.clauses := filter_subset _ _
  have eq : contactSum x (s.clauses \ J) + contactSum x J = contactSum x s.clauses :=
    sum_sdiff sub (f := fun M => (M ∩ x).card)
  exact (Nat.add_le_add bound cap).trans (eq.le.trans (q.limit hx))

theorem RBoard.hits (q : RBoard s V W F) (ss : S ⊆ V) (st : Stable (binaryGraph s) S)
    (ok : Hits (remainingLong s V) S) : Respects s.clauses (touched S) := by
  intro M hm sub
  by_cases small : M.card = 2
  · obtain ⟨a,b,_,rfl⟩ := card_eq_two.mp small
    obtain ⟨x,hx,ha⟩ := mem_biUnion.mp (sub (mem_insert_self _ _))
    obtain ⟨y,hy,hb⟩ := mem_biUnion.mp (sub (mem_insert_of_mem (mem_singleton_self _)))
    have ne : x ≠ y := fun e => q.noPair (ss hx) ha (e.symm ▸ hb) hm
    exact st _ hx _ hy ⟨ne,a,ha,b,hb,hm⟩
  have inside := sub.trans (touched_sub ss)
  have h : M ∈ awakeLong s V := mem_filter.mpr ⟨hm,small,inside⟩
  obtain ⟨x,hx,n⟩ := ok (toLong V M) (mem_image_of_mem _ h)
  obtain ⟨a,ha,rfl⟩ := Multiset.mem_map.mp hx
  obtain ⟨y,hy,hay⟩ := mem_biUnion.mp (sub (mem_val.mp ha))
  exact n (((q.home_eq (ss hy) (inside (mem_val.mp ha))).mpr hay) ▸ hy)

end Tuza.Overlap
