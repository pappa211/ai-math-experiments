import Overlap.Peak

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

variable {K : Finset (Finset V)}

theorem ranks_compare (sub : H ⊆ blocks G)
    (test : ∀ U ∈ blocks G, blockLevel G P U + (if U ∈ H then 1 else 0) ≤
      blockLevel G Q U + (if U ∈ N then 1 else 0)) :
    rankScore G P + H.card ≤ rankScore G Q + N.card := by
  have z := sum_le_sum test
  have hh : (blocks G).filter (fun U => U ∈ H) = H := by
    ext U
    exact ⟨fun h => (mem_filter.mp h).2,fun h => mem_filter.mpr ⟨sub h,h⟩⟩
  have nn : (blocks G).filter (fun U => U ∈ N) ⊆ N := fun _ h => (mem_filter.mp h).2
  simp only [sum_add_distrib,← sum_filter,hh,sum_const,smul_eq_mul,mul_one] at z
  exact z.trans (Nat.add_le_add_left (card_le_card nn) _)

theorem level_mono (h : taken G Q U ⊆ taken G P U) :
    blockLevel G P U ≤ blockLevel G Q U := by
  apply nu_mono
  intro t ht
  obtain ⟨mem,d⟩ := mem_filter.mp ht
  exact mem_filter.mpr ⟨mem,Disjoint.mono_right h d⟩

theorem unattacked (_hu : U ∈ blocks G) (es : e ∈ edges I)
    (_inside : e ∈ graphEdges G U) (p : Peak G P) (hi : I ∈ P)
    (del : I ∈ D) (no : Disjoint (graphEdges G U) (support R)) :
    taken G (changed P D R) U ⊆ (taken G P U).erase e := by
  intro f hf
  obtain ⟨gu,hf⟩ := mem_inter.mp hf
  obtain ⟨t,ht,ft⟩ := support_iff.mp hf
  rcases mem_union.mp ht with hr | ht
  · exact (disjoint_left.mp no gu (support_iff.mpr ⟨t,hr,ft⟩)).elim
  obtain ⟨hp,hn⟩ := mem_sdiff.mp ht
  refine mem_erase.mpr ⟨?_,mem_inter.mpr ⟨gu,support_iff.mpr ⟨t,hp,ft⟩⟩⟩
  rintro rfl
  exact hn ((same_owner p.pk.2 hi hp es ft) ▸ del)

def Single (G : SimpleGraph V) (U : Finset V) : Prop :=
  G.IsNClique 4 U ∧ ∀ C, G.IsNClique 4 C → ∀ e ∈ edges U, e ∈ edges C → C = U

structure Critical (G : SimpleGraph V) (P : Finset (Finset V)) (U e : Finset V) : Prop where
  block : U ∈ blocks G
  single : Single G U
  zero : blockLevel G P U = 0
  held : e ∈ taken G P U
  star : ∃ x, OnStar U x ((taken G P U).erase e)

theorem single_good (hu : U ∈ blocks G) (ha : G.IsNClique 4 U) (s : OnStar U x (taken G Q U)) :
    1 ≤ blockLevel G Q U :=
  (rank_test hu Q).2 _ (Or.inr (Or.inl ⟨rfl,U,x,ha,Subset.rfl,s⟩))

theorem Critical.gain (h : Critical G P U e) (sub : taken G Q U ⊆ (taken G P U).erase e) :
    1 ≤ blockLevel G Q U := by
  obtain ⟨x,hx,ok⟩ := h.star
  exact single_good h.block h.single.1 (x := x) ⟨hx,fun f hf => ok _ (sub hf)⟩

theorem Critical.same (h : Critical G P U e) (k : Critical G P T f) (p : Peak G P)
    (hi : I ∈ P) (ei : e ∈ edges I) (fi : f ∈ edges I) : U = T := by
  by_contra ne
  let Q := changed P {I} ∅
  have q : Batch (exposedRows G) P {I} ∅ := ⟨packing_empty _,by simp⟩
  have no : ∀ Y, Disjoint (graphEdges G Y) (support (∅ : Finset (Finset V))) := by
    intro Y
    exact disjoint_left.mpr fun _ _ he => by
      obtain ⟨_,ht,_⟩ := support_iff.mp he
      simp at ht
  have one : 1 ≤ blockLevel G Q U := h.gain (unattacked h.block ei
    (mem_inter.mp h.held).1 p hi (mem_singleton_self _) (no _))
  have two : 1 ≤ blockLevel G Q T := k.gain (unattacked k.block fi
    (mem_inter.mp k.held).1 p hi (mem_singleton_self _) (no _))
  have sub : ({U,T} : Finset (Finset V)) ⊆ blocks G :=
    insert_subset h.block (singleton_subset_iff.mpr k.block)
  have le : rankScore G P + ({U,T} : Finset (Finset V)).card ≤ rankScore G Q + (∅ : Finset (Finset V)).card := by
    apply ranks_compare sub
    intro Y hy
    rw [if_neg (notMem_empty _),add_zero]
    split
    next mem =>
      rcases mem_insert.mp mem with rfl | mem
      · rw [h.zero]; exact one
      · rw [mem_singleton.mp mem,k.zero]; exact two
    next =>
      rw [add_zero]
      apply level_mono
      intro a ha
      obtain ⟨gu,ha⟩ := mem_inter.mp ha
      obtain ⟨t,ht,at'⟩ := support_iff.mp ha
      have hm : t ∈ P := by
        rcases mem_union.mp ht with h | h
        · exact (notMem_empty _ h).elim
        · exact (mem_sdiff.mp h).1
      exact mem_inter.mpr ⟨gu,support_iff.mpr ⟨t,hm,at'⟩⟩
  rw [card_pair ne,card_empty] at le
  change rankScore G P + 2 ≤ rankScore G (changed P {I} ∅) + 0 at le
  have eq := (p.test q (singleton_subset_iff.mpr hi) (by rw [card_singleton,card_empty]; omega)).2.1
  rw [card_singleton,card_empty] at eq
  omega

theorem Critical.same_tag (h : Critical G P U e) (k : Critical G P T f) (p : Peak G P)
    (hi : I ∈ P) (ei : e ∈ edges I) (fi : f ∈ edges I) : e = f := by
  have eq := h.same k p hi ei fi
  subst T
  exact (block_iff.mp h.block).1.one_tag (p.pk.1 hi) ei fi
    (mem_edges.mp (graph_iff.mp (mem_inter.mp h.held).1).1).1
    (mem_edges.mp (graph_iff.mp (mem_inter.mp k.held).1).1).1

end Tuza.Overlap
