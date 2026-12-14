import Overlap.History

/-! The exact A reduction. All graph facts here refer to the original G.
A plan must provide an actual history, geometric fits, payments and budgets.
Its conclusion contains neither a packing lower bound nor an extremal inequality. -/
namespace Tuza.Overlap
open Finset Tuza.Campaign
set_option linter.unusedSectionVars false
universe u
variable {V : Type u} [DecidableEq V]
variable {F P Q : Finset (Finset V)} {s t e f g : Finset V}
variable [Fintype V] {G : SimpleGraph V}
variable {A B C U W Z : Finset V} {x y : V}

noncomputable def allTagged (G : SimpleGraph V) (P : Finset (Finset V)) : Finset (Finset V) :=
  P.filter (fun t => edges t ⊆ (blocks G).biUnion (graphEdges G))

noncomputable def hold (G : SimpleGraph V) (P C : Finset (Finset V))
    (drop : Finset V → Finset V) (U : Finset V) : Finset (Finset V) :=
  if U ∈ C then (taken G P U).erase (drop U) else taken G P U

/-- C is the set of committed blocks. The designated tag there is removed
from the old occupancy even if several more old contacts later disappear. -/
structure PlanA (G : SimpleGraph V) (P : Finset (Finset V)) where
  initial : Finset (Finset V)
  records : Finset (Finset V)
  debit : Finset V → Finset (Finset V)
  closing : Finset V → Finset V
  C : Finset (Finset V)
  drop : Finset V → Finset V
  blockPay : Finset V → Finset (Finset V)
  outsidePay : Finset (Finset V)
  bill : Finset V → BlockBill
  charge : Finset V → RecordBill
  history : History (exposedRows G) P initial debit closing records
  committed : C ⊆ blocks G
  gains : C.card = 2 * (initial.card + records.card)
  removed : ∀ U ∈ C, drop U ∈ taken G P U ∧
    drop U ∈ support (deleted initial records debit)
  stars : ∀ U ∈ blocks G, Fits G U
    (hold G P C drop U ∪ (graphEdges G U ∩ support records))
    (blockLevel G P U + if U ∈ C then 1 else 0)
  blockFaces : ∀ U ∈ blocks G, Covers (insideRows G U) (blockPay U)
  exteriorRows : Covers (exposedRows G) (outsidePay ∪ (blocks G).biUnion blockPay)
  counts : ∀ U ∈ blocks G, (bill U).occupied = (taken G P U).card ∧
    (bill U).purchases = if U.card = 4 then 2 else 3
  accounts : Accounts (blocks G) (blockLevel G P) bill records charge
    P.card initial.card (allTagged G P).card (outsidePay ∪ (blocks G).biUnion blockPay).card

theorem PlanA.ready (p : PlanA G P) (cap : GlobalCap G) (h : Frame G (exposedRows G) P) :
    BlocksReady (rest G) P p.initial p.records p.debit (blocks G) p.C
      (graphEdges G) (hold G P p.C p.drop) (blockLevel G P) := by
  refine ⟨p.committed,p.gains,?_,?_,fun i hi => Fits.available cap hi (p.stars i hi)⟩
  · intro i hi j hj ne
    exact (block_iff.mp hi).1.disjoint (block_iff.mp hj).1 cap ne
  · intro i hi t ht e he hei
    have tk : e ∈ taken G P i := mem_inter.mpr ⟨hei,support_iff.mpr ⟨t,ht,he⟩⟩
    by_cases hc : i ∈ p.C
    · by_cases eq : e = p.drop i
      · right
        obtain ⟨s,hs,hes⟩ := support_iff.mp (p.removed i hc).2
        have hp := (p.history.invariant h).2.deleted_sub hs
        have et := same_owner h.pack.2 ht hp (eq ▸ he) hes
        exact et.symm ▸ hs
      · left
        rw [hold,if_pos hc]
        exact mem_erase.mpr ⟨eq,tk⟩
    · left
      rwa [hold,if_neg hc]

theorem PlanA.bound (p : PlanA G P) (cap : GlobalCap G) (h : Frame G (exposedRows G) P) :
    TuzaBound G := by
  obtain ⟨recs,book⟩ := p.history.invariant h
  have valid : Triangles (rest G) := triangles_mono sdiff_subset (triangles_valid G)
  have cov := residual_cover cap p.exteriorRows p.blockFaces
  exact restore_fives cap (joint_bound valid (packing_mono exposed_rest h.pack)
    (recs.trans exposed_rest) book (p.ready cap h) cov p.accounts)

/-- Unproved construction task, with the actual exterior scores fixed.
The same optimum must generate all decisions. -/
def AllocationConstruction : Prop :=
  ∀ (V : Type u) [Fintype V] [DecidableEq V] (G : SimpleGraph V), GlobalCap G →
    ∀ P, Optimum (exposedRows G) P (rankScore G) (tagScore G) → Nonempty (PlanA G P)

/-- Conditional only. The construction premise still needs Sections 4–7. -/
theorem theoremA_of_allocation (construct : AllocationConstruction.{u}) : TheoremA.{u} := by
  intro V _ _ G cap
  obtain ⟨P,h,opt⟩ := actual_optimum G
  obtain ⟨plan⟩ := construct V G cap P opt
  exact plan.bound cap h

end Tuza.Overlap
