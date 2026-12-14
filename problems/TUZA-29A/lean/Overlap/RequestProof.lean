import Overlap.RequestSteps

/-! Weighted selection for the requests in A. Every restriction is
respected, every released base has its required spoke and leg bought,
and the original variables yield the collective target. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α] {s : Scheme α}
variable {V C S N L D H A : Finset (Finset α)} {x y z t r : Finset α}
variable {W : Finset α → ℕ} {F : Finset α → Finset α}
variable {a b c d k j : α} {E P : Finset α}
variable {w : ℕ} {U R Y : Finset (Finset α)} {K : Finset α}

def requestW (s : Scheme α) (x : Finset α) :=
  if x ⊆ s.spokes then 6 else if x ⊆ pairedSlots s.triples then 3 else 4

structure Scheme.ASolution (s : Scheme α) (sel paid : Finset α) : Prop where
  allowed : sel ⊆ s.vars
  hits : Respects s.clauses sel
  bare : Respects s.triples sel
  release : ∀ b a d, s.mark b a d → b ∈ sel → a ∉ sel ∧ d ∈ paid
  saves : 6 * s.spokes.card + 4 * s.high.card + 12 * paid.card ≤
    12 * sel.card + (pairedSlots s.triples).card

theorem units_no_reserved (v : s.Requests) (hb : b ∈ s.bases) : b ∉ touched (units s) := by
  intro h
  obtain ⟨x,hx,hb'⟩ := mem_biUnion.mp h
  exact disjoint_left.mp v.kinds.2 (units_under hx hb') hb

theorem request_board (v : s.Requests) : RBoard s (units s) (requestW s) (initialF s) := by
  refine ⟨v,?_,?_,?_,?_,?_,?_⟩
  · intro x hx y hy ne
    obtain ⟨a,_,rfl⟩ := mem_image.mp hx
    obtain ⟨b,_,rfl⟩ := mem_image.mp hy
    exact disjoint_left.mpr fun _ h k => ne (congrArg (fun t => ({t} : Finset α))
      ((mem_singleton.mp h).symm.trans (mem_singleton.mp k)))
  · intro x hx
    exact Or.inl (by
      obtain ⟨a,h,rfl⟩ := mem_image.mp hx
      exact ⟨a,h,rfl⟩)
  · intro x hx
    obtain ⟨a,_,rfl⟩ := mem_image.mp hx
    by_cases g : a ∈ pairedSlots s.triples <;> simp [UnitSpoke,requestW,g]
  · intro x hx
    obtain ⟨a,_,rfl⟩ := mem_image.mp hx
    by_cases h : a ∈ s.spokes
    · simp [initialF,requestW,h]
    by_cases g : a ∈ pairedSlots s.triples
    · have eq : ({a} : Finset α) ∩ pairedSlots s.triples = {a} :=
        inter_eq_left.mpr (singleton_subset_iff.mpr g)
      simp [initialF,requestW,h,g,slotProfile,Profile,eq]
    have eq : ({a} : Finset α) ∩ pairedSlots s.triples = ∅ :=
      disjoint_iff_inter_eq_empty.mp (by simpa)
    simp [initialF,requestW,h,g,slotProfile,Profile,eq]
  · exact fun b a d m _ => units_no_reserved v ((v.domain b).mpr ⟨a,d,m⟩)
  intro x hx a b ha hb mem
  obtain ⟨c,_,rfl⟩ := mem_image.mp hx
  have size := v.arity _ mem
  rw [mem_singleton.mp ha,mem_singleton.mp hb] at size
  simp at size

theorem request_weight (v : s.Requests) :
    (∑ x ∈ units s, requestW s x) + (pairedSlots s.triples).card =
    6 * s.spokes.card + 4 * s.high.card := by
  have inj : Set.InjOn (fun a => ({a} : Finset α)) (↑(s.spokes ∪ s.high) : Set α) :=
    fun _ _ _ _ h => singleton_inj.mp h
  have left : ∀ a ∈ s.spokes, requestW s {a} = 6 := fun _ h => if_pos (singleton_subset_iff.mpr h)
  have right : ∀ a ∈ s.high, requestW s {a} + (if a ∈ pairedSlots s.triples then 1 else 0) = 4 := by
    intro a h
    have n := disjoint_right.mp v.kinds.1 h
    by_cases k : a ∈ pairedSlots s.triples <;> simp [requestW,k,n]
  have sub : pairedSlots s.triples ⊆ s.high := by
    intro a ha
    obtain ⟨T,hT,h⟩ := mem_biUnion.mp (paired_subset ha)
    exact (v.slots _ hT).1 h
  have eq : s.high.filter (fun a => a ∈ pairedSlots s.triples) = pairedSlots s.triples := by
    ext a
    exact mem_filter.trans ⟨And.right,fun h => ⟨sub h,h⟩⟩
  have h := sum_congr rfl right
  rw [sum_add_distrib,← sum_filter,eq,sum_const,sum_const,smul_eq_mul,smul_eq_mul,mul_one] at h
  rw [units,sum_image inj,sum_union v.kinds.1,sum_congr rfl left,sum_const,smul_eq_mul]
  omega

theorem request_size (v : s.Requests) (ss : S ⊆ units s) : (touched S).card = S.card := by
  have d : (↑S : Set (Finset α)).PairwiseDisjoint id :=
    fun _ h _ k => (request_board v).apart _ (ss h) _ (ss k)
  have one : ∀ x ∈ S, (id x).card = 1 := by
    intro x hx
    obtain ⟨a,_,rfl⟩ := mem_image.mp (ss hx)
    exact card_singleton a
  rw [touched,card_biUnion d,sum_congr rfl one,sum_const,smul_eq_mul,mul_one]

theorem request_result (v : s.Requests)
    (r : RReturn s (units s) (requestW s) (initialF s) S E P) :
    s.ASolution (touched S ∪ E) P := by
  have bases : E ⊆ s.bases := by
    intro b hb
    obtain ⟨a,d,m,_⟩ := r.pending b hb
    exact (v.domain b).mpr ⟨a,d,m⟩
  have original : touched S ⊆ s.spokes ∪ s.high := by
    intro a ha
    obtain ⟨x,hx,g⟩ := mem_biUnion.mp ha
    exact units_under (r.sub hx) g
  refine ⟨union_subset_union original bases,r.hits,?_,?_,?_⟩
  · intro M hm sub
    have covered : M ⊆ (units s).biUnion (initialF s) := by
      intro a ha
      have h := (v.slots _ hm).1 ha
      have n := disjoint_right.mp v.kinds.1 h
      exact mem_biUnion.mpr ⟨{a},mem_image.mpr ⟨a,mem_union_right _ h,rfl⟩,by simp [initialF,n]⟩
    obtain ⟨a,ha,x,hx,h,n⟩ := r.slots M hm covered
    have no : a ∉ E := fun g => disjoint_left.mp v.kinds.2
      (mem_union_right _ ((v.slots _ hm).1 ha)) (bases g)
    have unit := (unit_mem r.sub).mp ((mem_union.mp (sub ha)).resolve_right no)
    obtain ⟨b,_,rfl⟩ := mem_image.mp hx
    unfold initialF at h
    split at h
    · exact notMem_empty _ h
    rw [mem_singleton.mp h] at unit
    exact n unit
  · intro b a d m hb
    have base := (v.domain b).mpr ⟨a,d,m⟩
    have eb := (mem_union.mp hb).resolve_left (fun g => disjoint_right.mp v.kinds.2 base (original g))
    obtain ⟨k,e,h,_,n,pay⟩ := r.pending _ eb
    obtain ⟨rfl,rfl⟩ := v.unique _ _ _ _ _ h m
    refine ⟨?_,?_⟩
    · intro g
      rcases mem_union.mp g with u | u
      · exact n ((unit_mem r.sub).mp u)
      exact disjoint_left.mp v.kinds.2 (mem_union_left _ (v.target _ _ _ m)) (bases u)
    rcases pay with h | ⟨x,hx,bu⟩
    · exact h
    obtain ⟨c,hc⟩ := bu.present
    exact (disjoint_left.mp v.kinds.2 (units_under (r.sub hx) hc) (bu.baseReq v hc)).elim
  have ds := v.kinds.2.mono original bases
  rw [card_union_of_disjoint ds,request_size v r.sub]
  have le := r.saves
  have eq := request_weight v
  omega


theorem solve_requests (v : s.Requests) : ∃ sel paid, s.ASolution sel paid := by
  obtain ⟨S,E,P,r⟩ := (request_board v).solve
  exact ⟨_,_,request_result v r⟩

end Tuza.Overlap
