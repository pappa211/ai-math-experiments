import Overlap.Tags

/-! Remove and restore all five-cliques, including shared vertices. -/
namespace Tuza.Overlap
open Finset Tuza.Campaign
set_option linter.unusedSectionVars false
universe u
variable {V : Type u} [DecidableEq V]
variable {F P Q : Finset (Finset V)} {s t e f g : Finset V}
variable [Fintype V] {G : SimpleGraph V}
variable {A B C U W Z : Finset V} {x y : V}

def faces (U : Finset V) := U.powersetCard 3

theorem face_iff : t ∈ faces U ↔ t ⊆ U ∧ t.card = 3 := mem_powersetCard

theorem face_valid (U : Finset V) : Triangles (faces U) := fun _ ht => (face_iff.mp ht).2

theorem clique_faces {n : ℕ} (hu : G.IsNClique n U) : faces U ⊆ triangles G := by
  intro t ht
  obtain ⟨hs,sz⟩ := face_iff.mp ht
  exact mem_triangles.mpr (subset_clique hu hs sz)

theorem sides_disjoint_iff : Disjoint (edges s) (edges t) ↔ (s ∩ t).card ≤ 1 := by
  constructor
  · intro h
    by_contra hn
    obtain ⟨e,he⟩ := edges_nonempty (s := s ∩ t) (by omega)
    exact disjoint_left.mp h (edges_mono inter_subset_left he) (edges_mono inter_subset_right he)
  · intro h
    apply disjoint_left.mpr
    intro e he hf
    have le := card_le_card (subset_inter (mem_edges.mp he).1 (mem_edges.mp hf).1)
    rw [(mem_edges.mp he).2] at le
    omega

theorem split_cover (_sub : A ⊆ U) : Covers (faces U) (edges A ∪ edges (U \ A)) := by
  intro t ht
  obtain ⟨tu,sz⟩ := face_iff.mp ht
  by_cases hi : 2 ≤ (A ∩ t).card
  · obtain ⟨e,he⟩ := edges_nonempty hi
    exact ⟨e,mem_union_left _ (edges_mono inter_subset_left he),edges_mono inter_subset_right he⟩
  have le : 2 ≤ (t \ A).card := by rw [card_sdiff,sz]; omega
  obtain ⟨e,he⟩ := edges_nonempty le
  have ss : t \ A ⊆ U \ A := fun x hx =>
    mem_sdiff.mpr ⟨tu (mem_sdiff.mp hx).1,(mem_sdiff.mp hx).2⟩
  exact ⟨e,mem_union_right _ (edges_mono ss he),edges_mono sdiff_subset he⟩

theorem five_certificate (sz : U.card = 5) :
    ∃ C L, Covers (faces U) C ∧ Packing (faces U) L ∧ C.card ≤ 4 ∧ L.card = 2 := by
  obtain ⟨A,sub,sa⟩ := exists_subset_card_eq (s := U) (show 3 ≤ U.card by omega)
  have su := card_sdiff_add_card_eq_card sub
  have sb : (U \ A).card = 2 := by omega
  obtain ⟨x,hx⟩ := card_pos.mp (show 0 < A.card by omega)
  let B := insert x (U \ A)
  have hn : x ∉ U \ A := fun h => (mem_sdiff.mp h).2 hx
  have sb' : B.card = 3 := by dsimp [B]; rw [card_insert_of_notMem hn,sb]
  have ta : A ∈ faces U := face_iff.mpr ⟨sub,sa⟩
  have tb : B ∈ faces U := face_iff.mpr ⟨insert_subset (sub hx) sdiff_subset,sb'⟩
  have cross : Disjoint (edges A) (edges B) := by
    apply sides_disjoint_iff.mpr
    have su' : A ∩ B ⊆ {x} := by
      intro y hy
      obtain ⟨hy,hb⟩ := mem_inter.mp hy
      exact mem_singleton.mpr ((mem_insert.mp hb).resolve_right fun h => (mem_sdiff.mp h).2 hy)
    simpa only [card_singleton] using card_le_card su'
  have ne : A ≠ B := by
    intro eq
    obtain ⟨e,he⟩ := edges_nonempty (s := A) (by omega)
    exact disjoint_left.mp cross he (eq ▸ he)
  have pk : Packing (faces U) {A,B} := by
    have crosses : ∀ s ∈ ({A} : Finset (Finset V)), ∀ t ∈ ({B} : Finset (Finset V)),
        Disjoint (edges s) (edges t) := by
      intro s hs t ht
      rwa [mem_singleton.mp hs,mem_singleton.mp ht]
    simpa only [union_idempotent,singleton_union] using
      packing_union (packing_singleton ta) (packing_singleton tb) crosses
  refine ⟨_,_,split_cover sub,pk,?_,card_pair ne⟩
  apply (card_union_le _ _).trans
  rw [edges_size sa,edges,card_powersetCard,sb]
  decide

