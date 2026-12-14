import Overlap.Exchange

/-! Shared page lemma. Edges and rows are actual sets of vertices throughout. -/
namespace Tuza.Overlap
open Finset Tuza.Campaign
set_option linter.unusedSectionVars false
universe u
variable {V : Type u} [DecidableEq V]
variable {F P Q : Finset (Finset V)} {s t e f g : Finset V}

variable [Fintype V] {G : SimpleGraph V}
variable {I J W Z X b c a d : Finset V} {D : Finset (Finset V)}

structure Page (F P : Finset (Finset V)) (I b W : Finset V) : Prop where
  owner : I ∈ P
  side : b ∈ edges I
  row : W ∈ F
  outside : W ∉ P
  base : b ∈ edges W
  only : ∀ e ∈ edges W, e ∈ support P → e = b

structure Binary (F P : Finset (Finset V)) (I J a d X : Finset V) : Prop where
  left : I ∈ P
  right : J ∈ P
  first : a ∈ edges I
  second : d ∈ edges J
  row : X ∈ F
  outside : X ∉ P
  xa : a ∈ edges X
  xd : d ∈ edges X
  diff : a ≠ d
  only : ∀ e ∈ edges X, e ∈ support P → e = a ∨ e = d

theorem Page.packed (p : Page F P I b W) : b ∈ support P :=
  support_iff.mpr ⟨I, p.owner, p.side⟩

theorem Page.uses (p : Page F P I b W) (hp : Independent P) (hi : I ∈ D) : Uses P D W := by
  intro i hpi e he hei
  have eq := p.only e he (support_iff.mpr ⟨i,hpi,hei⟩)
  subst e
  rwa [same_owner hp hpi p.owner hei p.side]

theorem Binary.swap (r : Binary F P I J a d X) : Binary F P J I d a X :=
  ⟨r.right,r.left,r.second,r.first,r.row,r.outside,r.xd,r.xa,r.diff.symm,
    fun e he hp => (r.only e he hp).symm⟩

theorem Binary.uses (r : Binary F P I J a d X) (hp : Independent P)
    (hi : I ∈ D) (hj : J ∈ D) : Uses P D X := by
  intro i hpi e he hei
  rcases r.only e he (support_iff.mpr ⟨i,hpi,hei⟩) with rfl | rfl
  · rwa [same_owner hp hpi r.left hei r.first]
  · rwa [same_owner hp hpi r.right hei r.second]

theorem Page.other_free (p : Page F P I b W) (he : e ∈ edges W) (hne : b ≠ e) :
    e ∉ support P :=
  fun hp => hne (p.only e he hp).symm

theorem Page.common_free (p : Page F P I b W) (q : Page F P J c Z)
    (hp : Independent P) (hne : I ≠ J) (hw : e ∈ edges W) (hz : e ∈ edges Z) :
    e ∉ support P := by
  intro he
  have hb := p.only _ hw he
  have hc := q.only _ hz he
  exact hne (same_owner hp p.owner q.owner p.side ((hb.symm.trans hc).symm ▸ q.side))


theorem Binary.owners_ne (r : Binary F P I J a d X) (h : Frame G F P) : I ≠ J := by
  rintro rfl
  exact r.diff (two_at_owner h r.left r.row r.outside r.first r.xa r.second r.xd)

/-- Distinct private sides would give a two-for-one replacement. -/
theorem Page.base_eq (p : Page F P I b W) (h : Frame G F P) (q : Page F P I c Z) : b = c := by
  have u : Batch F P {I} {W} := Batch.one p.row (p.uses h.pack.2 (mem_singleton_self I))
  obtain ⟨t,ht,e,hz,hw⟩ := h.must_hit u (by simp) q.row (q.uses h.pack.2 (mem_singleton_self I))
  rw [mem_singleton.mp ht] at hw
  by_contra hbc
  have hbe : b ≠ e := by
    rintro rfl
    exact hbc (q.only _ hz p.packed)
  exact no_fan h p.row (h.sub (h.pack.1 p.owner))
    (fun eq => p.outside (eq.symm ▸ p.owner)) p.base p.side hw q.side hbe hbc
    (h.sub q.row) hz q.base

/-- A private page and a different-contact row at the same owner are disjoint. -/
theorem Page.avoids (p : Page F P I b W) (h : Frame G F P)
    (hx : X ∈ F) (hn : X ∉ P) (ha : a ∈ edges I) (hax : a ∈ edges X) (hne : b ≠ a) :
    Disjoint (edges W) (edges X) := by
  apply disjoint_left.mpr
  intro e hw hex
  have hbe : b ≠ e := by
    rintro rfl
    exact hne (two_at_owner h p.owner hx hn p.side hex ha hax)
  exact no_fan h p.row (h.sub (h.pack.1 p.owner))
    (fun eq => p.outside (eq.symm ▸ p.owner)) p.base p.side hw ha hbe hne (h.sub hx) hex hax

