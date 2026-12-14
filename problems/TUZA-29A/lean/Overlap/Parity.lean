import Overlap.Slots

/-! The relevant cycle obstruction can be expressed without walks. With
at most one terminal, or at most two high terminals, the induced graph
must be two-colorable. This also permits even all-spoke cycles. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α]
variable {G : SimpleGraph α} {U R S T C : Finset α} {x y z w : α}
variable {L K : Finset (Finset α)}

variable {A H D : Finset α} {wt : α → ℕ}
variable {β : Type*} [DecidableEq β] {B : Finset (Finset β)} {owner : β → α}

def Tiny (wt : α → ℕ) (R : Finset α) : Prop :=
  R.card ≤ 1 ∨ (R.card ≤ 2 ∧ ∀ x ∈ R, 3 ≤ wt x)

def TwoColors (G : SimpleGraph α) (U : Finset α) : Prop :=
  ∃ c : α → Bool, ∀ a ∈ U, ∀ b ∈ U, G.Adj a b → c a ≠ c b

def Parity (G : SimpleGraph α) (A H : Finset α) (wt : α → ℕ) : Prop :=
  ∀ R ⊆ H, Tiny wt R → TwoColors G (A ∪ R)

structure PathData (G : SimpleGraph α) (A H : Finset α) (wt : α → ℕ)
    (B : Finset (Finset β)) (owner : β → α) : Prop where
  sep : Disjoint A H
  deg : LowDegree G (A ∪ H) 2
  par : Parity G A H wt
  slots : SlotData H B owner wt

def Picks (G : SimpleGraph α) (A H : Finset α) (wt : α → ℕ)
    (B : Finset (Finset β)) (owner : β → α) : Prop :=
  ∃ S ⊆ A ∪ H, Stable G S ∧ (∀ T ∈ B, ∃ t ∈ T, owner t ∉ S) ∧
    6 * A.card + (∑ x ∈ H, wt x) ≤ 12 * S.card

theorem TwoColors.shrink (c : TwoColors G U) (sub : S ⊆ U) : TwoColors G S := by
  obtain ⟨c,hc⟩ := c
  exact ⟨c,fun a ha b hb => hc _ (sub ha) _ (sub hb)⟩

theorem Parity.shrink (p : Parity G A H wt) (sa : S ⊆ A) (st : T ⊆ H) :
    Parity G S T wt := fun _ sr tiny =>
  (p _ (sr.trans st) tiny).shrink (union_subset_union sa Subset.rfl)

theorem bool_chain {a b c : Bool} (h : a ≠ b) (g : b ≠ c) : a = c := by
  cases a <;> cases b <;> cases c <;> simp_all

theorem TwoColors.noTriangle (c : TwoColors G U) (hx : x ∈ U) (hy : y ∈ U) (hz : z ∈ U)
    (e : G.Adj x y) (f : G.Adj y z) (g : G.Adj x z) : False := by
  obtain ⟨c,hc⟩ := c
  exact hc x hx z hz g (bool_chain (hc x hx y hy e) (hc y hy z hz f))

theorem Parity.apex (p : Parity G A H wt) (hx : x ∈ A) (hy : y ∈ A) (hz : z ∈ A ∪ H)
    (e : G.Adj x y) (f : G.Adj x z) (g : G.Adj y z) : False := by
  rcases mem_union.mp hz with h | h
  · have c := p ∅ (empty_subset _) (Or.inl (by simp))
    rw [union_empty] at c
    exact c.noTriangle hx hy h e g f
  have c := p {z} (singleton_subset_iff.mpr h) (Or.inl (by simp))
  exact c.noTriangle (mem_union_left _ hx) (mem_union_left _ hy) (by simp) e g f

theorem Parity.between (p : Parity G A H wt) (hx : x ∈ A) (hy : y ∈ H) (hz : z ∈ H)
    (wy : 3 ≤ wt y) (wz : 3 ≤ wt z) (e : G.Adj x y) (f : G.Adj x z) :
    ¬ G.Adj y z := by
  intro g
  have tiny : Tiny wt {y,z} := by
    refine Or.inr ⟨(card_insert_le _ _).trans (by simp),?_⟩
    intro a ha
    simp only [mem_insert,mem_singleton] at ha
    rcases ha with rfl | rfl <;> assumption
  have c := p _ (insert_subset hy (singleton_subset_iff.mpr hz)) tiny
  exact c.noTriangle (mem_union_left _ hx) (by simp) (by simp) e g f

theorem degree_loss (d : LowDegree G U 2) (sub : S ⊆ U) (hx : x ∈ U) (hy : y ∈ U)
    (n : y ∉ S) (e : G.Adj x y) : (neighbors G S x).card ≤ 1 := by
  have sub' : insert y (neighbors G S x) ⊆ neighbors G U x :=
    insert_subset (neighbor_iff.mpr ⟨hy,e⟩) (neighbor_mono _ _ sub)
  have le := (card_le_card sub').trans (d _ hx)
  rw [card_insert_of_notMem (fun h => n (neighbor_iff.mp h).1)] at le
  omega

theorem PathData.top (p : PathData G A H wt B owner) (hx : x ∈ H) : wt x ≤ 4 := by
  have v := p.slots.valid x hx
  unfold Profile at v
  omega

end Tuza.Overlap
