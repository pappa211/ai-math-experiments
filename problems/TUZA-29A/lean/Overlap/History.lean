import Overlap.Ranks

/-! Prefix invariant for actual insertions. At each step freshness refers
to the initial deletions and every earlier record, never to a changed P. -/
namespace Tuza.Overlap
open Finset Tuza.Campaign
set_option linter.unusedSectionVars false
universe u
variable {V : Type u} [DecidableEq V]
variable {F P Q : Finset (Finset V)} {s t e f g : Finset V}
variable [Fintype V] {G : SimpleGraph V}
variable {I J W Z X b c a k : Finset V} {D R M : Finset (Finset V)}
variable {x y z d d' : V}

variable {D₀ : Finset (Finset V)}
variable {debit : Finset V → Finset (Finset V)} {closing : Finset V → Finset V}

inductive History (F P D₀ : Finset (Finset V))
    (debit : Finset V → Finset (Finset V)) (closing : Finset V → Finset V) :
    Finset (Finset V) → Prop where
  | start (sub : D₀ ⊆ P) : History F P D₀ debit closing ∅
  | record {R : Finset (Finset V)} {I J a k X : Finset V}
      (earlier : History F P D₀ debit closing R)
      (row : Binary F P I J a k X) (endpoints : debit X = {I,J})
      (fresh : Disjoint (debit X) (deleted D₀ R debit))
      (leg : closing X ∈ edges X) (free : closing X ∉ support P)
      (newLeg : ∀ t ∈ R, closing X ≠ closing t) :
      History F P D₀ debit closing (insert X R)

theorem Binary.only_closing (r : Binary F P I J a k X) (h : Frame G F P)
    (hc : c ∈ edges X) (free : c ∉ support P) (he : e ∈ edges X) (hne : e ∉ support P) :
    e = c := by
  have sub : ({a,k} : Finset (Finset V)) ⊆ edges X :=
    insert_subset r.xa (singleton_subset_iff.mpr r.xd)
  have nos : ∀ f, f ∉ support P → f ∉ ({a,k} : Finset (Finset V)) := by
    intro f hh hf
    rcases mem_insert.mp hf with rfl | hk
    · exact hh (support_iff.mpr ⟨I,r.left,r.first⟩)
    · exact hh (support_iff.mpr ⟨J,r.right,(mem_singleton.mp hk).symm ▸ r.second⟩)
  have le : (edges X \ ({a,k} : Finset (Finset V))).card ≤ 1 := by
    have hh := card_sdiff_add_card_eq_card sub
    rw [card_pair r.diff,edges_size (h.sizes _ r.row)] at hh
    omega
  exact card_le_one_iff.mp le (mem_sdiff.mpr ⟨he,nos _ hne⟩) (mem_sdiff.mpr ⟨hc,nos _ free⟩)

theorem History.invariant (l : History F P D₀ debit closing R) (h : Frame G F P) :
    R ⊆ F ∧ Booked P D₀ R debit closing := by
  induction l with
  | start sub =>
    exact ⟨empty_subset _,sub,by simp,by simp,by simp,by simp,by simp,by simp,by simp⟩
  | @record R I J a k X _ r ends fresh leg free newLeg ih =>
    obtain ⟨sub,book⟩ := ih
    have left : I ∈ debit X := by rw [ends]; simp
    have right : J ∈ debit X := by rw [ends]; simp
    have prev : ∀ t ∈ R, Disjoint (debit X) (debit t) := fun t ht =>
      Disjoint.mono_right (fun _ he => mem_union_right _ (mem_biUnion.mpr ⟨t,ht,he⟩)) fresh
    refine ⟨insert_subset r.row sub,book.initial,?_,?_,?_,?_,?_,?_,?_⟩
    · intro t ht
      rcases mem_insert.mp ht with rfl | ht
      · rw [ends]
        exact insert_subset r.left (singleton_subset_iff.mpr r.right)
      · exact book.owners _ ht
    · intro t ht
      rcases mem_insert.mp ht with rfl | ht
      · rw [ends,card_pair (r.owners_ne h)]
      · exact book.two _ ht
    · intro t ht
      rcases mem_insert.mp ht with rfl | ht
      · exact Disjoint.mono_left subset_union_left fresh.symm
      · exact book.fresh _ ht
    · intro s hs t ht ne
      rcases mem_insert.mp hs with es | hs <;> rcases mem_insert.mp ht with et | ht
      · exact (ne (es.trans et.symm)).elim
      · exact es.symm ▸ prev _ ht
      · exact et.symm ▸ (prev _ hs).symm
      · exact book.separate _ hs _ ht ne
    · intro t ht
      rcases mem_insert.mp ht with rfl | ht
      · exact r.uses h.pack.2 left right
      · exact book.contacts _ ht
    · intro t ht
      rcases mem_insert.mp ht with rfl | ht
      · exact fun _ he hn => r.only_closing h leg free he hn
      · exact book.only _ ht
    · intro s hs t ht eq
      rcases mem_insert.mp hs with es | hs <;> rcases mem_insert.mp ht with et | ht
      · exact es.trans et.symm
      · rw [es] at eq
        exact (newLeg _ ht eq).elim
      · rw [et] at eq
        exact (newLeg _ hs eq.symm).elim
      · exact book.injective _ hs _ ht eq

end Tuza.Overlap
