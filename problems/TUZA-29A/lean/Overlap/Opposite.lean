import Overlap.Awards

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

def opp (U e : Finset V) : Finset (Finset V) := {e,U \ e}

theorem held_sub : taken G P U ⊆ edges U := fun _ h => (graph_iff.mp (mem_inter.mp h).1).1

theorem graph_of_single (ha : G.IsNClique 4 U) (he : e ∈ edges U) :
    e ∈ graphEdges G U := graph_iff.mpr ⟨he,graph_side ha he⟩

theorem opp_edge (sz : U.card = 4) (he : e ∈ edges U) : U \ e ∈ edges U := by
  obtain ⟨sub,card⟩ := mem_edges.mp he
  have h := card_sdiff_add_card_eq_card sub
  exact mem_edges.mpr ⟨sdiff_subset,by omega⟩

theorem opp_mem (U e : Finset V) : e ∈ opp U e := mem_insert_self _ _

theorem opp_sub (sz : U.card = 4) (he : e ∈ edges U) : opp U e ⊆ edges U :=
  insert_subset he (singleton_subset_iff.mpr (opp_edge sz he))

theorem opp_other (sz : U.card = 4) (he : e ∈ edges U) (hf : f ∈ edges U)
    (dis : Disjoint e f) : f = U \ e := by
  apply eq_of_subset_of_card_le
  · exact fun _ h => mem_sdiff.mpr ⟨side_points hf h,fun k => disjoint_left.mp dis k h⟩
  rw [(mem_edges.mp hf).2,(mem_edges.mp (opp_edge sz he)).2]

theorem opp_ne (he : e ∈ edges U) : e ≠ U \ e := by
  obtain ⟨x,hx⟩ := card_pos.mp (show 0 < e.card by rw [(mem_edges.mp he).2]; decide)
  exact fun eq => (mem_sdiff.mp (show x ∈ U \ e from eq ▸ hx)).2 hx

theorem opp_card (he : e ∈ edges U) : (opp U e).card = 2 := card_pair (opp_ne he)

theorem opp_cover (sz : U.card = 4) (he : e ∈ edges U) : Covers (faces U) (opp U e) := by
  have eq : ∀ e ∈ edges U, edges e = {e} := by
    intro a ha
    ext f
    rw [mem_singleton,mem_edges]
    constructor
    · exact fun h => eq_of_subset_of_card_le h.1 (by rw [h.2,(mem_edges.mp ha).2])
    · rintro rfl
      exact ⟨Subset.rfl,(mem_edges.mp ha).2⟩
  have cov := split_cover (mem_edges.mp he).1
  rwa [eq e he,eq _ (opp_edge sz he),singleton_union] at cov

theorem in_faces (ht : t ∈ insideRows G U) : t ∈ faces U :=
  face_iff.mpr ⟨(inside_iff.mp ht).2,triangles_valid G _ (inside_iff.mp ht).1⟩

theorem pair_pay (sz : U.card = 4) (he : e ∈ edges U) (sub : opp U e ⊆ H) :
    Covers (insideRows G U) H := by
  intro t ht
  obtain ⟨f,hf,ft⟩ := opp_cover sz he t (in_faces ht)
  exact ⟨f,sub hf,ft⟩

theorem single_level (hu : U ∈ blocks G) (ha : G.IsNClique 4 U) :
    blockLevel G P U ≤ 1 ∧
    (blockLevel G P U ≠ 0 → ∃ x, OnStar U x (taken G P U)) := by
  rcases (rank_test hu P).1 with z | ⟨one,A,x,h,sub,s⟩ | ⟨_,_,_,_,_,_,_,_,sz,_⟩
  · exact ⟨by omega,fun n => (n z).elim⟩
  · have eq := eq_of_subset_of_card_le sub (by rw [ha.card_eq,h.card_eq])
    subst A
    exact ⟨by omega,fun _ => ⟨x,s⟩⟩
  · rw [ha.card_eq] at sz
    contradiction

