import Overlap.ReductionA

namespace Tuza.Overlap
open Finset Tuza.Campaign
set_option linter.unusedSectionVars false
universe u
variable {V : Type u} [DecidableEq V]
variable {F P Q : Finset (Finset V)} {s t e f g : Finset V}
variable [Fintype V] {G : SimpleGraph V}
variable {I J W Z X b c a k : Finset V} {D R M : Finset (Finset V)}
variable {x y z d d' : V}

variable {A B C U T Y L : Finset V} {S H N : Finset (Finset V)}

noncomputable def tags (G : SimpleGraph V) := (blocks G).biUnion (graphEdges G)
noncomputable def ordinary (G : SimpleGraph V) (I : Finset V) := edges I \ tags G
noncomputable def tagged (G : SimpleGraph V) (I : Finset V) := edges I ∩ tags G

theorem ext_tri (h : I ∈ exposedRows G) : I ∈ triangles G := (exposed_iff.mp h).1
theorem ext_sz : Triangles (exposedRows G) := fun _ h => triangles_valid G _ (ext_tri h)

theorem graph_iff : e ∈ graphEdges G U ↔ e ∈ edges U ∧ G.IsNClique 2 e := by
  classical
  exact mem_filter

theorem in_tag (hu : U ∈ blocks G) (he : e ∈ graphEdges G U) : e ∈ tags G :=
  mem_biUnion.mpr ⟨U,hu,he⟩

theorem tag_unique (cap : GlobalCap G) (hu : U ∈ blocks G) (hv : T ∈ blocks G)
    (he : e ∈ graphEdges G U) (hf : e ∈ graphEdges G T) : U = T := by
  by_contra ne
  exact disjoint_left.mp ((block_iff.mp hu).1.disjoint (block_iff.mp hv).1 cap ne) he hf

theorem plain (cap : GlobalCap G) (pk : Packing (exposedRows G) P) (hw : W ∈ exposedRows G)
    (hn : W ∉ P) (ew : e ∈ edges W) (ep : e ∈ support P) : e ∉ tags G := by
  intro h
  obtain ⟨U,hu,he⟩ := mem_biUnion.mp h
  exact (block_iff.mp hu).1.ordinary cap pk hw hn ew ep (mem_edges.mp (graph_iff.mp he).1).1

theorem tag_score (cap : GlobalCap G) (pk : Packing (exposedRows G) P) :
    tagScore G P = ∑ I ∈ P, (tagged G I).card := by
  have sep : (↑(blocks G) : Set (Finset V)).PairwiseDisjoint (taken G P) :=
    fun _ hu _ hv ne => Disjoint.mono inter_subset_left inter_subset_left
      ((block_iff.mp hu).1.disjoint (block_iff.mp hv).1 cap ne)
  have other : (↑P : Set (Finset V)).PairwiseDisjoint (tagged G) :=
    fun _ hi _ hj ne => Disjoint.mono inter_subset_left inter_subset_left (pk.2 _ hi _ hj ne)
  rw [tagScore,← card_biUnion sep,← card_biUnion other]
  congr 1
  ext e
  constructor
  · intro h
    obtain ⟨U,hu,he⟩ := mem_biUnion.mp h
    obtain ⟨gu,ep⟩ := mem_inter.mp he
    obtain ⟨I,hi,ei⟩ := support_iff.mp ep
    exact mem_biUnion.mpr ⟨I,hi,mem_inter.mpr ⟨ei,in_tag hu gu⟩⟩
  · intro h
    obtain ⟨I,hi,he⟩ := mem_biUnion.mp h
    obtain ⟨ei,et⟩ := mem_inter.mp he
    obtain ⟨U,hu,gu⟩ := mem_biUnion.mp et
    exact mem_biUnion.mpr ⟨U,hu,mem_inter.mpr ⟨gu,support_iff.mpr ⟨I,hi,ei⟩⟩⟩

noncomputable def score (G : SimpleGraph V) (P : Finset (Finset V)) :=
  P.card + rankScore G P

structure Peak (G : SimpleGraph V) (P : Finset (Finset V)) : Prop where
  cap : GlobalCap G
  pk : Packing (exposedRows G) P
  best : ∀ Q, Packing (exposedRows G) Q → score G P ≤ score G Q →
    score G Q = score G P ∧ Q.card ≤ P.card ∧ (Q.card = P.card → tagScore G Q ≤ tagScore G P)

theorem peak_exists (cap : GlobalCap G) : ∃ P, Peak G P := by
  classical
  let E := exposedRows G
  let F := E.powerset.filter (Packing E)
  have ok : ∀ Q, Q ∈ F ↔ Packing E Q := fun _ =>
    ⟨fun h => (mem_filter.mp h).2,fun p => mem_filter.mpr ⟨mem_powerset.mpr p.1,p⟩⟩
  obtain ⟨L,hl,one⟩ := exists_max_image F (score G) ⟨∅,(ok _).mpr (packing_empty _)⟩
  let F' := F.filter (fun Q => score G Q = score G L)
  obtain ⟨M,hm,two⟩ := exists_max_image F' card ⟨L,mem_filter.mpr ⟨hl,rfl⟩⟩
  obtain ⟨P,hp,three⟩ := exists_max_image (F'.filter (fun Q => Q.card = M.card))
    (tagScore G) ⟨M,mem_filter.mpr ⟨hm,rfl⟩⟩
  obtain ⟨h,e⟩ := mem_filter.mp hp
  obtain ⟨f,g⟩ := mem_filter.mp h
  refine ⟨P,cap,(ok _).mp f,?_⟩
  intro Q pk ge
  have q := (ok _).mpr pk
  have eq := le_antisymm (one _ q) (g.ge.trans ge)
  have q' : Q ∈ F' := mem_filter.mpr ⟨q,eq⟩
  exact ⟨eq.trans g.symm,(two _ q').trans e.ge,fun qe =>
    three _ (mem_filter.mpr ⟨q',qe.trans e⟩)⟩

theorem Peak.lower (p : Peak G P) : score G P ≤ nu (rest G) := by
  have book : Booked P ∅ ∅ (fun _ => ∅) (fun _ => ∅) :=
    ⟨empty_subset _,by simp,by simp,by simp,by simp,by simp,by simp,by simp⟩
  have ready : BlocksReady (rest G) P ∅ ∅ (fun _ => ∅) (blocks G) ∅
      (graphEdges G) (taken G P) (blockLevel G P) := by
    refine ⟨empty_subset _,by simp,?_,?_,?_⟩
    · exact fun _ hi _ hj ne => (block_iff.mp hi).1.disjoint (block_iff.mp hj).1 p.cap ne
    · exact fun _ _ t ht _ he h => Or.inl (mem_inter.mpr ⟨h,support_iff.mpr ⟨t,ht,he⟩⟩)
    · intro i hi
      simpa using original_level p.cap hi P
  have valid : Triangles (rest G) := triangles_mono sdiff_subset (triangles_valid G)
  simpa [score,rankScore] using simultaneous_lower valid (packing_mono exposed_rest p.pk)
    (empty_subset _) book ready

theorem Peak.test (p : Peak G P) (r : Batch (exposedRows G) P D R) (hd : D ⊆ P)
    (ge : D.card + rankScore G P ≤ R.card + rankScore G (changed P D R)) :
    R.card ≤ D.card ∧ R.card + rankScore G (changed P D R) = D.card + rankScore G P ∧
    (R.card = D.card → tagScore G (changed P D R) ≤ tagScore G P) := by
  obtain ⟨pk,eq⟩ := r.realize ext_sz p.pk
  have card : (changed P D R).card + D.card = R.card + P.card := by
    rw [changed,eq,add_assoc,card_sdiff_add_card_eq_card hd]
  obtain ⟨sz,le,last⟩ := p.best (changed P D R) pk (by unfold score; omega)
  unfold score at sz
  exact ⟨by omega,by omega,fun he => last (by omega)⟩

end Tuza.Overlap
