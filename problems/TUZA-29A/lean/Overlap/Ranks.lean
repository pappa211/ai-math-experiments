import Overlap.Fit

/-! Both directions of the local rank test. The witness uses one deleted
vertex in a single face, and two distinct core omissions for a double. -/
namespace Tuza.Overlap
open Finset Tuza.Campaign
set_option linter.unusedSectionVars false
universe u
variable {V : Type u} [DecidableEq V]
variable {F P Q : Finset (Finset V)} {s t e f g : Finset V}
variable [Fintype V] {G : SimpleGraph V}
variable {A B C U W Z : Finset V} {x y : V}

variable {held L : Finset (Finset V)}

theorem four_intersection (ha : A.card = 4) (ts : s.card = 3) (tt : t.card = 3)
    (sa : s ⊆ A) (ta : t ⊆ A) (dis : Disjoint (edges s) (edges t)) : False := by
  have hi := sides_disjoint_iff.mp dis
  have le := card_le_card (union_subset sa ta)
  have hu := card_union_add_card_inter s t
  omega

theorem double_necessary (ha : G.IsNClique 4 A) (hb : G.IsNClique 4 B)
    (sz : (A ∪ B).card = 5) (dis : Disjoint (edges (A.erase x)) (edges (B.erase y))) :
    x ∈ A ∩ B ∧ y ∈ A ∩ B ∧ x ≠ y := by
  have h := card_union_add_card_inter A B
  rw [ha.card_eq,hb.card_eq,sz] at h
  have hi := sides_disjoint_iff.mp dis
  have nx : ∀ z, ¬ (A ∩ B).erase z ⊆ A.erase x ∩ B.erase y := by
    intro z sub
    have le := card_le_card sub
    by_cases hz : z ∈ A ∩ B
    · rw [card_erase_of_mem hz] at le
      omega
    · rw [erase_eq_of_notMem hz] at le
      omega
  refine ⟨?_,?_,?_⟩
  · by_contra hn
    apply nx y
    intro z hz
    obtain ⟨ne,hz⟩ := mem_erase.mp hz
    exact mem_inter.mpr ⟨mem_erase.mpr ⟨fun eq => hn (eq ▸ hz),(mem_inter.mp hz).1⟩,
      mem_erase.mpr ⟨ne,(mem_inter.mp hz).2⟩⟩
  · by_contra hn
    apply nx x
    intro z hz
    obtain ⟨ne,hz⟩ := mem_erase.mp hz
    exact mem_inter.mpr ⟨mem_erase.mpr ⟨ne,(mem_inter.mp hz).1⟩,
      mem_erase.mpr ⟨fun eq => hn (eq ▸ hz),(mem_inter.mp hz).2⟩⟩
  · intro eq
    subst y
    apply nx x
    intro z hz
    obtain ⟨ne,hz⟩ := mem_erase.mp hz
    exact mem_inter.mpr ⟨mem_erase.mpr ⟨ne,(mem_inter.mp hz).1⟩,mem_erase.mpr ⟨ne,(mem_inter.mp hz).2⟩⟩

