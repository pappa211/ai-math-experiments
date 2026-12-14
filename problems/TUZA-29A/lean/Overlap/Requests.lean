import Overlap.SchemeProof

/-! Weighted exterior problem for A after allocation. The field triples
now includes slot PAIRS. Only the bases of a designated pair must avoid
a common binary clause. No rule propagating markings is assumed. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α] {s : Scheme α}
variable {V C S N L D H A : Finset (Finset α)} {x y z t r : Finset α}
variable {W : Finset α → ℕ} {F : Finset α → Finset α}
variable {a b c d k j : α} {E P : Finset α}
variable {w : ℕ} {U R Y : Finset (Finset α)} {K : Finset α}

structure Scheme.Requests (s : Scheme α) : Prop where
  kinds : Disjoint s.spokes s.high ∧ Disjoint (s.spokes ∪ s.high) s.bases
  slots : ∀ T ∈ s.triples, T ⊆ s.high ∧ (T.card = 2 ∨ T.card = 3)
  separate : Apart s.triples
  arity : ∀ C ∈ s.clauses, 2 ≤ C.card
  two : ∀ x ∈ s.spokes ∪ s.high, (occurrences s.clauses x).card ≤ 2
  one : ∀ b ∈ s.bases, (occurrences s.clauses b).card ≤ 1
  simple : ∀ x y z, x ≠ y → y ≠ z → z ≠ x →
    {x,y} ∈ s.clauses → {y,z} ∈ s.clauses → {z,x} ∉ s.clauses
  shortRun : ∀ a ∈ s.spokes, ∀ b ∈ s.spokes, ∀ c ∈ s.spokes, ∀ k ∈ s.spokes,
    {a,b} ∈ s.clauses → {b,c} ∈ s.clauses → {c,k} ∈ s.clauses →
    a = c ∨ b = k ∨ a = k
  domain : ∀ b, b ∈ s.bases ↔ ∃ a d, s.mark b a d
  target : ∀ b a d, s.mark b a d → a ∈ s.spokes
  unique : ∀ b a d c f, s.mark b a d → s.mark b c f → a = c ∧ d = f
  seed : ∀ a ∈ s.spokes, ∀ k ∈ s.spokes, {a,k} ∈ s.clauses →
    ∃ b c d, s.mark b a d ∧ s.mark c k d ∧ {b,c} ∉ s.clauses

def slotProfile (s : Scheme α) (w : ℕ) (D : Finset α) :=
  Profile w D.card (D ∩ pairedSlots s.triples).card

structure RBoard (s : Scheme α) (V : Finset (Finset α))
    (W : Finset α → ℕ) (F : Finset α → Finset α) : Prop where
  valid : s.Requests
  apart : Apart V
  form : ∀ x ∈ V, Ordinary s x ∨ (W x ≤ 2 ∧ ∃ d, Bundle s x d)
  spoke : ∀ x ∈ V, W x = 6 ↔ UnitSpoke s x
  size : ∀ x ∈ V, (W x = 6 ∧ (F x).card = 0) ∨ slotProfile s (W x) (F x)
  unused : ∀ b a d, s.mark b a d → ({a} : Finset α) ∈ V → b ∉ touched V
  noPair : ∀ {x}, x ∈ V → ∀ {a b}, a ∈ x → b ∈ x → ({a,b} : Finset α) ∉ s.clauses

structure RReturn (s : Scheme α) (V : Finset (Finset α))
    (W : Finset α → ℕ) (F : Finset α → Finset α)
    (S : Finset (Finset α)) (E P : Finset α) : Prop where
  sub : S ⊆ V
  hits : Respects s.clauses (touched S ∪ E)
  slots : ∀ T ∈ s.triples, T ⊆ V.biUnion F → ∃ a ∈ T, ∃ x ∈ V, a ∈ F x ∧ x ∉ S
  pending : ∀ b ∈ E, ∃ a d, s.mark b a d ∧ ({a} : Finset α) ∈ V ∧
    ({a} : Finset α) ∉ S ∧ (d ∈ P ∨ Bonus s S d)
  saves : (∑ x ∈ V, W x) + 12 * P.card ≤ 12 * (S.card + E.card)

def RSolvable (s : Scheme α) (V : Finset (Finset α)) (W : Finset α → ℕ)
    (F : Finset α → Finset α) := ∃ S E P, RReturn s V W F S E P


theorem Bundle.baseReq (u : Bundle s x d) (v : s.Requests) : x ⊆ s.bases := by
  intro b hb
  obtain ⟨a,h⟩ := u.marks _ hb
  exact (v.domain b).mpr ⟨a,d,h⟩

theorem Bundle.labelReq (u : Bundle s x d) (v : s.Requests) {e : α} (w : Bundle s x e) : e = d := by
  obtain ⟨b,hb⟩ := u.present
  obtain ⟨a,h⟩ := u.marks b hb
  obtain ⟨k,f⟩ := w.marks b hb
  exact (v.unique _ _ _ _ _ f h).2

theorem Bundle.notSpokeReq (u : Bundle s x d) (v : s.Requests) : ¬ UnitSpoke s x := by
  rintro ⟨a,ha,rfl⟩
  exact disjoint_left.mp v.kinds.2 (mem_union_left _ ha) (u.baseReq v (mem_singleton_self a))

theorem RBoard.single (q : RBoard s V W F) (hx : x ∈ V) (wx : W x = 6) :
    ∃ a ∈ s.spokes, x = {a} := (q.spoke _ hx).mp wx

theorem RBoard.fin (q : RBoard s V W F) (hx : x ∈ V) (n : W x ≠ 6) :
    slotProfile s (W x) (F x) := (q.size _ hx).resolve_left (fun h => n h.1)

theorem RBoard.slot_bound (q : RBoard s V W F) (hx : x ∈ V) (wx : W x = 6) :
    (F x).card = 0 := by
  have h := q.size _ hx
  unfold slotProfile Profile at h
  omega

theorem RBoard.ne (q : RBoard s V W F) (hx : x ∈ V) (hy : y ∈ V) (ha : a ∈ x) (hb : a ∈ y) :
    x = y := by
  by_contra n
  exact disjoint_left.mp (q.apart x hx y hy n) ha hb


end Tuza.Overlap
