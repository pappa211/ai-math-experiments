import Overlap.Halves
import Overlap.Scheme

/-! For B use the ORIGINAL clauses at every stage. A current variable
is the finite set of original entries it omits. A new variable controls
one or two bases with a common label. Pending releases are separate. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α] {s : Scheme α}
variable {V C S N L D H A : Finset (Finset α)} {x y z t r : Finset α}
variable {W : Finset α → ℕ} {F : Finset α → Finset α}
variable {a b c d k j : α} {E P : Finset α}

structure Bundle (s : Scheme α) (x : Finset α) (d : α) : Prop where
  present : x.Nonempty
  size : x.card ≤ 2
  marks : ∀ b ∈ x, ∃ a, s.mark b a d

def Ordinary (s : Scheme α) (x : Finset α) :=
  ∃ a ∈ s.spokes ∪ s.high, x = {a}

def UnitSpoke (s : Scheme α) (x : Finset α) := ∃ a ∈ s.spokes, x = {a}

def WeightSlots (w n : ℕ) :=
  (w = 4 ∧ n ≤ 1) ∨ (w = 2 ∧ n ≤ 2)

structure Board (s : Scheme α) (V : Finset (Finset α))
    (W : Finset α → ℕ) (F : Finset α → Finset α) : Prop where
  valid : s.Valid
  apart : Apart V
  form : ∀ x ∈ V, Ordinary s x ∨ ∃ d, Bundle s x d
  spoke : ∀ x ∈ V, W x = 6 ↔ UnitSpoke s x
  size : ∀ x ∈ V, (W x = 6 ∧ (F x).card = 0) ∨ WeightSlots (W x) (F x).card
  slots : ∀ a ∈ s.high, ∃ x ∈ V, a ∈ F x
  unused : ∀ b a d, s.mark b a d → ({a} : Finset α) ∈ V → b ∉ touched V

def binaryGraph (s : Scheme α) : SimpleGraph (Finset α) where
  Adj x y := x ≠ y ∧ ∃ a ∈ x, ∃ b ∈ y, {a,b} ∈ s.clauses
  symm := by
    constructor
    rintro x y ⟨n,a,ha,b,hb,h⟩
    exact ⟨n.symm,b,hb,a,ha,by rwa [pair_comm]⟩
  loopless := ⟨fun _ h => h.1 rfl⟩

def Bonus (s : Scheme α) (S : Finset (Finset α)) (d : α) :=
  ∃ x ∈ S, Bundle s x d

/-- E consists of releases on behalf of spokes still present at this
stage. A leg may be paid explicitly or be due from a selected bundle. -/
structure Return (s : Scheme α) (V : Finset (Finset α))
    (W : Finset α → ℕ) (F : Finset α → Finset α)
    (S : Finset (Finset α)) (E P : Finset α) : Prop where
  sub : S ⊆ V
  hits : Respects s.clauses (touched S ∪ E)
  slots : ∀ T ∈ s.triples, ∃ a ∈ T, ∃ x ∈ V, a ∈ F x ∧ x ∉ S
  pending : ∀ b ∈ E, ∃ a d, s.mark b a d ∧ ({a} : Finset α) ∈ V ∧
    ({a} : Finset α) ∉ S ∧ (d ∈ P ∨ Bonus s S d)
  saves : (∑ x ∈ V, W x) + 12 * P.card ≤ 12 * (S.card + E.card)

def Solvable (s : Scheme α) (V : Finset (Finset α)) (W : Finset α → ℕ)
    (F : Finset α → Finset α) := ∃ S E P, Return s V W F S E P

def arms (V : Finset (Finset α)) (W : Finset α → ℕ) := V.filter fun x => W x = 6

def endsOf (V : Finset (Finset α)) (W : Finset α → ℕ) := V.filter fun x => W x ≠ 6