noncomputable def fives (G : SimpleGraph V) : Finset (Finset V) := by
  classical
  exact univ.filter (G.IsNClique 5)

theorem five_iff : U ∈ fives G ↔ G.IsNClique 5 U := by
  classical
  simp [fives]

noncomputable def rest (G : SimpleGraph V) :=
  triangles G \ (fives G).biUnion faces

theorem rest_iff : t ∈ rest G ↔ t ∈ triangles G ∧ ∀ U, G.IsNClique 5 U → ¬ t ⊆ U := by
  rw [rest,mem_sdiff]
  constructor
  · rintro ⟨ht,hn⟩
    exact ⟨ht,fun U hu sub => hn (mem_biUnion.mpr
      ⟨U,five_iff.mpr hu,face_iff.mpr ⟨sub,triangles_valid G _ ht⟩⟩)⟩
  · rintro ⟨ht,free⟩
    refine ⟨ht,?_⟩
    intro h
    obtain ⟨U,hu,hs⟩ := mem_biUnion.mp h
    exact free U (five_iff.mp hu) (face_iff.mp hs).1

theorem five_distinct (cap : GlobalCap G) (hu : G.IsNClique 5 U)
    (ha : G.IsNClique 5 A) (ne : U ≠ A) : Disjoint (edges U) (edges A) := by
  apply disjoint_left.mpr
  intro e he hf
  have sub : A ⊆ U := by
    simpa only [union_idempotent] using
      cap.saturated hu hu (by simpa only [union_idempotent] using hu.card_eq) he he ha hf
  exact ne (eq_of_subset_of_card_le sub (by rw [hu.card_eq,ha.card_eq])).symm

theorem restore_fives (cap : GlobalCap G) (base : tau (rest G) ≤ 2 * nu (rest G)) :
    TuzaBound G := by
  have all : ∀ Q ⊆ fives G, tau (rest G ∪ Q.biUnion faces) ≤ 2 * nu (rest G ∪ Q.biUnion faces) := by
    intro Q
    induction Q using Finset.induction_on with
    | empty => intro _; simpa using base
    | @insert U Q out ih =>
      intro sub
      have hu := five_iff.mp (sub (mem_insert_self U Q))
      have subQ : Q ⊆ fives G := fun _ ht => sub (mem_insert_of_mem ht)
      have valid : rest G ∪ Q.biUnion faces ⊆ triangles G := by
        apply union_subset sdiff_subset
        intro t ht
        obtain ⟨A,ha,h⟩ := mem_biUnion.mp ht
        exact clique_faces (five_iff.mp (subQ ha)) h
      have sep : ∀ s ∈ rest G ∪ Q.biUnion faces, ∀ t ∈ faces U,
          Disjoint (edges s) (edges t) := by
        intro s hs t ht
        apply disjoint_left.mpr
        intro e he hf
        have eu := edges_mono (face_iff.mp ht).1 hf
        rcases mem_union.mp hs with hr | hq
        · obtain ⟨ts,hn⟩ := rest_iff.mp hr
          exact hn U hu (cap.five_sealed hu eu ts he)
        · obtain ⟨A,ha,sa⟩ := mem_biUnion.mp hq
          have ne : U ≠ A := by rintro rfl; contradiction
          exact disjoint_left.mp (five_distinct cap hu (five_iff.mp (subQ ha)) ne)
            eu (edges_mono (face_iff.mp sa).1 he)
      obtain ⟨C,L,hc,hp,cc,cl⟩ := five_certificate hu.card_eq
      rw [biUnion_insert,union_comm (faces U),← union_assoc]
      exact restore (triangles_mono valid (triangles_valid G)) (face_valid U) sep (ih subQ)
        hc hp (by omega)
  have sub : (fives G).biUnion faces ⊆ triangles G := by
    intro t ht
    obtain ⟨A,ha,h⟩ := mem_biUnion.mp ht
    exact clique_faces (five_iff.mp ha) h
  have out := all (fives G) Subset.rfl
  rw [rest,sdiff_union_of_subset sub] at out
  exact out

end Tuza.Overlap