theorem have_center (sz : U.card = 4) (sub : S ⊆ edges U) (hs : Star S) :
    ∃ x, OnStar U x S := by
  by_cases empty : S = ∅
  · obtain ⟨x,hx⟩ := card_pos.mp (show 0 < U.card by omega)
    exact ⟨x,hx,by simp [empty]⟩
  obtain ⟨x,h⟩ := hs.resolve_left empty
  obtain ⟨e,he⟩ := nonempty_of_ne_empty empty
  exact ⟨x,side_points (sub he) (h _ he),fun _ h' _ => h _ h'⟩

theorem small_star (sub : S ⊆ edges U) (le : S.card ≤ 1) : Star S := by
  by_cases empty : S = ∅
  · exact Or.inl empty
  obtain ⟨e,he⟩ := nonempty_of_ne_empty empty
  obtain ⟨x,hx⟩ := card_pos.mp (show 0 < e.card by rw [(mem_edges.mp (sub he)).2]; decide)
  exact Or.inr ⟨x,fun f hf => (card_le_one_iff.mp le he hf) ▸ hx⟩

theorem single_bad (hu : U ∈ blocks G) (ha : G.IsNClique 4 U)
    (zero : blockLevel G P U = 0) : ¬ Star (taken G P U) := by
  intro h
  obtain ⟨x,s⟩ := have_center ha.card_eq held_sub h
  have le := single_good hu ha s
  omega

theorem three_adjacent (sz : U.card = 4) (sub : S ⊆ edges U) (k3 : S.card = 3) :
    ∃ e ∈ S, Star (S.erase e) := by
  obtain ⟨a,ha⟩ := card_pos.mp (show 0 < S.card by omega)
  have h2 : (S.erase a).card = 2 := by rw [card_erase_of_mem ha,k3]
  obtain ⟨b,c,ne,eq⟩ := card_eq_two.mp h2
  have hb : b ∈ S.erase a := by rw [eq]; simp
  have hc : c ∈ S.erase a := by rw [eq]; simp
  obtain ⟨ba,hb⟩ := mem_erase.mp hb
  obtain ⟨ca,hc⟩ := mem_erase.mp hc
  have all : S = {a,b,c} := by rw [← eq,insert_erase ha]
  by_cases h : Disjoint a b
  · have meet : ¬ Disjoint a c :=
      fun d => ne ((opp_other sz (sub ha) (sub hb) h).trans (opp_other sz (sub ha) (sub hc) d).symm)
    obtain ⟨x,hx,hy⟩ := not_disjoint_iff.mp meet
    refine ⟨b,hb,Or.inr ⟨x,?_⟩⟩
    intro f hf
    obtain ⟨n,hf⟩ := mem_erase.mp hf
    rw [all] at hf
    simp only [mem_insert,mem_singleton] at hf
    rcases hf with rfl | rfl | rfl <;> first | assumption | contradiction
  obtain ⟨x,hx,hy⟩ := not_disjoint_iff.mp h
  refine ⟨c,hc,Or.inr ⟨x,?_⟩⟩
  intro f hf
  obtain ⟨n,hf⟩ := mem_erase.mp hf
  rw [all] at hf
  simp only [mem_insert,mem_singleton] at hf
  rcases hf with rfl | rfl | rfl <;> first | assumption | contradiction

theorem weak_two (hu : U ∈ blocks G) (ha : Single G U)
    (zero : blockLevel G P U = 0) (two : (taken G P U).card = 2)
    (h : e ∈ taken G P U) : Critical G P U e ∧ taken G P U = opp U e := by
  have one : ((taken G P U).erase e).card = 1 := by rw [card_erase_of_mem h,two]
  have se := (erase_subset e _).trans (held_sub (G := G) (P := P) (U := U))
  refine ⟨⟨hu,ha,zero,h,have_center ha.1.card_eq se (small_star se one.le)⟩,?_⟩
  obtain ⟨f,eq⟩ := card_eq_one.mp one
  have hf : f ∈ (taken G P U).erase e := by rw [eq]; simp
  have all : taken G P U = {e,f} := by rw [← eq,insert_erase h]
  have dis : Disjoint e f := by
    by_contra bad
    obtain ⟨x,hx,hf⟩ := not_disjoint_iff.mp bad
    apply single_bad hu ha.1 zero
    rw [all]
    exact Or.inr ⟨x,by simp [hx,hf]⟩
  exact all.trans (by rw [opp,opp_other ha.1.card_eq (held_sub h) (se hf) dis])

end Tuza.Overlap
