import Overlap.RequestCosts

/-! Complete induction on the current choices, allowing the empty
replacement and repeated propagation. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α] {s : Scheme α}
variable {V C S N L D H A : Finset (Finset α)} {x y z t r : Finset α}
variable {W : Finset α → ℕ} {F : Finset α → Finset α}
variable {a b c d k j : α} {E P : Finset α}
variable {w : ℕ} {U R Y : Finset (Finset α)} {K : Finset α}

theorem req_none (o : OddCore (binaryGraph s) C) (tiny : Tiny W (endsOf C W))
    (cost : CycleCost C N W w) (d : α) :
    ∃ L K, Mode s C N d W w ∅ L K ∧ ((∅ : Finset (Finset α)) = ∅ → ∀ x ∈ L, W x = 6) := by
  have size : (endsOf C W).card ≤ 2 * 1 := by
    rcases tiny with h | ⟨h,_⟩ <;> omega
  obtain ⟨L,sub,st,sep,le⟩ := o.avoid (filter_subset _ _) (by decide : 0 < 1) size
  have sp : ∀ x ∈ L, W x = 6 := by
    intro x hx
    by_contra n
    exact disjoint_right.mp sep hx (mem_filter.mpr ⟨sub hx,n⟩)
  refine ⟨L,∅,⟨sub,st,?_,fun _ => sp,fun h => (Finset.not_nonempty_empty h).elim,?_⟩,fun _ => sp⟩
  · simp [touched]
  unfold CycleCost at cost
  simp only [card_empty]
  omega

theorem RPlan.block_list (p : RPlan s C N d F w) (v : s.Requests) (un : U ⊆ N) :
    ∃ D ⊆ C, D.card ≤ (touched U).card ∧
      ∀ b ∈ touched U, ∀ a, s.mark b a d → ({a} : Finset α) ∈ D := by
  have find : ∀ b ∈ touched U, ∃ x ∈ C, ∀ a, s.mark b a d → x = {a} := by
    intro b hb
    obtain ⟨a,h,ac⟩ := p.current b (touched_sub un hb)
    exact ⟨{a},ac,fun k g => congrArg (fun i => ({i} : Finset α)) (v.unique _ _ _ _ _ h g).1⟩
  choose! f hf using find
  refine ⟨(touched U).image f,?_,card_image_le,?_⟩
  · intro y hy
    obtain ⟨b,hb,rfl⟩ := mem_image.mp hy
    exact (hf _ hb).1
  intro b hb a m
  exact mem_image.mpr ⟨b,hb,(hf _ hb).2 _ m⟩

theorem RPlan.pair_modes (p : RPlan s C N d F w) (v : s.Requests)
    (o : OddCore (binaryGraph s) C) (tiny : Tiny W (endsOf C W))
    (cost : CycleCost C N W w) (two : ∀ x ∈ N, x.card = 2)
    (many : 2 ≤ N.card → ∀ x ∈ C, W x = 6) :
    RModes s C N d W w := by
  intro U un
  by_cases empty : U = ∅
  · subst U
    exact req_none o tiny cost d
  have pos := card_pos.mpr (nonempty_iff_ne_empty.mpr empty)
  have size := touched_count p.apart un two
  obtain ⟨D,sc,cap,blocks⟩ := p.block_list v un
  obtain ⟨L,sub,st,sep,le⟩ := o.avoid sc pos (cap.trans size.le)
  refine ⟨L,{d},⟨sub,st,?_,?_,fun _ => Or.inl (mem_singleton_self _),?_⟩,fun h => (empty h).elim⟩
  · exact fun b hb a m => disjoint_left.mp sep (blocks b hb a m)
  · intro n x hx
    have lt := card_lt_card (show U ⊂ N from ⟨un,fun sub' => n (Subset.antisymm un sub')⟩)
    exact many (by omega) _ (sub hx)
  rw [card_singleton]
  unfold CycleCost at cost
  omega


