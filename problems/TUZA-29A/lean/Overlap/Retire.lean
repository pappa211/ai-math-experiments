import Overlap.Splice

/-! Retire a set of independent spokes together with their terminal
neighbors. A restriction lost on deletion is satisfied by that deletion. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α]
variable {G : SimpleGraph α} {U R S T C : Finset α} {x y z w : α}
variable {L K : Finset (Finset α)}

variable {A H D : Finset α} {wt : α → ℕ}
variable {β : Type*} [DecidableEq β] {B : Finset (Finset β)} {owner : β → α}

def remain (B : Finset (Finset β)) (owner : β → α) (R : Finset α) :=
  B.filter (fun T => ∀ t ∈ T, owner t ∉ R)

theorem load_mono {D E : Finset β} (sub : D ⊆ E) (owner : β → α) (x : α) :
    loadAt owner D x ≤ loadAt owner E x :=
  card_le_card (filter_subset_filter _ sub)

theorem SlotData.retire (s : SlotData H B owner wt) (R : Finset α) :
    SlotData (H \ R) (remain B owner R) owner wt := by
  have sub : remain B owner R ⊆ B := filter_subset _ _
  refine ⟨fun _ h _ k => s.distinct _ (sub h) _ (sub k),fun _ h => s.sizes _ (sub h),?_,?_⟩
  · intro t ht
    have ins := s.inside _ (touched_sub sub ht)
    obtain ⟨T,hT,ht⟩ := mem_biUnion.mp ht
    exact mem_sdiff.mpr ⟨ins,(mem_filter.mp hT).2 t ht⟩
  intro x hx
  have val := s.valid x (mem_sdiff.mp hx).1
  have m := load_mono (touched_sub sub) owner x
  have n : loadAt owner (pairedSlots (remain B owner R)) x ≤ loadAt owner (pairedSlots B) x :=
    load_mono (touched_sub (filter_subset_filter _ sub)) owner x
  unfold Profile at val ⊢
  omega

theorem PathData.retire (p : PathData G A H wt B owner) (D R : Finset α) :
    PathData G (A \ D) (H \ R) wt (remain B owner R) owner :=
  ⟨p.sep.mono sdiff_subset sdiff_subset,p.deg.shrink (union_subset_union sdiff_subset sdiff_subset),
    p.par.shrink sdiff_subset sdiff_subset,p.slots.retire R⟩

theorem Stable.join (s : Stable G S) (t : Stable G T)
    (cross : ∀ x ∈ S, ∀ y ∈ T, ¬ G.Adj x y) : Stable G (S ∪ T) := by
  intro a ha b hb e
  rcases mem_union.mp ha with ha | ha <;> rcases mem_union.mp hb with hb | hb
  · exact s _ ha _ hb e
  · exact cross _ ha _ hb e
  · exact cross _ hb _ ha e.symm
  · exact t _ ha _ hb e

theorem retire_lift (p : PathData G A H wt B owner) (st : Stable G A)
    (da : D ⊆ A) (rh : R ⊆ H) (closed : ∀ x ∈ D, neighbors G H x ⊆ R)
    (cost : (∑ t ∈ R, wt t) ≤ 6 * D.card)
    (small : Picks G (A \ D) (H \ R) wt (remain B owner R) owner) :
    Picks G A H wt B owner := by
  obtain ⟨S,ss,stable,res,le⟩ := small
  have sub : S ⊆ A ∪ H := ss.trans (union_subset_union sdiff_subset sdiff_subset)
  have cross : ∀ x ∈ D, ∀ y ∈ S, ¬ G.Adj x y := by
    intro x hx y hy e
    rcases mem_union.mp (ss hy) with h | h
    · exact st _ (da hx) _ (mem_sdiff.mp h).1 e
    exact (mem_sdiff.mp h).2 (closed _ hx (neighbor_iff.mpr ⟨(mem_sdiff.mp h).1,e⟩))
  have d : Disjoint D S := by
    apply disjoint_left.mpr
    intro x hx hs
    rcases mem_union.mp (ss hs) with h | h
    · exact (mem_sdiff.mp h).2 hx
    exact disjoint_left.mp p.sep (da hx) (mem_sdiff.mp h).1
  have stableD : Stable G D := fun _ h _ k => st _ (da h) _ (da k)
  refine ⟨D ∪ S,union_subset (da.trans subset_union_left) sub,stableD.join stable cross,?_,?_⟩
  · intro T hT
    by_cases keep : ∀ t ∈ T, owner t ∉ R
    · obtain ⟨t,ht,miss⟩ := res _ (mem_filter.mpr ⟨hT,keep⟩)
      have ins := p.slots.inside t (mem_biUnion.mpr ⟨_,hT,ht⟩)
      exact ⟨t,ht,fun h => (mem_union.mp h).elim (fun v => disjoint_left.mp p.sep (da v) ins) miss⟩
    push Not at keep
    obtain ⟨t,ht,hr⟩ := keep
    have miss := disjoint_right.mp p.sep (rh hr)
    refine ⟨t,ht,?_⟩
    intro h
    rcases mem_union.mp h with h | h
    · exact miss (da h)
    rcases mem_union.mp (ss h) with g | g
    · exact miss (mem_sdiff.mp g).1
    exact (mem_sdiff.mp g).2 hr
  rw [card_union_of_disjoint d]
  have eq := card_sdiff_add_card_eq_card da
  have eq' := sum_sdiff rh (f := wt)
  omega

theorem PathData.cheap (p : PathData G A H wt B owner) (rh : R ⊆ H) :
    (∑ t ∈ R, wt t) ≤ 4 * R.card := by
  have each : ∀ t ∈ R, wt t ≤ 4 := fun t h => p.top (rh h)
  simpa [mul_comm] using sum_le_sum each

theorem neighbor_sub (G : SimpleGraph α) (H : Finset α) (x : α) :
    neighbors G H x ⊆ H := fun _ h => (neighbor_iff.mp h).1

theorem PathData.small_neighbors (p : PathData G A H wt B owner) (hx : x ∈ A) :
    (neighbors G H x).card ≤ 2 :=
  (card_le_card (neighbor_mono G x (subset_union_right (s₁ := A)))).trans (p.deg _ (mem_union_left _ hx))

theorem PathData.shared (p : PathData G A H wt B owner)
    (hx : x ∈ A) (hy : y ∈ A) (hz : z ∈ H) (e : G.Adj x z) (f : G.Adj y z) :
    (∑ t ∈ neighbors G H x ∪ neighbors G H y, wt t) ≤ 12 := by
  have cap := p.cheap (union_subset (neighbor_sub G H x) (neighbor_sub G H y))
  have plus := card_union_add_card_inter (neighbors G H x) (neighbors G H y)
  have pos := card_pos.mpr (show (neighbors G H x ∩ neighbors G H y).Nonempty from
    ⟨z,mem_inter.mpr ⟨neighbor_iff.mpr ⟨hz,e⟩,neighbor_iff.mpr ⟨hz,f⟩⟩⟩)
  have a := p.small_neighbors hx
  have b := p.small_neighbors hy
  omega

end Tuza.Overlap
