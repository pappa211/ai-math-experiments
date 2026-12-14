import Overlap.Foundation

/-! A common exchange environment. No multiplicity hypothesis is used here. -/
namespace Tuza.Overlap
open Finset Tuza.Campaign
set_option linter.unusedSectionVars false
universe u
variable {V : Type u} [DecidableEq V]
variable {F P Q : Finset (Finset V)} {s t e f g : Finset V}

variable [Fintype V] {G : SimpleGraph V} {W Z I J X : Finset V}

structure Frame (G : SimpleGraph V) (F P : Finset (Finset V)) : Prop where
  sub : F ⊆ triangles G
  exposed : ∀ I ∈ F, ∀ q, G.IsNClique 4 q → ¬ I ⊆ q
  pack : Packing F P
  best : P.card = nu F

theorem Frame.sizes (h : Frame G F P) : Triangles F :=
  triangles_mono h.sub (triangles_valid G)

theorem Frame.shrink (h : Frame G F P) (hQ : Q ⊆ F) (hp : P ⊆ Q) : Frame G Q P :=
  ⟨hQ.trans h.sub, fun I hi => h.exposed I (hQ hi), ⟨hp,h.pack.2⟩,
   le_antisymm (packing_card_le ⟨hp,h.pack.2⟩) ((nu_mono hQ).trans h.best.ge)⟩

theorem Frame.of_free (hk : G.CliqueFree 4) (hp : Packing (triangles G) P)
    (hm : P.card = rank G) : Frame G (triangles G) P :=
  ⟨Subset.rfl, fun _ _ q hq => (hk q hq).elim, hp, hm⟩

theorem two_sides (hs : s.card = 3) (he : e ∈ edges s) (hf : f ∈ edges s)
    (hne : e ≠ f) : e ∪ f = s := by
  obtain ⟨hes, h2e⟩ := mem_edges.mp he
  obtain ⟨hfs, h2f⟩ := mem_edges.mp hf
  apply eq_of_subset_of_card_le (union_subset hes hfs)
  have hlt : e ⊂ e ∪ f := by
    refine ⟨subset_union_left, fun h => hne ?_⟩
    exact (eq_of_subset_of_card_le (subset_union_right.trans h) (by omega)).symm
  have := card_lt_card hlt
  omega

theorem shared_side (hs : s.card = 3) (ht : t.card = 3) (hne : s ≠ t)
    (hes : e ∈ edges s) (het : e ∈ edges t) : s ∩ t = e := by
  have hlt : s ∩ t ⊂ s :=
    ⟨inter_subset_left, fun h => hne (eq_of_subset_of_card_le
      (h.trans inter_subset_right) (by omega))⟩
  have := card_lt_card hlt
  obtain ⟨hes', h2⟩ := mem_edges.mp hes
  exact (eq_of_subset_of_card_le (subset_inter hes' (mem_edges.mp het).1) (by omega)).symm

theorem unique_side (hs : s.card = 3) (ht : t.card = 3) (hne : s ≠ t)
    (hes : e ∈ edges s) (het : e ∈ edges t) (hfs : f ∈ edges s) (hft : f ∈ edges t) :
    e = f :=
  (shared_side hs ht hne hes het).symm.trans (shared_side hs ht hne hfs hft)

theorem two_at_owner (h : Frame G F P) (hI : I ∈ P) (hX : X ∈ F) (hn : X ∉ P)
    (he : e ∈ edges I) (hex : e ∈ edges X) (hf : f ∈ edges I) (hfx : f ∈ edges X) :
    e = f :=
  unique_side (h.sizes _ (h.pack.1 hI)) (h.sizes _ hX)
    (by rintro rfl; contradiction) he hex hf hfx

theorem same_owner (hp : Independent P) (hi : I ∈ P) (hj : J ∈ P)
    (hei : e ∈ edges I) (hej : e ∈ edges J) : I = J :=
  by_contra fun hn => disjoint_left.mp (hp _ hi _ hj hn) hei hej

/-- Two adjacent faces cannot have their exclusive vertices adjacent. -/
theorem no_bridge (h : Frame G F P) (hs : s ∈ F) (ht : t ∈ triangles G) (hne : s ≠ t)
    (hes : e ∈ edges s) (het : e ∈ edges t)
    (bridge : ∀ x ∈ s, x ∉ e → ∀ y ∈ t, y ∉ e → G.Adj x y) : False := by
  have hs' := mem_triangles.mp (h.sub hs)
  have ht' := mem_triangles.mp ht
  have hi := shared_side hs'.card_eq ht'.card_eq hne hes het
  apply h.exposed _ hs (s ∪ t) _ subset_union_left
  constructor
  · intro x hx y hy hxy
    rcases mem_union.mp hx with hxs | hxt <;> rcases mem_union.mp hy with hys | hyt
    · exact hs'.isClique hxs hys hxy
    · by_cases hxe : x ∈ e
      · exact ht'.isClique ((mem_edges.mp het).1 hxe) hyt hxy
      by_cases hye : y ∈ e
      · exact hs'.isClique hxs ((mem_edges.mp hes).1 hye) hxy
      exact bridge x hxs hxe y hyt hye
    · by_cases hxe : x ∈ e
      · exact hs'.isClique ((mem_edges.mp hes).1 hxe) hys hxy
      by_cases hye : y ∈ e
      · exact ht'.isClique hxt ((mem_edges.mp het).1 hye) hxy
      exact (bridge y hys hye x hxt hxe).symm
    · exact ht'.isClique hxt hyt hxy
  · have hd := card_union_add_card_inter s t
    rw [hi, (mem_edges.mp hes).2, hs'.card_eq, ht'.card_eq] at hd
    omega

/-- A third graph triangle cannot close distinct sides away from the common side. -/
theorem no_fan (h : Frame G F P) (hs : s ∈ F) (ht : t ∈ triangles G) (hne : s ≠ t)
    (hes : e ∈ edges s) (het : e ∈ edges t) (hfs : f ∈ edges s) (hgt : g ∈ edges t)
    (hef : e ≠ f) (heg : e ≠ g) (hx : X ∈ triangles G)
    (hfx : f ∈ edges X) (hgx : g ∈ edges X) : False := by
  have hs3 := h.sizes _ hs
  have ht3 := triangles_valid G _ ht
  apply no_bridge h hs ht hne hes het
  intro a ha hae b hb hbe
  have haf : a ∈ f := (mem_union.mp ((two_sides hs3 hes hfs hef).symm ▸ ha :
    a ∈ e ∪ f)).resolve_left hae
  have hbg : b ∈ g := (mem_union.mp ((two_sides ht3 het hgt heg).symm ▸ hb :
    b ∈ e ∪ g)).resolve_left hbe
  apply (mem_triangles.mp hx).isClique ((mem_edges.mp hfx).1 haf) ((mem_edges.mp hgx).1 hbg)
  intro hab
  subst b
  apply hae
  rw [← shared_side hs3 ht3 hne hes het]
  exact mem_inter.mpr ⟨ha,hb⟩

end Tuza.Overlap
