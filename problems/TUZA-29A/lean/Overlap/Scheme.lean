import Overlap.Conflicts

/-! Abstract rounding interface for B. There is no underlying graph or
packing in this interface. A label shared by several marks costs once. -/
namespace Tuza.Overlap
open Finset
universe u
variable {α : Type u} [DecidableEq α]

structure Scheme (α : Type u) where
  spokes : Finset α
  high : Finset α
  bases : Finset α
  triples : Finset (Finset α)
  clauses : Finset (Finset α)
  mark : α → α → α → Prop

def Scheme.vars (s : Scheme α) := s.spokes ∪ s.high ∪ s.bases

def occurrences (C : Finset (Finset α)) (x : α) := C.filter (fun c => x ∈ c)

structure Scheme.Valid (s : Scheme α) : Prop where
  kinds : Disjoint s.spokes s.high ∧ Disjoint (s.spokes ∪ s.high) s.bases
  slots : ∀ T ∈ s.triples, T ⊆ s.high ∧ T.card = 3
  separate : ∀ T ∈ s.triples, ∀ U ∈ s.triples, T ≠ U → Disjoint T U
  arity : ∀ C ∈ s.clauses, C ⊆ s.vars ∧ 2 ≤ C.card ∧ C.card ≤ 3
  two : ∀ x ∈ s.spokes ∪ s.high, (occurrences s.clauses x).card ≤ 2
  one : ∀ b ∈ s.bases, (occurrences s.clauses b).card ≤ 1
  simple : ∀ x y z, x ≠ y → y ≠ z → z ≠ x →
    {x,y} ∈ s.clauses → {y,z} ∈ s.clauses → {z,x} ∉ s.clauses
  domain : ∀ b, b ∈ s.bases ↔ ∃ a d, s.mark b a d
  target : ∀ b a d, s.mark b a d → a ∈ s.spokes
  unique : ∀ b a d c f, s.mark b a d → s.mark b c f → a = c ∧ d = f
  injective : ∀ b a d c f, s.mark b a d → s.mark c a f → b = c
  seed : ∀ a ∈ s.spokes, ∀ k ∈ s.spokes, {a,k} ∈ s.clauses →
    ∃ b c d, s.mark b a d ∧ s.mark c k d
  propagate : ∀ b a d, s.mark b a d → ∀ k ∈ s.spokes, {b,k} ∈ s.clauses →
    ∃ c, s.mark c k d
  exclude : ∀ b ∈ s.bases, ∀ c ∈ s.bases, {b,c} ∉ s.clauses

/-- Selected variables are omitted purchases. An omitted base requires
its designated spoke bought and its payment label supplied. -/
structure Scheme.Solution (s : Scheme α) (sel paid : Finset α) : Prop where
  allowed : sel ⊆ s.vars
  hits : ∀ C ∈ s.clauses, ¬ C ⊆ sel
  bare : ∀ T ∈ s.triples, ¬ T ⊆ sel
  release : ∀ b a d, s.mark b a d → b ∈ sel → a ∉ sel ∧ d ∈ paid
  saves : 6 * s.spokes.card + 4 * s.high.card + 12 * paid.card ≤ 12 * sel.card

/-- The remaining purely finite selection assertion. No assertion of its
truth is introduced by this definition. -/
def SchemeRounding : Prop :=
  ∀ (α : Type u) [DecidableEq α] (s : Scheme α), s.Valid → ∃ sel paid, s.Solution sel paid

end Tuza.Overlap
