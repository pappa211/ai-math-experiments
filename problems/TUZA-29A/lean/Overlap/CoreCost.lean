import Overlap.PairModes

/-! A one-terminal obstruction needs a replacement of its original weight.
Two high terminals need just two units. In both cases all old slots can
safely be assigned to the one replacement variable. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α] {s : Scheme α}
variable {V C S N L D H A : Finset (Finset α)} {x y z t r : Finset α}
variable {W : Finset α → ℕ} {F : Finset α → Finset α}
variable {a b c d k j : α} {E P : Finset α}
variable {w : ℕ} {U R Y : Finset (Finset α)} {K : Finset α}

theorem Board.slot_sum (q : Board s V W F) (sc : C ⊆ V) :
    (C.biUnion F).card ≤ ∑ x ∈ endsOf C W, (F x).card := by
  have eq : (∑ x ∈ endsOf C W, (F x).card) = ∑ x ∈ C, (F x).card := by
    apply sum_subset (filter_subset _ _)
    intro x hx n
    have wx : W x = 6 := by
      by_contra h
      exact n (mem_filter.mpr ⟨hx,h⟩)
    exact q.slot_bound (sc hx) wx
  rw [eq]
  exact card_biUnion_le

theorem Board.one_fee (q : Board s V W F) (sc : C ⊆ V)
    (one : (endsOf C W).card = 1) :
    ∃ w, WeightSlots w (C.biUnion F).card ∧
      (∑ x ∈ C, W x) + 6 ≤ 6 * C.card + w := by
  obtain ⟨x,hx⟩ := card_eq_one.mp one
  have mem : x ∈ endsOf C W := by rw [hx]; simp
  obtain ⟨h,n⟩ := mem_filter.mp mem
  have fit := q.fin (sc h) n
  have sz := q.slot_sum sc
  have count := arm_counts C W
  have cost := arm_weights C W
  rw [hx,sum_singleton] at sz cost
  unfold WeightSlots at fit
  refine ⟨W x,?_,by omega⟩
  unfold WeightSlots
  omega

theorem Board.two_fee (q : Board s V W F) (sc : C ⊆ V)
    (two : (endsOf C W).card = 2) (tiny : Tiny W (endsOf C W)) :
    WeightSlots 2 (C.biUnion F).card ∧
      (∑ x ∈ C, W x) + 6 ≤ 6 * C.card + 2 := by
  have all : ∀ x ∈ endsOf C W, W x = 4 ∧ (F x).card ≤ 1 := by
    intro x hx
    have le := (tiny.resolve_left (by omega)).2 _ hx
    obtain ⟨h,n⟩ := mem_filter.mp hx
    have fit := q.fin (sc h) n
    unfold WeightSlots at fit
    omega
  have count := arm_counts C W
  have cost := arm_weights C W
  rw [sum_congr rfl (fun x h => (all x h).1),sum_const,smul_eq_mul] at cost
  have le := (q.slot_sum sc).trans (sum_le_sum (fun x h => (all x h).2))
  rw [sum_const,smul_eq_mul] at le
  exact ⟨Or.inr ⟨rfl,by omega⟩,by omega⟩

theorem single_plan (o : OddCore (binaryGraph s) C) (u : Bundle s x d)
    (mem : ∀ b ∈ x, ∃ a, s.mark b a d ∧ ({a} : Finset α) ∈ C)
    (fit : WeightSlots w (C.biUnion F).card) :
    PlanB s C {x} d F w := by
  have size := o.size
  refine ⟨singleton_nonempty _,by rw [card_singleton]; omega,?_,?_,?_,fit⟩
  · intro y hy z hz n
    exact (n ((mem_singleton.mp hy).trans (mem_singleton.mp hz).symm)).elim
  · intro y hy
    rwa [mem_singleton.mp hy]
  intro b hb
  obtain ⟨y,hy,k⟩ := mem_biUnion.mp hb
  exact mem _ ((mem_singleton.mp hy) ▸ k)

theorem Board.pair_step (q : Board s V W F) (sc : C ⊆ V) (o : OddCore (binaryGraph s) C)
    (tiny : Tiny W (endsOf C W)) (adj : ∃ x ∈ arms C W, ∃ y ∈ arms C W, (binaryGraph s).Adj x y)
    (fit : WeightSlots w (C.biUnion F).card)
    (cost : (∑ x ∈ C, W x) + 6 ≤ 6 * C.card + w) : Reduces s C W F := by
  obtain ⟨x,hx,y,hy,e⟩ := adj
  obtain ⟨xc,wx⟩ := mem_filter.mp hx
  obtain ⟨yc,wy⟩ := mem_filter.mp hy
  obtain ⟨a,ha,rfl⟩ := q.single (sc xc) wx
  obtain ⟨k,hk,rfl⟩ := q.single (sc yc) wy
  obtain ⟨n,edge⟩ := single_binary.mp e
  obtain ⟨b,c,d,u,v⟩ := q.valid.seed a ha k hk edge
  have ne : b ≠ c := by
    rintro rfl
    exact n (q.valid.unique _ _ _ _ _ u v).1
  have pack : Bundle s {b,c} d := by
    refine ⟨insert_nonempty _ _,(card_pair ne).le,?_⟩
    intro t ht
    simp only [mem_insert,mem_singleton] at ht
    rcases ht with rfl | rfl
    · exact ⟨a,u⟩
    exact ⟨k,v⟩
  have mem : ∀ t ∈ ({b,c} : Finset α), ∃ a, s.mark t a d ∧ ({a} : Finset α) ∈ C := by
    intro t ht
    simp only [mem_insert,mem_singleton] at ht
    rcases ht with rfl | rfl
    · exact ⟨a,u,xc⟩
    exact ⟨k,v,yc⟩
  have p := single_plan o pack mem fit
  refine ⟨_,_,_,p,p.pair_modes q.valid o tiny ?_ ?_ ?_⟩
  · simpa [CycleCost] using cost
  · intro t ht
    rw [mem_singleton.mp ht,card_pair ne]
  · simp

end Tuza.Overlap
