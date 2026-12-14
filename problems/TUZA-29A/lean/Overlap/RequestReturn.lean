import Overlap.RequestPlan

/-! Reconstruction for A, including unselected slots of fully retired
cycles. Clauses on different choices may remain dormant until needed. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α] {s : Scheme α}
variable {V C S N L D H A : Finset (Finset α)} {x y z t r : Finset α}
variable {W : Finset α → ℕ} {F : Finset α → Finset α}
variable {a b c d k j : α} {E P : Finset α}
variable {w : ℕ} {U R Y : Finset (Finset α)} {K : Finset α}

theorem RBoard.restore_hits (q : RBoard s V W F) (sc : C ⊆ V) (o : OddCore (binaryGraph s) C)
    (rest : R ⊆ V \ C) (sub : L ⊆ C) (st : Stable (binaryGraph s) L)
    (free : Disjoint E (touched V)) (old : Respects s.clauses (touched R ∪ E)) :
    Respects s.clauses (touched (R ∪ L) ∪ E) := by
  intro M hm h
  obtain ⟨a,ha,miss⟩ := not_subset.mp (old _ hm)
  have notE : a ∉ E := fun g => miss (mem_union_right _ g)
  obtain ⟨x,hx,ax⟩ := mem_biUnion.mp ((mem_union.mp (h ha)).resolve_right notE)
  have lx : x ∈ L := (mem_union.mp hx).resolve_left
    (fun g => miss (mem_union_left _ (mem_biUnion.mpr ⟨x,g,ax⟩)))
  obtain ⟨y,yc,_,b,by',bm,e⟩ := q.saturated sc o (sub lx) ax hm ha
  have nv := disjoint_right.mp free (show b ∈ touched V from mem_biUnion.mpr ⟨y,sc yc,by'⟩)
  obtain ⟨z,hz,bz⟩ := mem_biUnion.mp ((mem_union.mp (h bm)).resolve_right nv)
  have zv := union_subset (rest.trans sdiff_subset) (sub.trans sc) hz
  have eq := q.ne (sc yc) zv by' bz
  subst z
  rcases mem_union.mp hz with h | h
  · exact (mem_sdiff.mp (rest h)).2 yc
  exact st _ lx _ h e

theorem RPlan.pending_clear (p : RPlan s C N d F w) (q : RBoard s V W F)
    (sol : RReturn s (afterSet V C N) (afterCost N W w) (afterSlots N C F) S E P) :
    Disjoint E (touched V) := by
  apply disjoint_left.mpr
  intro b hb
  obtain ⟨a,e,m,h,_⟩ := sol.pending _ hb
  exact q.unused _ _ _ m (p.previous q (q.valid.target _ _ _ m) h).1

theorem RPlan.pending_new (p : RPlan s C N d F w) (q : RBoard s V W F) (sc : C ⊆ V)
    (sol : RReturn s (afterSet V C N) (afterCost N W w) (afterSlots N C F) S E P)
    (un : U ⊆ N) : Disjoint E (touched U) := by
  apply disjoint_left.mpr
  intro b hb h
  obtain ⟨a,e,m,h',_⟩ := sol.pending _ hb
  exact (p.next q sc).unused _ _ _ m h' (touched_sub (un.trans subset_union_right) h)

theorem RPlan.return_hits (p : RPlan s C N d F w) (q : RBoard s V W F) (sc : C ⊆ V)
    (o : OddCore (binaryGraph s) C)
    (sol : RReturn s (afterSet V C N) (afterCost N W w) (afterSlots N C F) S E P)
    (rest : R ⊆ V \ C) (rs : R ⊆ S) (us : U ⊆ S) (un : U ⊆ N)
    (m : Mode s C N d W w U L K) :
    Respects s.clauses (touched (R ∪ L) ∪ (E ∪ touched U)) := by
  have free : Disjoint (E ∪ touched U) (touched V) :=
    disjoint_union_left.mpr ⟨p.pending_clear q sol,(p.clear q sc).mono_left (touched_sub un)⟩
  apply q.restore_hits sc o rest m.sub m.stable free
  intro M hm sub
  apply sol.hits M hm
  intro a ha
  rcases mem_union.mp (sub ha) with h | h
  · exact mem_union_left _ (touched_sub rs h)
  rcases mem_union.mp h with h | h
  · exact mem_union_right _ h
  exact mem_union_left _ (touched_sub us h)

theorem RPlan.return_slots (p : RPlan s C N d F w) (q : RBoard s V W F) (sc : C ⊆ V)
    (sol : RReturn s (afterSet V C N) (afterCost N W w) (afterSlots N C F) S E P)
    (rest : R ⊆ V \ C) (rs : R ⊆ S) (us : U ⊆ S) (un : U ⊆ N) (m : Mode s C N d W w U L K)
    (off : U = ∅ → ∀ x ∈ L, W x = 6) :
    ∀ T ∈ s.triples, T ⊆ V.biUnion F → ∃ a ∈ T, ∃ x ∈ V, a ∈ F x ∧ x ∉ R ∪ L := by
  intro T ht covered
  by_cases keep : T ⊆ (afterSet V C N).biUnion (afterSlots N C F)
  · obtain ⟨a,ha,x,hx,k,n⟩ := sol.slots T ht keep
    rcases mem_union.mp hx with h | h
    · obtain ⟨mem,out⟩ := mem_sdiff.mp h
      rw [afterSlots,if_neg (disjoint_left.mp (p.fresh q sc) mem)] at k
      exact ⟨a,ha,x,mem,k,fun g => (mem_union.mp g).elim (fun u => n (rs u)) (fun u => out (m.sub u))⟩
    rw [afterSlots,if_pos h] at k
    obtain ⟨y,yc,g⟩ := mem_biUnion.mp k
    have ne : U ≠ N := fun e => n (us (e.symm ▸ h))
    refine ⟨a,ha,y,sc yc,g,?_⟩
    intro hy
    rcases mem_union.mp hy with u | u
    · exact (mem_sdiff.mp (rest u)).2 yc
    exact notMem_empty a ((card_eq_zero.mp (q.slot_bound (sc yc) (m.absent ne _ u))) ▸ g)
  obtain ⟨a,ha,n⟩ := not_subset.mp keep
  obtain ⟨x,hx,h⟩ := mem_biUnion.mp (covered ha)
  have xc : x ∈ C := by
    by_contra miss
    apply n
    refine mem_biUnion.mpr ⟨x,mem_union_left _ (mem_sdiff.mpr ⟨hx,miss⟩),?_⟩
    rwa [afterSlots,if_neg (disjoint_left.mp (p.fresh q sc) hx)]
  have empty : N = ∅ := by
    apply eq_empty_of_forall_notMem
    intro y hy
    apply n
    refine mem_biUnion.mpr ⟨y,mem_union_right _ hy,?_⟩
    rw [afterSlots,if_pos hy]
    exact mem_biUnion.mpr ⟨x,xc,h⟩
  have none : U = ∅ := by
    by_contra ne
    obtain ⟨u,hu⟩ := nonempty_iff_ne_empty.mpr ne
    exact notMem_empty _ (empty ▸ un hu)
  refine ⟨a,ha,x,hx,h,?_⟩
  intro g
  rcases mem_union.mp g with u | u
  · exact (mem_sdiff.mp (rest u)).2 xc
  exact notMem_empty _ ((card_eq_zero.mp (q.slot_bound hx (off none _ u))) ▸ h)

theorem RPlan.return_pending (p : RPlan s C N d F w) (q : RBoard s V W F) (sc : C ⊆ V)
    (sol : RReturn s (afterSet V C N) (afterCost N W w) (afterSlots N C F) S E P)
    (rest : R ⊆ V \ C) (rs : R ⊆ S) (un : U ⊆ N) (both : S ⊆ R ∪ U)
    (m : Mode s C N d W w U L K) :
    ∀ b ∈ E ∪ touched U, ∃ a e, s.mark b a e ∧ ({a} : Finset α) ∈ V ∧
      ({a} : Finset α) ∉ R ∪ L ∧ (e ∈ P ∪ K ∨ Bonus s (R ∪ L) e) := by
  have paid : U.Nonempty → d ∈ P ∪ K ∨ Bonus s (R ∪ L) d := by
    intro nz
    rcases m.leg nz with h | ⟨x,h,u⟩
    · exact Or.inl (mem_union_right _ h)
    exact Or.inr ⟨x,mem_union_right _ h,u⟩
  intro b hb
  rcases mem_union.mp hb with he | hu
  · obtain ⟨a,e,h,k,n,g⟩ := sol.pending _ he
    obtain ⟨mem,out⟩ := p.previous q (q.valid.target _ _ _ h) k
    refine ⟨a,e,h,mem,fun g => (mem_union.mp g).elim (fun u => n (rs u)) (fun u => out (m.sub u)),?_⟩
    rcases g with h | ⟨x,hx,u⟩
    · exact Or.inl (mem_union_left _ h)
    rcases mem_union.mp (both hx) with h | h
    · exact Or.inr ⟨x,mem_union_left _ h,u⟩
    rw [(p.bundles _ (un h)).labelReq q.valid u]
    exact paid ⟨x,h⟩
  obtain ⟨a,h,ac⟩ := p.current b (touched_sub un hu)
  obtain ⟨x,hx,_⟩ := mem_biUnion.mp hu
  exact ⟨a,d,h,sc ac,fun g => (mem_union.mp g).elim (fun u => (mem_sdiff.mp (rest u)).2 ac)
    (m.blocked _ hu a h),paid ⟨x,hx⟩⟩


theorem RPlan.restore (p : RPlan s C N d F w) (q : RBoard s V W F) (sc : C ⊆ V)
    (o : OddCore (binaryGraph s) C) (modes : RModes s C N d W w)
    (sm : RSolvable s (afterSet V C N) (afterCost N W w) (afterSlots N C F)) :
    RSolvable s V W F := by
  obtain ⟨S,E,P,sol⟩ := sm
  let R := S \ N
  let U := S ∩ N
  have us : U ⊆ S := inter_subset_left
  have un : U ⊆ N := inter_subset_right
  have rs : R ⊆ S := sdiff_subset
  have rest : R ⊆ V \ C := by
    intro x hx
    obtain ⟨xs,n⟩ := mem_sdiff.mp hx
    exact (mem_union.mp (sol.sub xs)).resolve_right n
  have both : S ⊆ R ∪ U := by
    intro x hx
    by_cases h : x ∈ N
    · exact mem_union_right _ (mem_inter.mpr ⟨hx,h⟩)
    exact mem_union_left _ (mem_sdiff.mpr ⟨hx,h⟩)
  obtain ⟨L,K,m,off⟩ := modes U un
  refine ⟨R ∪ L,E ∪ touched U,P ∪ K,union_subset (rest.trans sdiff_subset) (m.sub.trans sc),
    p.return_hits q sc o sol rest rs us un m,p.return_slots q sc sol rest rs us un m off,
    p.return_pending q sc sol rest rs un both m,?_⟩
  have dis : Disjoint R L := disjoint_left.mpr fun _ h k => (mem_sdiff.mp (rest h)).2 (m.sub k)
  rw [card_union_of_disjoint dis,card_union_of_disjoint (p.pending_new q sc sol un)]
  have sz := (card_le_card both).trans (card_union_le _ _)
  have pks := card_union_le P K
  have pe := p.sum q sc
  have le := sol.saves
  have cost := m.cost
  omega

def RReduces (s : Scheme α) (C : Finset (Finset α)) (W : Finset α → ℕ)
    (F : Finset α → Finset α) : Prop :=
  ∃ N d w, RPlan s C N d F w ∧ RModes s C N d W w

theorem RBoard.induct (q : RBoard s V W F)
    (step : ∀ Z W' F', RBoard s Z W' F' → ∀ M ⊆ Z, OddCore (binaryGraph s) M →
      Tiny W' (endsOf M W') → RReduces s M W' F') : RSolvable s V W F := by
  classical
  suffices go : ∀ n : ℕ, ∀ (Z : Finset (Finset α)) W' F', Z.card = n → RBoard s Z W' F' → RSolvable s Z W' F' by
    exact go V.card V W F rfl q
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro Z W' F' size r
    by_contra no
    obtain ⟨C,sc,o,tiny⟩ := r.obstruction no
    obtain ⟨N,d,w,p,modes⟩ := step Z W' F' r C sc o tiny
    have ns := p.decrease sc
    rw [size] at ns
    exact no (p.restore r sc o modes (ih _ ns _ _ _ rfl (p.next r sc)))

end Tuza.Overlap