theorem arms_split (V : Finset (Finset α)) (W : Finset α → ℕ) :
    arms V W ∪ endsOf V W = V := filter_union_filter_not_eq _ _

theorem arms_sep (V : Finset (Finset α)) (W : Finset α → ℕ) :
    Disjoint (arms V W) (endsOf V W) :=
  disjoint_left.mpr fun _ h k => (mem_filter.mp k).2 (mem_filter.mp h).2

theorem arm_counts (V : Finset (Finset α)) (W : Finset α → ℕ) :
    (arms V W).card + (endsOf V W).card = V.card := by
  rw [← card_union_of_disjoint (arms_sep _ _),arms_split]

theorem arm_weights (V : Finset (Finset α)) (W : Finset α → ℕ) :
    6 * (arms V W).card + (∑ x ∈ endsOf V W, W x) = ∑ x ∈ V, W x := by
  have eq := sum_union (arms_sep V W) (f := W)
  have each : ∀ x ∈ arms V W, W x = 6 := fun _ h => (mem_filter.mp h).2
  rw [arms_split,sum_congr rfl each,sum_const,smul_eq_mul,mul_comm] at eq
  exact eq.symm

theorem Bundle.base (u : Bundle s x d) (v : s.Valid) : x ⊆ s.bases := by
  intro b hb
  obtain ⟨a,h⟩ := u.marks _ hb
  exact (v.domain b).mpr ⟨a,d,h⟩

theorem Bundle.label (u : Bundle s x d) (v : s.Valid) {e : α} (w : Bundle s x e) : e = d := by
  obtain ⟨b,hb⟩ := u.present
  obtain ⟨a,h⟩ := u.marks b hb
  obtain ⟨k,f⟩ := w.marks b hb
  exact (v.unique _ _ _ _ _ f h).2

theorem Bundle.notSpoke (u : Bundle s x d) (v : s.Valid) : ¬ UnitSpoke s x := by
  rintro ⟨a,ha,rfl⟩
  exact disjoint_left.mp v.kinds.2 (mem_union_left _ ha) (u.base v (mem_singleton_self a))

theorem Board.single (q : Board s V W F) (hx : x ∈ V) (wx : W x = 6) :
    ∃ a ∈ s.spokes, x = {a} := (q.spoke _ hx).mp wx

theorem Board.fin (q : Board s V W F) (hx : x ∈ V) (n : W x ≠ 6) :
    WeightSlots (W x) (F x).card := (q.size _ hx).resolve_left (fun h => n h.1)

theorem Board.slot_bound (q : Board s V W F) (hx : x ∈ V) (wx : W x = 6) :
    (F x).card = 0 := by
  have h := q.size _ hx
  unfold WeightSlots at h
  omega

theorem Board.ne (q : Board s V W F) (hx : x ∈ V) (hy : y ∈ V) (ha : a ∈ x) (hb : a ∈ y) :
    x = y := by
  by_contra n
  exact disjoint_left.mp (q.apart x hx y hy n) ha hb

theorem Board.noPair (q : Board s V W F) (hx : x ∈ V) (ha : a ∈ x) (hb : b ∈ x) :
    ({a,b} : Finset α) ∉ s.clauses := by
  intro h
  rcases q.form _ hx with ⟨t,_,rfl⟩ | ⟨d,u⟩
  · rw [mem_singleton] at ha hb
    subst a; subst b
    have le := (q.valid.arity _ h).2.1
    simp at le
  exact q.valid.exclude _ (u.base q.valid ha) _ (u.base q.valid hb) h

theorem single_binary :
    (binaryGraph s).Adj {a} {b} ↔ a ≠ b ∧ {a,b} ∈ s.clauses := by
  change (({a} : Finset α) ≠ {b} ∧ ∃ x ∈ ({a} : Finset α), ∃ y ∈ ({b} : Finset α),
    {x,y} ∈ s.clauses) ↔ _
  simp

end Tuza.Overlap
