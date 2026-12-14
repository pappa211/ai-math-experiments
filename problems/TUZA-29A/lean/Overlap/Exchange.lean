import Overlap.Geometry

/-! Simultaneous exchanges, expressed entirely using actual finite sets of rows. -/
namespace Tuza.Overlap
open Finset Tuza.Campaign
set_option linter.unusedSectionVars false
universe u
variable {V : Type u} [DecidableEq V]
variable {F P Q : Finset (Finset V)} {s t e f g : Finset V}

variable {D R S T : Finset (Finset V)} {I J W X Z : Finset V}

/-- All owners met by a row are included in the proposed deletion set. -/
def Uses (P D : Finset (Finset V)) (s : Finset V) : Prop :=
  ∀ i ∈ P, ∀ a ∈ edges s, a ∈ edges i → i ∈ D

theorem Uses.mono (u : Uses P D s) (h : D ⊆ T) : Uses P T s :=
  fun i hi a ha he => h (u i hi a ha he)

theorem uses_iff : Uses P D s ↔ ∀ i ∈ P \ D, Disjoint (edges s) (edges i) := by
  constructor
  · intro h i hi
    obtain ⟨hi,hid⟩ := mem_sdiff.mp hi
    exact disjoint_left.mpr fun a ha he => hid (h i hi a ha he)
  · intro h i hi a ha he
    exact by_contra fun hn => disjoint_left.mp (h i (mem_sdiff.mpr ⟨hi,hn⟩)) ha he

/-- A compatible collection replacing owners in D, which may be an overestimate. -/
structure Batch (F P D R : Finset (Finset V)) : Prop where
  pack : Packing F R
  use : ∀ s ∈ R, Uses P D s

theorem Batch.weaken (r : Batch F P D R) (h : D ⊆ T) : Batch F P T R :=
  ⟨r.pack, fun _ hs => (r.use _ hs).mono h⟩

theorem Batch.one (hs : s ∈ F) (u : Uses P D s) : Batch F P D {s} :=
  ⟨packing_singleton hs, fun _ ht => (mem_singleton.mp ht).symm ▸ u⟩

theorem Batch.merge (r : Batch F P D R) (q : Batch F P D Q)
    (h : ∀ s ∈ R, ∀ t ∈ Q, Disjoint (edges s) (edges t)) : Batch F P D (R ∪ Q) := by
  refine ⟨⟨union_subset r.pack.1 q.pack.1, (packing_union r.pack q.pack h).2⟩, ?_⟩
  intro t ht
  exact (mem_union.mp ht).elim (r.use t) (q.use t)

theorem Batch.append (r : Batch F P D R) (hs : s ∈ F) (u : Uses P D s)
    (h : ∀ t ∈ R, Disjoint (edges s) (edges t)) : Batch F P D (insert s R) := by
  have hh : ∀ x ∈ ({s} : Finset (Finset V)), ∀ t ∈ R, Disjoint (edges x) (edges t) := by
    intro x hx
    rwa [mem_singleton.mp hx]
  simpa only [singleton_union] using (Batch.one hs u).merge r hh

theorem absent_of_separate (hs : s.card = 3)
    (h : ∀ t ∈ R, Disjoint (edges s) (edges t)) : s ∉ R := by
  intro hmem
  obtain ⟨a,ha⟩ := edges_nonempty (s := s) (by omega)
  exact disjoint_left.mp (h s hmem) ha ha

theorem append_card (hs : s.card = 3)
    (h : ∀ t ∈ R, Disjoint (edges s) (edges t)) : (insert s R).card = R.card + 1 :=
  card_insert_of_notMem (absent_of_separate hs h)

/-- The real replacement and its size, before using any optimality. -/
theorem Batch.realize (r : Batch F P D R) (hf : Triangles F) (hp : Packing F P) :
    Packing F (R ∪ (P \ D)) ∧ (R ∪ (P \ D)).card = R.card + (P \ D).card := by
  have pp : Packing F (P \ D) :=
    ⟨sdiff_subset.trans hp.1, independent_mono sdiff_subset hp.2⟩
  have hc : ∀ s ∈ R, ∀ t ∈ P \ D, Disjoint (edges s) (edges t) :=
    fun s hs => uses_iff.mp (r.use s hs)
  exact ⟨⟨union_subset r.pack.1 pp.1,(packing_union r.pack pp hc).2⟩,
    card_union_of_disjoint (cross_disjoint (triangles_mono r.pack.1 hf) hc)⟩

variable [Fintype V] {G : SimpleGraph V}

theorem Frame.exchange (h : Frame G F P) (r : Batch F P D R) : R.card ≤ D.card := by
  obtain ⟨hp, he⟩ := r.realize h.sizes h.pack
  have hb := packing_card_le hp
  rw [he, ← h.best, card_sdiff] at hb
  have hi : (D ∩ P).card ≤ D.card := card_le_card inter_subset_left
  omega

/-- A tight batch forces any further row with the same owner budget to hit it. -/
theorem Frame.must_hit (h : Frame G F P) (r : Batch F P D R) (sat : D.card ≤ R.card)
    (hs : s ∈ F) (u : Uses P D s) : ∃ t ∈ R, ∃ a ∈ edges s, a ∈ edges t := by
  by_contra hn
  have sep : ∀ t ∈ R, Disjoint (edges s) (edges t) := fun t ht =>
    disjoint_left.mpr fun a ha he => hn ⟨t,ht,a,ha,he⟩
  have le := h.exchange (r.append hs u sep)
  rw [append_card (h.sizes s hs) sep] at le
  omega

theorem Frame.meets (h : Frame G F P) (hs : s ∈ F) :
    ∃ a ∈ edges s, a ∈ support P := by
  by_contra hn
  have u : Uses P ∅ s := fun i hi a ha he =>
    (hn ⟨a,ha,support_iff.mpr ⟨i,hi,he⟩⟩).elim
  simpa using h.exchange (Batch.one hs u)

theorem Frame.isolated (h : Frame G F P) (hs : s ∈ F)
    (iso : ∀ t ∈ F, s ≠ t → Disjoint (edges s) (edges t)) : s ∈ P := by
  obtain ⟨a,ha,haP⟩ := h.meets hs
  obtain ⟨t,ht,het⟩ := support_iff.mp haP
  by_contra hn
  exact disjoint_left.mp (iso t (h.pack.1 ht) (by rintro rfl; contradiction)) ha het

end Tuza.Overlap
