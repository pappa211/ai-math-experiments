import Overlap.Replace

/-! Reversal is simultaneous. In particular, all releases still pending
on return from the recursive call avoid every cycle token. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α] {s : Scheme α}
variable {V C S N L D H A : Finset (Finset α)} {x y z t r : Finset α}
variable {W : Finset α → ℕ} {F : Finset α → Finset α}
variable {a b c d k j : α} {E P : Finset α}
variable {w : ℕ} {U R Y : Finset (Finset α)} {K : Finset α}

theorem Board.restore_hits (q : Board s V W F) (sc : C ⊆ V) (o : OddCore (binaryGraph s) C)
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

theorem PlanB.pending_clear (p : PlanB s C N d F w) (q : Board s V W F)
    (sol : Return s (afterSet V C N) (afterCost N W w) (afterSlots N C F) S E P) :
    Disjoint E (touched V) := by
  apply disjoint_left.mpr
  intro b hb
  obtain ⟨a,e,m,h,_⟩ := sol.pending _ hb
  exact q.unused _ _ _ m (p.previous q (q.valid.target _ _ _ m) h).1

theorem PlanB.pending_new (p : PlanB s C N d F w) (q : Board s V W F) (sc : C ⊆ V)
    (sol : Return s (afterSet V C N) (afterCost N W w) (afterSlots N C F) S E P)
    (un : U ⊆ N) : Disjoint E (touched U) := by
  apply disjoint_left.mpr
  intro b hb h
  obtain ⟨a,e,m,h',_⟩ := sol.pending _ hb
  exact (p.next q sc).unused _ _ _ m h' (touched_sub (un.trans subset_union_right) h)

theorem PlanB.return_hits (p : PlanB s C N d F w) (q : Board s V W F) (sc : C ⊆ V)
    (o : OddCore (binaryGraph s) C)
    (sol : Return s (afterSet V C N) (afterCost N W w) (afterSlots N C F) S E P)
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

theorem PlanB.return_slots (p : PlanB s C N d F w) (q : Board s V W F) (sc : C ⊆ V)
    (sol : Return s (afterSet V C N) (afterCost N W w) (afterSlots N C F) S E P)
    (rest : R ⊆ V \ C) (rs : R ⊆ S) (us : U ⊆ S) (m : Mode s C N d W w U L K) :
    ∀ T ∈ s.triples, ∃ a ∈ T, ∃ x ∈ V, a ∈ F x ∧ x ∉ R ∪ L := by
  intro T ht
  obtain ⟨a,ha,x,hx,k,n⟩ := sol.slots T ht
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

theorem PlanB.return_pending (p : PlanB s C N d F w) (q : Board s V W F) (sc : C ⊆ V)
    (sol : Return s (afterSet V C N) (afterCost N W w) (afterSlots N C F) S E P)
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
    rw [(p.bundles _ (un h)).label q.valid u]
    exact paid ⟨x,h⟩
  obtain ⟨a,h,ac⟩ := p.current b (touched_sub un hu)
  obtain ⟨x,hx,_⟩ := mem_biUnion.mp hu
  exact ⟨a,d,h,sc ac,fun g => (mem_union.mp g).elim (fun u => (mem_sdiff.mp (rest u)).2 ac)
    (m.blocked _ hu a h),paid ⟨x,hx⟩⟩

end Tuza.Overlap
