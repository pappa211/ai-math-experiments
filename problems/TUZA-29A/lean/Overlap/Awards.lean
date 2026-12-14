import Overlap.Destinations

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

structure Award (G : SimpleGraph V) (P : Finset (Finset V)) (U : Finset V)
    (A : Finset (Finset V)) : Prop where
  sub : A ⊆ taken G P U
  size : (taken G P U).card ≠ 2 ∨ blockLevel G P U ≠ 0 →
    A.card ≤ ((taken G P U).card + 2) / 3
  force : ∀ e, Critical G P U e → (taken G P U).card = 2 → e ∈ support (allTagged G P) → e ∈ A
  prefer : ∀ e, Critical G P U e → e ∈ support (allTagged G P) → A.Nonempty

theorem awards (p : Peak G P) : ∃ alloc : Finset V → Finset (Finset V),
    (∀ U ∈ blocks G, Award G P U (alloc U)) ∧
    (∀ I ∈ allTagged G P, ∃ e ∈ edges I, e ∈ (blocks G).biUnion alloc) ∧
    (∑ U ∈ blocks G, (alloc U).card) ≤ (allTagged G P).card := by
  classical
  obtain ⟨f,ok,force,pref,cap⟩ := destinations p
  let E (i : ↥(allTagged G P)) := (ok i).2.choose
  have side : ∀ i, E i ∈ edges i.val ∧ E i ∈ taken G P (f i) := fun i =>
    (ok i).2.choose_spec
  let fib (U : Finset V) := univ.filter (fun i => f i = U)
  let alloc (U : Finset V) := (fib U).image E
  have in_alloc : ∀ i, E i ∈ alloc (f i) := fun i => mem_image_of_mem E
    (mem_filter.mpr ⟨mem_univ _,rfl⟩)
  refine ⟨alloc,?_,?_,?_⟩
  · intro U hu
    refine ⟨?_,fun h => card_image_le.trans (cap U h),?_,?_⟩
    · intro e he
      obtain ⟨i,hi,rfl⟩ := mem_image.mp he
      rw [← (mem_filter.mp hi).2]
      exact (side i).2
    · intro e c two h
      obtain ⟨I,hi,ei⟩ := support_iff.mp h
      let i : ↥(allTagged G P) := ⟨I,hi⟩
      have eq := force i U ⟨⟨e,ei,c⟩,two⟩
      have hs : E i ∈ taken G P U := eq ▸ (side i).2
      have same := (block_iff.mp hu).1.one_tag (p.pk.1 (all_info p i).1) ei (side i).1
        (mem_edges.mp (graph_iff.mp (mem_inter.mp c.held).1).1).1
        (mem_edges.mp (graph_iff.mp (mem_inter.mp hs).1).1).1
      rw [same,← eq]
      exact in_alloc i
    · intro e c h
      obtain ⟨I,hi,ei⟩ := support_iff.mp h
      obtain ⟨i,eq⟩ := pref ⟨I,hi⟩ U ⟨e,ei,c⟩
      exact ⟨E i,eq ▸ in_alloc i⟩
  · intro I hi
    let i : ↥(allTagged G P) := ⟨I,hi⟩
    exact ⟨E i,(side i).1,mem_biUnion.mpr ⟨f i,(ok i).1,in_alloc i⟩⟩
  · have eq : (univ : Finset ↥(allTagged G P)).card = ∑ U ∈ blocks G, (fib U).card :=
      card_eq_sum_card_fiberwise (f := f) (fun i _ => (ok i).1)
    refine le_trans (sum_le_sum (s := blocks G) (f := fun U => (alloc U).card)
      (g := fun U => (fib U).card) (fun _ _ => card_image_le)) ?_
    rw [← eq,card_univ,Fintype.card_coe]

def Star (M : Finset (Finset V)) : Prop := M = ∅ ∨ ∃ x, ∀ e ∈ M, x ∈ e

theorem Star.sub (h : Star M) (sub : S ⊆ M) : Star S := by
  rcases h with h | ⟨x,hx⟩
  · exact Or.inl (Subset.antisymm (h ▸ sub) (empty_subset _))
  exact Or.inr ⟨x,fun _ he => hx _ (sub he)⟩

def Release (G : SimpleGraph V) (P : Finset (Finset V)) (U : Finset V) (ask sel paid : Finset (Finset V)) : Prop :=
  ∀ e ∈ ask, e ∈ sel → (taken G P U).card = 3 ∧ ∃ f ∈ paid, f ∈ edges U

structure Policy (G : SimpleGraph V) (P : Finset (Finset V)) (U : Finset V)
    (alloc fixed risk ask : Finset (Finset V)) (n : ℕ) : Prop where
  bill : 12 * n + 6 * risk.card ≤ 24 * blockLevel G P U + 6 * (taken G P U).card +
    6 * alloc.card + 6 * ask.card
  losses : ∀ Q, Packing (exposedRows G) Q → blockLevel G Q U < blockLevel G P U →
    blockLevel G P U ≤ blockLevel G Q U + 1 ∧
    (¬ Disjoint (taken G Q U \ taken G P U) (fixed ∪ risk) ∨
      (Single G U ∧ ¬ Star (taken G Q U \ taken G P U)))
  danger : risk ⊆ graphEdges G U \ taken G P U
  requests : ∀ e ∈ ask, Critical G P U e ∧ e ∉ support (allTagged G P) ∧
    ((taken G P U).card = 2 ∨ ((taken G P U).card = 3 ∧ ask = {e}))
  finish : ∀ sel paid, Release G P U ask sel paid →
    ∃ B, Covers (insideRows G U) (B ∪ paid) ∧ fixed ∪ alloc ∪ (ask \ sel) ⊆ B ∧
      B.card + (ask ∩ sel).card ≤ n

end Tuza.Overlap
