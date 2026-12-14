import Overlap.CoreTriangle

/-! Start with a singleton for every spoke or bare side. No bundle is
present initially, so every pending release must have an actual payment. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α] {s : Scheme α}
variable {V C S N L D H A : Finset (Finset α)} {x y z t r : Finset α}
variable {W : Finset α → ℕ} {F : Finset α → Finset α}
variable {a b c d k j : α} {E P : Finset α}
variable {w : ℕ} {U R Y : Finset (Finset α)} {K : Finset α}

def units (s : Scheme α) := (s.spokes ∪ s.high).image (fun a => ({a} : Finset α))
def initialW (s : Scheme α) (x : Finset α) := if x ⊆ s.spokes then 6 else 4
def initialF (s : Scheme α) (x : Finset α) := if x ⊆ s.spokes then ∅ else x

theorem units_under (hx : x ∈ units s) : x ⊆ s.spokes ∪ s.high := by
  obtain ⟨a,h,rfl⟩ := mem_image.mp hx
  exact singleton_subset_iff.mpr h

theorem units_no_base (v : s.Valid) (hb : b ∈ s.bases) : b ∉ touched (units s) := by
  intro h
  obtain ⟨x,hx,hb'⟩ := mem_biUnion.mp h
  exact disjoint_left.mp v.kinds.2 (units_under hx hb') hb

theorem initial_board (v : s.Valid) : Board s (units s) (initialW s) (initialF s) := by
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
    simp [UnitSpoke,initialW]
  · intro x hx
    obtain ⟨a,_,rfl⟩ := mem_image.mp hx
    by_cases h : a ∈ s.spokes <;> simp [initialW,initialF,h,WeightSlots]
  · intro a h
    have n := disjoint_right.mp v.kinds.1 h
    exact ⟨{a},mem_image.mpr ⟨a,mem_union_right _ h,rfl⟩,by simp [initialF,n]⟩
  exact fun b a d m _ => units_no_base v ((v.domain b).mpr ⟨a,d,m⟩)

theorem unit_weight (v : s.Valid) :
    (∑ x ∈ units s, initialW s x) = 6 * s.spokes.card + 4 * s.high.card := by
  have inj : Set.InjOn (fun a => ({a} : Finset α)) (↑(s.spokes ∪ s.high) : Set α) :=
    fun _ _ _ _ h => singleton_inj.mp h
  have left : ∀ a ∈ s.spokes, initialW s {a} = 6 := fun _ h => if_pos (singleton_subset_iff.mpr h)
  have right : ∀ a ∈ s.high, initialW s {a} = 4 :=
    fun _ h => if_neg (fun sub => disjoint_right.mp v.kinds.1 h (singleton_subset_iff.mp sub))
  rw [units,sum_image inj,sum_union v.kinds.1,sum_congr rfl left,sum_congr rfl right,
    sum_const,sum_const,smul_eq_mul,smul_eq_mul,mul_comm,mul_comm _ 4]

theorem unit_mem (ss : S ⊆ units s) : a ∈ touched S ↔ ({a} : Finset α) ∈ S := by
  constructor
  · intro h
    obtain ⟨x,hx,k⟩ := mem_biUnion.mp h
    obtain ⟨b,_,rfl⟩ := mem_image.mp (ss hx)
    rwa [mem_singleton.mp k]
  exact fun h => mem_biUnion.mpr ⟨_,h,mem_singleton_self _⟩

theorem unit_size (v : s.Valid) (ss : S ⊆ units s) : (touched S).card = S.card := by
  have d : (↑S : Set (Finset α)).PairwiseDisjoint id :=
    fun _ h _ k => (initial_board v).apart _ (ss h) _ (ss k)
  have one : ∀ x ∈ S, (id x).card = 1 := by
    intro x hx
    obtain ⟨a,_,rfl⟩ := mem_image.mp (ss hx)
    exact card_singleton a
  rw [touched,card_biUnion d,sum_congr rfl one,sum_const,smul_eq_mul,mul_one]

theorem to_solution (v : s.Valid)
    (r : Return s (units s) (initialW s) (initialF s) S E P) :
    s.Solution (touched S ∪ E) P := by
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
    obtain ⟨a,ha,x,hx,h,n⟩ := r.slots M hm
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
    exact (disjoint_left.mp v.kinds.2 (units_under (r.sub hx) hc) (bu.base v hc)).elim
  have ds := v.kinds.2.mono original bases
  rw [card_union_of_disjoint ds,unit_size v r.sub,← unit_weight v]
  exact r.saves

/-- Unconditional solution of the finite scheme. -/
theorem solve_schemes : SchemeRounding.{u} := by
  intro α _ s v
  obtain ⟨S,E,P,r⟩ := (initial_board v).solve
  exact ⟨_,_,to_solution v r⟩

end Tuza.Overlap
