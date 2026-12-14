import Overlap.Reverse

/-! The induction step, including the simultaneous count of leg charges
and released bases. The recursive board is strictly smaller. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α] {s : Scheme α}
variable {V C S N L D H A : Finset (Finset α)} {x y z t r : Finset α}
variable {W : Finset α → ℕ} {F : Finset α → Finset α}
variable {a b c d k j : α} {E P : Finset α}
variable {w : ℕ} {U R Y : Finset (Finset α)} {K : Finset α}

theorem PlanB.restore (p : PlanB s C N d F w) (q : Board s V W F) (sc : C ⊆ V)
    (o : OddCore (binaryGraph s) C) (modes : Modes s C N d W w)
    (sm : Solvable s (afterSet V C N) (afterCost N W w) (afterSlots N C F)) :
    Solvable s V W F := by
  obtain ⟨S,E,P,sol⟩ := sm
  let R := S \ N
  let U := S ∩ N
  have us : U ⊆ S := inter_subset_left
  have un : U ⊆ N := inter_subset_right
  have rs : R ⊆ S := sdiff_subset
  have rest : R ⊆ V \ C := by
    intro x hx
    obtain ⟨xs,n⟩ := mem_sdiff.mp hx
    exact (mem_union.mp (sol.sub xs)).resolve_right n
  have both : S ⊆ R ∪ U := by
    intro x hx
    by_cases h : x ∈ N
    · exact mem_union_right _ (mem_inter.mpr ⟨hx,h⟩)
    exact mem_union_left _ (mem_sdiff.mpr ⟨hx,h⟩)
  obtain ⟨L,K,m⟩ := modes U un
  refine ⟨R ∪ L,E ∪ touched U,P ∪ K,union_subset (rest.trans sdiff_subset) (m.sub.trans sc),
    p.return_hits q sc o sol rest rs us un m,p.return_slots q sc sol rest rs us m,
    p.return_pending q sc sol rest rs un both m,?_⟩
  have dis : Disjoint R L := disjoint_left.mpr fun _ h k => (mem_sdiff.mp (rest h)).2 (m.sub k)
  rw [card_union_of_disjoint dis,card_union_of_disjoint (p.pending_new q sc sol un)]
  have sz := (card_le_card both).trans (card_union_le _ _)
  have pks := card_union_le P K
  have pe := p.sum q sc
  have le := sol.saves
  have cost := m.cost
  omega

def Reduces (s : Scheme α) (C : Finset (Finset α)) (W : Finset α → ℕ)
    (F : Finset α → Finset α) : Prop :=
  ∃ N d w, PlanB s C N d F w ∧ Modes s C N d W w

theorem Board.induct (q : Board s V W F)
    (step : ∀ Z W' F', Board s Z W' F' → ∀ M ⊆ Z, OddCore (binaryGraph s) M →
      Tiny W' (endsOf M W') → Reduces s M W' F') : Solvable s V W F := by
  classical
  suffices go : ∀ n : ℕ, ∀ (Z : Finset (Finset α)) W' F', Z.card = n → Board s Z W' F' → Solvable s Z W' F' by
    exact go V.card V W F rfl q
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro Z W' F' size r
    by_contra no
    obtain ⟨C,sc,o,tiny⟩ := r.obstruction no
    obtain ⟨N,d,w,p,modes⟩ := step Z W' F' r C sc o tiny
    have ns := p.decrease sc
    rw [size] at ns
    exact no (p.restore r sc o modes (ih _ ns _ _ _ rfl (p.next r sc)))

end Tuza.Overlap