theorem RBoard.pair_step (q : RBoard s V W F) (sc : C ⊆ V) (o : OddCore (binaryGraph s) C)
    (tiny : Tiny W (endsOf C W)) (adj : ∃ x ∈ arms C W, ∃ y ∈ arms C W, (binaryGraph s).Adj x y)
    (fit : w ≤ 2 ∧ slotProfile s w (C.biUnion F))
    (cost : (∑ x ∈ C, W x) + 6 ≤ 6 * C.card + w) : RReduces s C W F := by
  obtain ⟨x,hx,y,hy,e⟩ := adj
  obtain ⟨xc,wx⟩ := mem_filter.mp hx
  obtain ⟨yc,wy⟩ := mem_filter.mp hy
  obtain ⟨a,ha,rfl⟩ := q.single (sc xc) wx
  obtain ⟨k,hk,rfl⟩ := q.single (sc yc) wy
  obtain ⟨n,edge⟩ := single_binary.mp e
  obtain ⟨b,c,d,u,v,miss⟩ := q.valid.seed a ha k hk edge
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
  have size := o.size
  have p : RPlan s C {{b,c}} d F w := by
    refine ⟨by rw [card_singleton]; omega,?_,?_,?_,fun _ => fit,?_⟩
    · intro i hi j hj g
      exact (g ((mem_singleton.mp hi).trans (mem_singleton.mp hj).symm)).elim
    · intro i hi
      rwa [mem_singleton.mp hi]
    · intro i hi
      exact mem i (by simpa [touched] using hi)
    intro t ht i j hi hj h
    rw [mem_singleton.mp ht] at hi hj
    have diff : i ≠ j := by
      rintro rfl
      have le := q.valid.arity _ h
      simp at le
    simp only [mem_insert,mem_singleton] at hi hj
    rcases hi with rfl | rfl <;> rcases hj with rfl | rfl
    · exact diff rfl
    · exact miss h
    · rw [pair_comm] at h
      exact miss h
    exact diff rfl
  refine ⟨_,_,_,p,p.pair_modes q.valid o tiny ?_ ?_ ?_⟩
  · simpa [CycleCost] using cost
  · intro t ht
    rw [mem_singleton.mp ht,card_pair ne]
  · simp


theorem RBoard.reduce (q : RBoard s V W F) (sc : C ⊆ V)
    (o : OddCore (binaryGraph s) C) (tiny : Tiny W (endsOf C W)) : RReduces s C W F := by
  have count := arm_counts C W
  have three := o.size
  have pos : 0 < (endsOf C W).card := by
    by_contra n
    have all : ∀ x ∈ C, W x = 6 := by
      intro x hx
      by_contra miss
      exact n (card_pos.mpr ⟨x,mem_filter.mpr ⟨hx,miss⟩⟩)
    obtain ⟨x,hx⟩ := o.some
    have lo := q.must_low sc o hx (fun _ h => all _ (mem_erase.mp h).2)
    rw [all _ hx] at lo
    omega
  by_cases one : (endsOf C W).card = 1
  · obtain ⟨w,low,fit,cost⟩ := q.feeOne sc o one
    exact q.pair_step sc o tiny (o.adjacent (filter_subset _ _) (by omega)) ⟨low,fit⟩ cost
  have two : (endsOf C W).card = 2 := by
    rcases tiny with h | ⟨h,_⟩ <;> omega
  obtain ⟨big,cost | ⟨w,low,fit,cost⟩⟩ := q.feeTwo sc o two tiny
  · obtain ⟨x,hx⟩ := card_pos.mp (show 0 < (arms C W).card by omega)
    obtain ⟨h,wx⟩ := mem_filter.mp hx
    obtain ⟨a,_⟩ := q.single (sc h) wx
    have p : RPlan s C ∅ a F 0 := by
      refine ⟨by rw [card_empty]; omega,?_,?_,?_,?_,?_⟩
      · intro t ht; exact (notMem_empty _ ht).elim
      · simp
      · simp [touched]
      · simp
      · intro t ht; exact (notMem_empty _ ht).elim
    refine ⟨_,_,_,p,?_⟩
    intro U un
    rw [subset_empty.mp un]
    exact req_none o tiny (by simpa [CycleCost] using cost) a
  exact q.pair_step sc o tiny (o.adjacent (filter_subset _ _) (by omega)) ⟨low,fit⟩ cost

theorem RBoard.solve (q : RBoard s V W F) : RSolvable s V W F :=
  q.induct (fun _ _ _ r _ sc o tiny => r.reduce sc o tiny)

end Tuza.Overlap
