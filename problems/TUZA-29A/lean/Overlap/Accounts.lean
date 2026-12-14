import Mathlib.Algebra.BigOperators.Ring.Finset
import Overlap.Joint
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-! Section 7.5. Costs are nonnegative twelfths. Positive and negative
parts of a block balance have separate fields to avoid truncated subtraction. -/
namespace Tuza.Overlap
open Finset Tuza.Campaign
set_option linter.unusedSectionVars false
universe u
variable {V : Type u} [DecidableEq V]
variable {F P Q : Finset (Finset V)} {s t e f g : Finset V}

structure BlockBill where
  occupied : ℕ
  purchases : ℕ
  surplus : ℕ
  deficit : ℕ
  initialDeficit : ℕ
  direct : ℕ
  requests : ℕ
  assigned : ℕ
  initial : ℕ
  extras : ℕ
  exceptions : ℕ
  protection : ℕ

def BlockBill.increase (b : BlockBill) := b.extras + b.exceptions + b.protection

structure BlockBill.Valid (b : BlockBill) (level : ℕ) : Prop where
  balance : 24 * level + 6 * b.occupied + b.deficit = 12 * b.purchases + b.surplus
  split : b.deficit = b.initialDeficit + 6 * b.direct + 6 * b.requests
  funded : b.increase + b.initialDeficit ≤ b.surplus + 6 * b.assigned + 12 * b.initial

theorem BlockBill.local_bound {b : BlockBill} {level : ℕ} (h : b.Valid level) :
    12 * b.purchases + b.increase ≤
      24 * level + 6 * b.occupied + 6 * (b.direct + b.assigned) +
      6 * b.requests + 12 * b.initial := by
  obtain ⟨h₁,h₂,h₃⟩ := h
  omega

/-- The four possible Stage II receiving costs are all bounded by eight.
One receiving entry records the single closing edge. -/
structure RecordBill where
  first : ℕ
  second : ℕ
  receiving : ℕ

def RecordBill.total (b : RecordBill) := b.first + b.second + b.receiving

def RecordBill.Allowed (b : RecordBill) : Prop :=
  (b.first ≤ 10 ∧ b.second ≤ 10 ∧ b.receiving ≤ 4) ∨
  (b.first ≤ 8 ∧ b.second ≤ 8 ∧ b.receiving ≤ 8)

theorem RecordBill.bound {b : RecordBill} (h : b.Allowed) : b.total ≤ 24 := by
  unfold RecordBill.Allowed at h
  unfold RecordBill.total
  omega

variable {ι : Type*} [DecidableEq ι] {B C : Finset ι}
variable {level : ι → ℕ} {bill : ι → BlockBill}
variable {R D₀ : Finset (Finset V)} {charge : Finset V → RecordBill}

/-- The single collective cost premise deliberately makes no per-owner claim
about the cover produced by rounding. -/
structure Accounts (B : Finset ι) (level : ι → ℕ) (bill : ι → BlockBill)
    (R : Finset (Finset V)) (charge : Finset V → RecordBill) (owners init h cost : ℕ) : Prop where
  blocks : ∀ i ∈ B, (bill i).Valid (level i)
  records : ∀ t ∈ R, (charge t).Allowed
  allocated : (∑ i ∈ B, ((bill i).direct + (bill i).assigned)) ≤ h
  paired : (∑ i ∈ B, (bill i).initial) = 2 * init
  cover : 12 * cost + 6 * h + 6 * (∑ i ∈ B, (bill i).requests) +
      6 * (∑ i ∈ B, (bill i).occupied) ≤
      24 * owners + 12 * (∑ i ∈ B, (bill i).purchases) +
      (∑ i ∈ B, (bill i).increase) + ∑ t ∈ R, (charge t).total

theorem Accounts.global_bound {owners init h cost : ℕ}
    (a : Accounts B level bill R charge owners init h cost) :
    12 * cost ≤ 24 * (owners + (∑ i ∈ B, level i) + (init + R.card)) := by
  have hbl := sum_le_sum (s := B) (fun i hi => BlockBill.local_bound (a.blocks i hi))
  simp only [sum_add_distrib, ← mul_sum] at hbl
  have hrec := sum_le_sum (s := R) (fun t ht => RecordBill.bound (a.records t ht))
  simp only [sum_const,smul_eq_mul] at hrec
  have ha := a.allocated
  rw [sum_add_distrib] at ha
  have hp := a.paired
  have hc := a.cover
  omega

variable {debit : Finset V → Finset (Finset V)} {closing : Finset V → Finset V}
variable {tags reserve : ι → Finset (Finset V)} {h : ℕ}

/-- Meet the cost inequality with the witness from the SAME deletion and
record sets. This is a conditional reduction for the part outside K5s. -/
theorem joint_bound (hf : Triangles F) (hp : Packing F P) (hr : R ⊆ F)
    (book : Booked P D₀ R debit closing)
    (ready : BlocksReady F P D₀ R debit B C tags reserve level)
    (hc : Covers F Q) (a : Accounts B level bill R charge P.card D₀.card h Q.card) :
    tau F ≤ 2 * nu F := by
  have lower := simultaneous_lower hf hp hr book ready
  have upper := a.global_bound
  have := tau_le_card hc
  omega

/-- Restoring an edge-disjoint component, e.g. the family in all K5s. -/
theorem restore {K U L : Finset (Finset V)} (hf : Triangles F) (hk : Triangles K)
    (sep : ∀ s ∈ F, ∀ t ∈ K, Disjoint (edges s) (edges t))
    (base : tau F ≤ 2 * nu F) (cover : Covers K U) (pack : Packing K L)
    (cost : U.card ≤ 2 * L.card) : tau (F ∪ K) ≤ 2 * nu (F ∪ K) := by
  obtain ⟨A,p,eq⟩ := exists_max_packing F
  have rank := nu_union_lower hf p (fun s hs => sep _ (p.1 hs))
  have bill' := tau_union_le hf hk
  have := tau_le_card cover
  have := packing_card_le pack
  omega

end Tuza.Overlap
