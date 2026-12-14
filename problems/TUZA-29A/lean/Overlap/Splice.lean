import Overlap.Parity

/-! Eliminate two consecutive spokes. Retain all conflicts outside the pair
and impose the conflict between the external attachments, if both exist. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α]
variable {G : SimpleGraph α} {U R S T C : Finset α} {x y z w : α}
variable {L K : Finset (Finset α)}

variable {A H D : Finset α} {wt : α → ℕ}
variable {β : Type*} [DecidableEq β] {B : Finset (Finset β)} {owner : β → α}

def splice (G : SimpleGraph α) (x y : α) : SimpleGraph α where
  Adj a b := G.Adj a b ∨ (a ≠ b ∧ ((G.Adj x a ∧ G.Adj y b) ∨ (G.Adj y a ∧ G.Adj x b)))
  symm := by
    constructor
    intro a b h
    rcases h with h | ⟨n,⟨e,f⟩ | ⟨e,f⟩⟩
    · exact Or.inl h.symm
    · exact Or.inr ⟨n.symm,Or.inr ⟨f,e⟩⟩
    · exact Or.inr ⟨n.symm,Or.inl ⟨f,e⟩⟩
  loopless := ⟨fun _ h => h.elim (fun e => G.irrefl e) (fun e => e.1 rfl)⟩

theorem splice_degree (deg : LowDegree G U 2) (sub : S ⊆ U)
    (hx : x ∈ U) (hy : y ∈ U) (nx : x ∉ S) (ny : y ∉ S)
    (e : G.Adj x y) (no : ∀ z ∈ U, G.Adj x z → G.Adj y z → False) :
    LowDegree (splice G x y) S 2 := by
  intro a ha
  by_cases h : G.Adj x a
  · have sub' : neighbors (splice G x y) S a ⊆ neighbors G S a ∪ neighbors G S y := by
      intro b hb
      obtain ⟨hb,f⟩ := neighbor_iff.mp hb
      rcases f with f | ⟨_,⟨_,f⟩ | ⟨g,_⟩⟩
      · exact mem_union_left _ (neighbor_iff.mpr ⟨hb,f⟩)
      · exact mem_union_right _ (neighbor_iff.mpr ⟨hb,f⟩)
      · exact (no _ (sub ha) h g).elim
    exact (card_le_card sub').trans ((card_union_le _ _).trans
      (Nat.add_le_add (degree_loss deg sub (sub ha) hx nx h.symm)
        (degree_loss deg sub hy hx nx e.symm)))
  by_cases k : G.Adj y a
  · have sub' : neighbors (splice G x y) S a ⊆ neighbors G S a ∪ neighbors G S x := by
      intro b hb
      obtain ⟨hb,f⟩ := neighbor_iff.mp hb
      rcases f with f | ⟨_,⟨g,_⟩ | ⟨_,f⟩⟩
      · exact mem_union_left _ (neighbor_iff.mpr ⟨hb,f⟩)
      · exact (h g).elim
      · exact mem_union_right _ (neighbor_iff.mpr ⟨hb,f⟩)
    exact (card_le_card sub').trans ((card_union_le _ _).trans
      (Nat.add_le_add (degree_loss deg sub (sub ha) hy ny k.symm) (degree_loss deg sub hx hy ny e)))
  apply le_trans _ (deg.shrink sub a ha)
  apply card_le_card
  intro b hb
  obtain ⟨hb,f⟩ := neighbor_iff.mp hb
  rcases f with f | ⟨_,⟨g,_⟩ | ⟨g,_⟩⟩
  · exact neighbor_iff.mpr ⟨hb,f⟩
  · exact (h g).elim
  · exact (k g).elim

theorem Parity.splice (p : Parity G A H wt) (hx : x ∈ A) (hy : y ∈ A) (e : G.Adj x y) :
    Parity (Tuza.Overlap.splice G x y) (A \ {x,y}) H wt := by
  intro R sr tiny
  obtain ⟨c,hc⟩ := p R sr tiny
  have sub : (A \ {x,y}) ∪ R ⊆ A ∪ R := union_subset_union sdiff_subset Subset.rfl
  have cx := mem_union_left R hx
  have cy := mem_union_left R hy
  refine ⟨c,?_⟩
  intro a ha b hb f
  rcases f with f | ⟨_,⟨g,k⟩ | ⟨g,k⟩⟩
  · exact hc _ (sub ha) _ (sub hb) f
  · rw [bool_chain (hc _ (sub ha) _ cx g.symm) (hc _ cx _ cy e)]
    exact hc _ cy _ (sub hb) k
  rw [bool_chain (hc _ (sub ha) _ cy g.symm) (hc _ cy _ cx e.symm)]
  exact hc _ cx _ (sub hb) k

theorem PathData.splice_pair (p : PathData G A H wt B owner)
    (hx : x ∈ A) (hy : y ∈ A) (e : G.Adj x y) :
    PathData (splice G x y) (A \ {x,y}) H wt B owner := by
  have nx : x ∉ H := disjoint_left.mp p.sep hx
  have ny : y ∉ H := disjoint_left.mp p.sep hy
  exact ⟨p.sep.mono_left sdiff_subset,splice_degree p.deg
    (union_subset_union sdiff_subset Subset.rfl) (mem_union_left _ hx) (mem_union_left _ hy)
    (by simp [nx]) (by simp [ny]) e (fun _ hz => p.par.apex hx hy hz e),
    p.par.splice hx hy e,p.slots⟩

theorem splice_lift (p : PathData G A H wt B owner) (hx : x ∈ A) (hy : y ∈ A)
    (e : G.Adj x y) (small : Picks (splice G x y) (A \ {x,y}) H wt B owner) :
    Picks G A H wt B owner := by
  classical
  obtain ⟨S,ss,st,res,le⟩ := small
  have sub : S ⊆ A ∪ H := ss.trans (union_subset_union sdiff_subset Subset.rfl)
  have existsEnd : ∃ z ∈ ({x,y} : Finset α), ∀ a ∈ S, ¬ G.Adj z a := by
    by_cases k : ∀ a ∈ S, ¬ G.Adj x a
    · exact ⟨x,by simp,k⟩
    push Not at k
    obtain ⟨a,ha,f⟩ := k
    refine ⟨y,by simp,?_⟩
    intro b hb g
    have ne : a ≠ b := by
      rintro rfl
      exact p.par.apex hx hy (sub ha) e f g
    exact st _ ha _ hb (Or.inr ⟨ne,Or.inl ⟨f,g⟩⟩)
  obtain ⟨z,hz,free⟩ := existsEnd
  have pair := insert_subset hx (singleton_subset_iff.mpr hy)
  have zA := pair hz
  have zH := disjoint_left.mp p.sep zA
  have zS : z ∉ S := fun h => (mem_union.mp (ss h)).elim
    (fun hh => (mem_sdiff.mp hh).2 hz) zH
  have stable : Stable G S := fun _ ha _ hb adj => st _ ha _ hb (Or.inl adj)
  refine ⟨insert z S,insert_subset (mem_union_left _ zA) sub,stable.extend free,?_,?_⟩
  · intro T hT
    obtain ⟨t,ht,miss⟩ := res T hT
    have ins := p.slots.inside t (mem_biUnion.mpr ⟨_,hT,ht⟩)
    exact ⟨t,ht,fun h => (mem_insert.mp h).elim (fun eq => zH (eq ▸ ins)) miss⟩
  rw [card_insert_of_notMem zS]
  have eq := card_sdiff_add_card_eq_card pair
  rw [card_pair e.ne] at eq
  omega

end Tuza.Overlap