theorem local_necessary (hu : U ∈ blocks G) (pk : Packing (insideRows G U) L)
    (safe : ∀ t ∈ L, Disjoint (edges t) held) : Fits G U held L.card := by
  have sizes : Triangles L := fun t ht => triangles_valid G _ (inside_iff.mp (pk.1 ht)).1
  by_cases empty : L = ∅
  · exact Or.inl (by rw [empty,card_empty])
  obtain ⟨s,hs⟩ := nonempty_of_ne_empty empty
  obtain ⟨hu',nofive⟩ := block_iff.mp hu
  obtain ⟨ts,su⟩ := inside_iff.mp (pk.1 hs)
  by_cases one : L.card = 1
  · obtain ⟨A,ha,sa,au⟩ := hu'.extend (by decide : 3 ≤ 4) (mem_triangles.mp ts) su
    obtain ⟨x,ok,_⟩ := star_from_face ha sa (sizes s hs) (safe _ hs)
    exact Or.inr (Or.inl ⟨one,A,x,ha,au,ok⟩)
  have pos := card_pos.mpr (show L.Nonempty from ⟨s,hs⟩)
  have lt : ({s} : Finset (Finset V)).card < L.card := by rw [card_singleton]; omega
  obtain ⟨t,ht,nt⟩ := exists_mem_notMem_of_card_lt_card lt
  have ne : s ≠ t := fun eq => nt (mem_singleton.mpr eq.symm)
  have dis := pk.2 _ hs _ ht ne
  have tu := (inside_iff.mp (pk.1 ht)).2
  rcases hu' with ⟨h,_⟩ | ⟨A,B,ha,hb,rfl,sz⟩
  · exact (four_intersection h.card_eq (sizes _ hs) (sizes _ ht) su tu dis).elim
  have which : ∀ v ∈ L, v ⊆ A ∨ v ⊆ B := by
    intro v hv
    obtain ⟨tv,vu⟩ := inside_iff.mp (pk.1 hv)
    exact (union_clique_cases ha hb sz (mem_triangles.mp tv) vu).imp_right (fun h => h.resolve_right nofive)
  have distinct : ∀ q, G.IsNClique 4 q → ∀ v ∈ L, ∀ w ∈ L, v ⊆ q → w ⊆ q → v = w := by
    intro q hq v hv w hw vq wq
    by_contra n
    exact four_intersection hq.card_eq (sizes _ hv) (sizes _ hw) vq wq (pk.2 _ hv _ hw n)
  have finish : ∀ v ∈ L, ∀ w ∈ L, v ≠ w → v ⊆ A → w ⊆ B → Fits G (A ∪ B) held L.card := by
    intro v hv w hw nw va wb
    have eq : L = {v,w} := by
      apply Subset.antisymm
      · intro r hr
        rcases which _ hr with ra | rb
        · exact mem_insert.mpr (Or.inl (distinct A ha r hr v hv ra va))
        · exact mem_insert.mpr (Or.inr (mem_singleton.mpr (distinct B hb r hr w hw rb wb)))
      · exact insert_subset hv (singleton_subset_iff.mpr hw)
    obtain ⟨x,sx,ex⟩ := star_from_face ha va (sizes _ hv) (safe _ hv)
    obtain ⟨y,sy,ey⟩ := star_from_face hb wb (sizes _ hw) (safe _ hw)
    have cross := pk.2 _ hv _ hw nw
    rw [ex,ey] at cross
    obtain ⟨cx,cy,n⟩ := double_necessary ha hb sz cross
    exact Or.inr (Or.inr ⟨by rw [eq,card_pair nw],A,B,x,y,ha,hb,rfl,sz,cx,cy,n,sx,sy⟩)
  rcases which _ hs with sa | sb
  · have tb := (which _ ht).resolve_left (fun ta => ne (distinct A ha s hs t ht sa ta))
    exact finish _ hs _ ht ne sa tb
  · have ta := (which _ ht).resolve_right (fun tb => ne (distinct B hb s hs t ht sb tb))
    exact finish _ ht _ hs ne.symm ta sb

theorem rank_test (hu : U ∈ blocks G) (P : Finset (Finset V)) :
    Fits G U (taken G P U) (blockLevel G P U) ∧
      ∀ n, Fits G U (taken G P U) n → n ≤ blockLevel G P U := by
  constructor
  · obtain ⟨L,pk,sz⟩ := exists_max_packing (availableRows G P U)
    have ok := local_necessary hu (packing_mono (filter_subset _ _) pk) (held := taken G P U)
      (fun t ht => (mem_filter.mp (pk.1 ht)).2)
    rw [sz] at ok
    exact ok
  · intro n fit
    obtain ⟨L,pk,sz,safe⟩ := fit.realize
    have p : Packing (availableRows G P U) L :=
      ⟨fun t ht => mem_filter.mpr ⟨pk.1 ht,safe t ht⟩,pk.2⟩
    exact sz ▸ packing_card_le p

end Tuza.Overlap
