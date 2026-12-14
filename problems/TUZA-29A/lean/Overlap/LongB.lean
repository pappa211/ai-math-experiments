import Overlap.Incidence

/-! The live long clauses are original clauses with every entry active,
mapped with multiplicity onto the current variables. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α] {s : Scheme α}
variable {V C S N L D H A : Finset (Finset α)} {x y z t r : Finset α}
variable {W : Finset α → ℕ} {F : Finset α → Finset α}
variable {a b c d k j : α} {E P : Finset α}

noncomputable def home (V : Finset (Finset α)) (a : α) : Finset α :=
  if h : ∃ x ∈ V, a ∈ x then h.choose else ∅

theorem at_home (h : a ∈ touched V) : home V a ∈ V ∧ a ∈ home V a := by
  have ex : ∃ x ∈ V, a ∈ x := mem_biUnion.mp h
  unfold home
  rw [dif_pos ex]
  exact ex.choose_spec

theorem Board.home_eq (q : Board s V W F) (hx : x ∈ V) (ha : a ∈ touched V) :
    x = home V a ↔ a ∈ x := by
  obtain ⟨h,k⟩ := at_home ha
  exact ⟨fun e => e.symm ▸ k,fun g => q.ne hx h g k⟩

def awakeLong (s : Scheme α) (V : Finset (Finset α)) :=
  s.clauses.filter fun M => M.card ≠ 2 ∧ M ⊆ touched V

noncomputable def toLong (V : Finset (Finset α)) (M : Finset α) := M.val.map (home V)

noncomputable def remainingLong (s : Scheme α) (V : Finset (Finset α)) :=
  (awakeLong s V).image (toLong V)

theorem original_long (q : Board s V W F) : LongOn V (remainingLong s V) := by
  intro M h
  obtain ⟨T,ht,rfl⟩ := mem_image.mp h
  obtain ⟨h,n,sub⟩ := mem_filter.mp ht
  refine ⟨?_,?_⟩
  · have le := (q.valid.arity _ h).2.1
    rw [toLong,Multiset.card_map,Finset.card_val]
    omega
  intro x hx
  obtain ⟨a,ha,rfl⟩ := Multiset.mem_map.mp hx
  exact (at_home (sub (mem_val.mp ha))).1

theorem long_count (q : Board s V W F) (hx : x ∈ V) (sub : t ⊆ touched V) :
    (toLong V t).count x = (t ∩ x).card := by
  have eq : t.filter (fun a => x = home V a) = t ∩ x := by
    ext a
    rw [mem_filter,mem_inter]
    exact and_congr_right (fun h => q.home_eq hx (sub h))
  rw [toLong,Multiset.count_map,← Finset.filter_val,Finset.card_val,eq]

theorem image_sum_le_nat {ι κ : Type*} [DecidableEq κ] (f : ι → κ) (g : κ → ℕ) (I : Finset ι) :
    (∑ k ∈ I.image f, g k) ≤ ∑ i ∈ I, g (f i) := by
  classical
  induction I using Finset.induction_on with
  | empty => simp
  | @insert i I n ih =>
    rw [image_insert,sum_insert n]
    by_cases h : f i ∈ I.image f
    · rw [insert_eq_of_mem h]
      omega
    rw [sum_insert h]
    omega

theorem Board.capacity (q : Board s V W F) : Capacity (binaryGraph s) V (remainingLong s V) := by
  intro x hx
  let J := awakeLong s V
  have cap : uses (remainingLong s V) x ≤ contactSum x J := by
    apply (image_sum_le_nat (toLong V) (fun M => M.count x) J).trans
    exact sum_le_sum (fun _ h => (long_count q hx (mem_filter.mp h).2.2).le)
  have bound : (neighbors (binaryGraph s) V x).card ≤ contactSum x (s.clauses \ J) := by
    apply q.charge hx Subset.rfl
    intro y hy ne a ha b hb hp
    have n : a ≠ b := fun e => ne (q.ne hy hx hb (e ▸ ha))
    exact mem_sdiff.mpr ⟨hp,fun h => (mem_filter.mp h).2.1 (card_pair n)⟩
  have sub : J ⊆ s.clauses := filter_subset _ _
  have eq : contactSum x (s.clauses \ J) + contactSum x J = contactSum x s.clauses :=
    sum_sdiff sub (f := fun M => (M ∩ x).card)
  exact (Nat.add_le_add bound cap).trans (eq.le.trans (q.limit hx))

theorem Board.hits (q : Board s V W F) (ss : S ⊆ V) (st : Stable (binaryGraph s) S)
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
