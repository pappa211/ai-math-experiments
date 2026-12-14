import Research.Pair

namespace Tuza.Campaign
open Finset
set_option linter.unusedSectionVars false
variable {V : Type*} [Fintype V] [DecidableEq V]
variable {G H L : SimpleGraph V} {a b x : V} {t : Finset V} {P D : Finset (Finset V)}

theorem support_off (hp : P ⊆ triangles (cut G D)) : Disjoint (support P) D := by
  apply disjoint_left.mpr
  intro e he
  obtain ⟨u,hu,heu⟩ := mem_biUnion.mp he
  exact disjoint_left.mp (survives_cut.mp (hp hu)).2 heu

theorem cut_support_proper (hp : P ⊆ triangles G) (pos : P.Nonempty) :
    cut G (support P) < G := by
  apply lt_of_le_of_ne (cut_le ..)
  intro eq
  obtain ⟨u,hu⟩ := pos
  have ht : u ∈ triangles (cut G (support P)) := by rw [eq]; exact hp hu
  obtain ⟨e,he⟩ := edges_nonempty (s := u) (by rw [triangles_valid G _ (hp hu)]; decide)
  exact disjoint_left.mp (survives_cut.mp ht).2 he (mem_biUnion.mpr ⟨u,hu,he⟩)

/-- A general payment limit valid for a proper cut preserving both marks.
The removed set need only support a packing of the marked residual. -/
theorem cut_limit (h : Smallest L a b x) (proper : cut L D < L)
    (off : Disjoint D (marks a b x))
    (hp : Packing (triangles (cut L (marks a b x))) P) (inside : support P ⊆ D) :
    cost (cut L D) + 2 * P.card + 1 ≤ 2 * rank L := by
  have t := h.1.2.2.2.2.1
  have lo := t.2 _ proper.le
  unfold TuzaBound at lo
  have bound := extend (packing_mono (triangles_mono_graph (cut_le L (marks a b x))) hp) inside
  by_contra! high
  have tight : Tight (cut L D) :=
    ⟨by omega,fun _ le => t.2 _ (le.trans proper.le)⟩
  have ax : (cut L D).Adj a x :=
    ⟨h.1.2.1,disjoint_right.mp off (mem_insert_self ..)⟩
  have bx : (cut L D).Adj b x :=
    ⟨h.1.2.2.1,disjoint_right.mp off (mem_insert_of_mem (mem_singleton_self _))⟩
  have keep := marked_descent h proper ax bx tight
  have add := extend hp inside
  rw [cut_add,union_comm,←cut_add] at add
  have drop := (marked_residual h.1).2
  omega

theorem packing_cut_limit (h : Smallest L a b x)
    (hp : Packing (triangles (cut L (marks a b x))) P) (pos : P.Nonempty) :
    cost (cut L (support P)) + 2 * P.card + 1 ≤ 2 * rank L := by
  have pL := hp.1.trans (triangles_mono_graph (cut_le L (marks a b x)))
  exact cut_limit h (cut_support_proper pL pos) (support_off hp.1) hp Subset.rfl

theorem triangle_defect (h : Smallest L a b x)
    (ht : t ∈ triangles (cut L (marks a b x))) :
    rank (cut L (edges t)) + 1 = rank L ∧
    cost (cut L (edges t)) + 1 = 2 * rank (cut L (edges t)) := by
  have up := packing_cut_limit h (packing_singleton ht) (singleton_nonempty _)
  have sup : support {t} = edges t := by simp [support]
  rw [sup,card_singleton] at up
  have base := h.1.2.2.2.2.1
  have old := (survives_cut.mp ht).1
  have gain := append_one old Subset.rfl
  have lo := pay L (edges t)
  have size : (edges t).card = 3 := by simp [edges,triangles_valid L _ old]
  rw [size] at lo
  have good := base.2 _ (cut_le L (edges t))
  unfold TuzaBound at good
  have tight := base.1
  constructor <;> omega

theorem edge_defect (h : Smallest L a b x) {u v : V} (huv : L.Adj u v) :
    cost (cut L {{u,v}}) + 1 = 2 * rank L ∧ rank (cut L {{u,v}}) = rank L := by
  have t := h.1.2.2.2.2.1
  refine ⟨?_,single_avoid t _⟩
  have lo := pay L {{u,v}}
  rw [card_singleton] at lo
  have price := t.1
  by_cases hm : ({u,v} : Finset V) ∈ marks a b x
  · let A := marks a b x
    have up := pay (cut L {{u,v}}) (A.erase {u,v})
    have un : {{u,v}} ∪ A.erase {u,v} = A := by rw [singleton_union,insert_erase hm]
    have small : (A.erase {u,v}).card = 1 := by
      rw [card_erase_of_mem hm,marks_card h.1.1 h.1.2.1.ne]
    rw [cut_add,un,small] at up
    obtain ⟨res,rk⟩ := marked_residual h.1
    have c := res.1
    unfold A at up
    omega
  · have up := cut_limit h (cut_lt huv (mem_singleton_self _))
      (disjoint_singleton_left.mpr hm) (packing_empty _) (by simp [support])
    rw [card_empty] at up
    omega

theorem avoid_in_smaller (h : Smallest L a b x) (le : H < L) (tight : Tight H)
    {u v w : V} (uv : u ≠ v) (uw : H.Adj u w) (vw : H.Adj v w) (miss : ¬ H.Adj u v) :
    rank (cut H (marks u v w)) = rank H := by
  refine le_antisymm (rank_mono (cut_le ..)) (le_of_not_gt ?_)
  exact fun lt => h.2 H le ⟨u,v,w,uv,uw,vw,miss,tight,lt⟩

/-- Every available page on either mark is individually insertable. -/
theorem attainable_page (h : Smallest L a b x) {u v w : V}
    (m : ({u,v} : Finset V) ∈ marks a b x) (uv : L.Adj u v)
    (uw : (cut L (marks a b x)).Adj u w) (vw : (cut L (marks a b x)).Adj v w) :
    rank (cut (cut L (marks a b x)) (marks u v w)) + 1 = rank L := by
  obtain ⟨tight,rk⟩ := marked_residual h.1
  have eq := avoid_in_smaller h (cut_lt uv m) tight uv.ne uw vw (fun e => e.2 m)
  rw [eq,rk]

end Tuza.Campaign
