import Overlap.Residual

/-! Concrete local star conditions imply simultaneous internal availability. -/
namespace Tuza.Overlap
open Finset Tuza.Campaign
set_option linter.unusedSectionVars false
universe u
variable {V : Type u} [DecidableEq V]
variable {F P Q : Finset (Finset V)} {s t e f g : Finset V}
variable [Fintype V] {G : SimpleGraph V}
variable {A B C U W Z : Finset V} {x y : V}

variable {held R : Finset (Finset V)} {n : ℕ}

def OnStar (A : Finset V) (x : V) (held : Finset (Finset V)) : Prop :=
  x ∈ A ∧ ∀ e ∈ held, e ∈ edges A → x ∈ e

def Fits (G : SimpleGraph V) (U : Finset V) (held : Finset (Finset V)) (n : ℕ) : Prop :=
  n = 0 ∨
  (n = 1 ∧ ∃ A x, G.IsNClique 4 A ∧ A ⊆ U ∧ OnStar A x held) ∨
  (n = 2 ∧ ∃ A B x y, G.IsNClique 4 A ∧ G.IsNClique 4 B ∧ A ∪ B = U ∧ U.card = 5 ∧
    x ∈ A ∩ B ∧ y ∈ A ∩ B ∧ x ≠ y ∧ OnStar A x held ∧ OnStar B y held)

theorem one_from_star (ha : G.IsNClique 4 A) (sub : A ⊆ U) (s : OnStar A x held) :
    A.erase x ∈ insideRows G U ∧ Disjoint (edges (A.erase x)) held := by
  have sz : (A.erase x).card = 3 := by rw [card_erase_of_mem s.1,ha.card_eq]
  refine ⟨inside_iff.mpr ⟨mem_triangles.mpr (subset_clique ha (erase_subset _ _) sz),
    (erase_subset _ _).trans sub⟩,?_⟩
  apply disjoint_left.mpr
  intro e he hh
  exact notMem_erase x A (side_points he (s.2 e hh (edges_mono (erase_subset _ _) he)))

theorem star_from_face (ha : G.IsNClique 4 A) (sub : t ⊆ A) (sz : t.card = 3)
    (dis : Disjoint (edges t) held) : ∃ x, OnStar A x held ∧ t = A.erase x := by
  obtain ⟨x,hx,hn⟩ := exists_mem_notMem_of_card_lt_card (s := t) (t := A)
    (by rw [sz,ha.card_eq]; decide)
  have eq : t = A.erase x := eq_of_subset_of_card_le (by
    intro y hy
    exact mem_erase.mpr ⟨fun e => hn (e ▸ hy),sub hy⟩) (by rw [card_erase_of_mem hx,ha.card_eq,sz])
  refine ⟨x,⟨hx,?_⟩,eq⟩
  intro e he ea
  by_contra n
  apply disjoint_left.mp dis _ he
  rw [eq]
  exact mem_edges.mpr ⟨fun y hy => mem_erase.mpr
    ⟨fun h => n (h ▸ hy),side_points ea hy⟩,(mem_edges.mp ea).2⟩

theorem double_cross (ha : G.IsNClique 4 A) (hb : G.IsNClique 4 B) (sz : (A ∪ B).card = 5)
    (hx : x ∈ A ∩ B) (hy : y ∈ A ∩ B) (ne : x ≠ y) :
    Disjoint (edges (A.erase x)) (edges (B.erase y)) := by
  have h := card_union_add_card_inter A B
  rw [ha.card_eq,hb.card_eq,sz] at h
  have hy' : y ∈ (A ∩ B).erase x := mem_erase.mpr ⟨ne.symm,hy⟩
  have sub : A.erase x ∩ B.erase y ⊆ ((A ∩ B).erase x).erase y := by
    intro v hv
    obtain ⟨va,vb⟩ := mem_inter.mp hv
    obtain ⟨nx,va⟩ := mem_erase.mp va
    obtain ⟨ny,vb⟩ := mem_erase.mp vb
    exact mem_erase.mpr ⟨ny,mem_erase.mpr ⟨nx,mem_inter.mpr ⟨va,vb⟩⟩⟩
  apply sides_disjoint_iff.mpr
  apply (card_le_card sub).trans
  rw [card_erase_of_mem hy',card_erase_of_mem hx]
  omega

theorem two_pack (ht : t ∈ F) (hs : s ∈ F) (sz : t.card = 3)
    (dis : Disjoint (edges t) (edges s)) :
    Packing F {t,s} ∧ ({t,s} : Finset (Finset V)).card = 2 := by
  have sep : ∀ v ∈ ({t} : Finset (Finset V)), ∀ w ∈ ({s} : Finset (Finset V)),
      Disjoint (edges v) (edges w) := by
    intro v hv w hw
    rwa [mem_singleton.mp hv,mem_singleton.mp hw]
  have ne : t ≠ s := by
    intro eq
    obtain ⟨e,he⟩ := edges_nonempty (s := t) (by omega)
    exact disjoint_left.mp dis he (eq ▸ he)
  refine ⟨?_,card_pair ne⟩
  simpa only [union_idempotent,singleton_union] using
    packing_union (packing_singleton ht) (packing_singleton hs) sep

theorem Fits.realize (fit : Fits G U held n) :
    ∃ L, Packing (insideRows G U) L ∧ L.card = n ∧ ∀ t ∈ L, Disjoint (edges t) held := by
  rcases fit with eq | ⟨eq,A,x,ha,sub,s⟩ | ⟨eq,A,B,x,y,ha,hb,rfl,sz,hx,hy,ne,s,t⟩
  · exact ⟨∅,packing_empty _,eq.symm,by simp⟩
  · obtain ⟨mem,d⟩ := one_from_star ha sub s
    exact ⟨_,packing_singleton mem,(card_singleton _).trans eq.symm,fun _ ht =>
      (mem_singleton.mp ht).symm ▸ d⟩
  · obtain ⟨ma,da⟩ := one_from_star ha (subset_union_left (s₂ := B)) s
    obtain ⟨mb,db⟩ := one_from_star hb (subset_union_right (s₁ := A)) t
    have tri := triangles_valid G _ (inside_iff.mp ma).1
    obtain ⟨pk,sz'⟩ := two_pack ma mb tri (double_cross ha hb sz hx hy ne)
    refine ⟨_,pk,sz'.trans eq.symm,?_⟩
    intro v hv
    rcases mem_insert.mp hv with rfl | hv
    · exact da
    · rwa [mem_singleton.mp hv]

theorem Fits.available (cap : GlobalCap G) (hu : U ∈ blocks G)
    (fit : Fits G U (held ∪ (graphEdges G U ∩ support R)) n) :
    Available (rest G) (graphEdges G U) held R n := by
  obtain ⟨L,pk,sz,dis⟩ := fit.realize
  refine ⟨L,packing_mono (block_rest cap hu) pk,sz,?_,?_⟩
  · intro e he
    obtain ⟨t,ht,het⟩ := support_iff.mp he
    exact inside_edges (pk.1 ht) het
  · apply disjoint_left.mpr
    intro e he
    obtain ⟨t,ht,het⟩ := support_iff.mp he
    exact disjoint_left.mp (dis _ ht) het

end Tuza.Overlap