/-- If two private pages at the same base both meet a page at a different
owner, the two pages must coincide. This uses no maximum-packing test. -/
theorem Page.unique_against {W' : Finset V} (p : Page F P I b W) (q : Page F P J c Z)
    (h : Frame G F P) (hne : I ≠ J) (p' : Page F P I b W')
    (meet : ¬ Disjoint (edges W) (edges Z)) (meet' : ¬ Disjoint (edges W') (edges Z)) :
    W = W' := by
  obtain ⟨e,hw,hz⟩ := not_disjoint_iff.mp meet
  obtain ⟨f,hw',hz'⟩ := not_disjoint_iff.mp meet'
  have he := p.common_free q h.pack.2 hne hw hz
  have hf := p'.common_free q h.pack.2 hne hw' hz'
  by_contra ne
  exact no_fan h p.row (h.sub p'.row) ne p.base p'.base hw hw'
    (fun eq => he (eq ▸ p.packed)) (fun eq => hf (eq ▸ p.packed))
    (h.sub q.row) hz hz'

theorem Page.no_both (p : Page F P I b W) (q : Page F P J c Z)
    (h : Frame G F P) (hne : I ≠ J) (meet : ¬ Disjoint (edges W) (edges Z)) :
    ∀ t ∈ triangles G, b ∈ edges t → c ∉ edges t := by
  obtain ⟨e,hw,hz⟩ := not_disjoint_iff.mp meet
  have he := p.common_free q h.pack.2 hne hw hz
  have hwz : W ≠ Z := by
    rintro rfl
    exact p.common_free q h.pack.2 hne p.base p.base p.packed
  intro t ht hb hc
  exact no_fan h p.row (h.sub q.row) hwz hw hz p.base q.base
    (fun eq => he (eq.symm ▸ p.packed)) (fun eq => he (eq.symm ▸ q.packed)) ht hb hc

theorem Binary.pages_meet (r : Binary F P I J a d X) (h : Frame G F P)
    (p : Page F P I b W) (q : Page F P J c Z) (hb : b ≠ a) (hc : c ≠ d) :
    ¬ Disjoint (edges W) (edges Z) := by
  have hwi := p.avoids h r.row r.outside r.first r.xa hb
  have hzj := q.avoids h r.row r.outside r.second r.xd hc
  have D₁ : I ∈ ({I,J} : Finset (Finset V)) := by simp
  have D₂ : J ∈ ({I,J} : Finset (Finset V)) := by simp
  have r₁ := Batch.one r.row (r.uses h.pack.2 D₁ D₂)
  have sep : ∀ t ∈ ({X} : Finset (Finset V)), Disjoint (edges W) (edges t) := by
    intro t ht
    rwa [mem_singleton.mp ht]
  have r₂ := r₁.append p.row (p.uses h.pack.2 D₁) sep
  have sat : ({I,J} : Finset (Finset V)).card ≤ (insert W {X} : Finset (Finset V)).card := by
    rw [append_card (h.sizes _ p.row) sep, card_singleton]
    exact card_le_two
  obtain ⟨t,ht,e,he,het⟩ := h.must_hit r₂ sat q.row (q.uses h.pack.2 D₂)
  intro hdis
  rcases mem_insert.mp ht with rfl | ht
  · exact disjoint_left.mp hdis het he
  · rw [mem_singleton.mp ht] at het
    exact disjoint_left.mp hzj he het

/-- Combinatorial conclusion of Lemma 1. The third conclusion ranges over
every graph triangle, including those that have been filtered out of F. -/
theorem Binary.free_pair (r : Binary F P I J a d X) (h : Frame G F P)
    (p : Page F P I b W) (q : Page F P J c Z) (hb : b ≠ a) (hc : c ≠ d) :
    (∀ W', Page F P I b W' → W = W') ∧ (∀ Z', Page F P J c Z' → Z = Z') ∧
    (∀ t ∈ triangles G, b ∈ edges t → c ∉ edges t) ∧
    (∃ e ∈ edges W, e ∈ edges Z ∧ e ∉ support P) := by
  have ne := r.owners_ne h
  have meet := r.pages_meet h p q hb hc
  refine ⟨fun _ p' => p.unique_against q h ne p' meet (r.pages_meet h p' q hb hc),
    fun _ q' => q.unique_against p h ne.symm q' (r.swap.pages_meet h q p hc hb)
      (r.swap.pages_meet h q' p hc hb), p.no_both q h ne meet, ?_⟩
  obtain ⟨e,hw,hz⟩ := not_disjoint_iff.mp meet
  exact ⟨e,hw,hz,p.common_free q h.pack.2 ne hw hz⟩

end Tuza.Overlap
