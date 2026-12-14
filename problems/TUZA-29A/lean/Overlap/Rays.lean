import Overlap.BadSingles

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

def ray (U : Finset V) (x : V) := edges U \ edges (U.erase x)

theorem ray_mem : e ∈ ray U x ↔ e ∈ edges U ∧ x ∈ e := by
  rw [ray,mem_sdiff]
  refine ⟨fun h => ⟨h.1,?_⟩,fun h => ⟨h.1,fun hn => notMem_erase _ _
    (side_points hn h.2)⟩⟩
  by_contra n
  exact h.2 (mem_edges.mpr ⟨fun _ he => mem_erase.mpr
    ⟨fun eq => n (eq ▸ he),side_points h.1 he⟩,(mem_edges.mp h.1).2⟩)

theorem ray_size (sz : U.card = 4) (hx : x ∈ U) : (ray U x).card = 3 := by
  have eq := card_sdiff_add_card_eq_card (edges_mono (erase_subset x U))
  have a : (edges U).card = 6 := by rw [edges,card_powersetCard,sz]; decide
  have b := edges_size (show (U.erase x).card = 3 by rw [card_erase_of_mem hx,sz])
  unfold ray
  omega

theorem opp_through (sz : U.card = 4) (he : e ∈ edges U) (hx : x ∈ U) :
    ∃ f ∈ opp U e, f ∈ ray U x := by
  by_cases m : x ∈ e
  · exact ⟨e,opp_mem _ _,ray_mem.mpr ⟨he,m⟩⟩
  exact ⟨U \ e,by simp [opp],ray_mem.mpr ⟨opp_edge sz he,mem_sdiff.mpr ⟨hx,m⟩⟩⟩

theorem opp_off (sz : U.card = 4) (he : e ∈ edges U) (x : V) :
    ∃ f ∈ opp U e, f ∈ edges (U.erase x) := by
  have ok : ∀ f ∈ edges U, x ∉ f → f ∈ edges (U.erase x) := fun f hf n =>
    mem_edges.mpr ⟨fun _ h => mem_erase.mpr ⟨fun eq => n (eq ▸ h),side_points hf h⟩,
      (mem_edges.mp hf).2⟩
  by_cases m : x ∈ e
  · exact ⟨U \ e,by simp [opp],ok _ (opp_edge sz he) (fun h => (mem_sdiff.mp h).2 m)⟩
  exact ⟨e,opp_mem _ _,ok _ he m⟩

theorem opp_away (sz : U.card = 4) (he : e ∈ edges U) (hf : f ∈ edges U)
    (out : f ∉ opp U e) : Disjoint (opp U e) (opp U f) := by
  apply disjoint_left.mpr
  intro g hg hj
  rcases mem_insert.mp hj with rfl | hj
  · exact out hg
  rw [mem_singleton.mp hj] at hg
  rcases mem_insert.mp hg with eq | eq
  · exact out (mem_insert.mpr (Or.inr (mem_singleton.mpr (opp_other sz he hf
      (by rw [← eq]; exact disjoint_left.mpr fun _ h h' => (mem_sdiff.mp h).2 h')))))
  have eq' := mem_singleton.mp eq
  exact out (mem_insert.mpr (Or.inl ((opp_other sz (opp_edge sz he) hf
    (by rw [← eq']; exact disjoint_left.mpr fun _ h h' => (mem_sdiff.mp h).2 h')).trans
      (opp_other sz (opp_edge sz he) he
        (disjoint_left.mpr fun _ h h' => (mem_sdiff.mp h).2 h')).symm)))

theorem two_pairs (sz : U.card = 4) (he : e ∈ edges U) (hf : f ∈ edges U)
    (out : f ∉ opp U e) (st : Star S) (sub : S ⊆ edges U) (dis : Disjoint S (opp U e ∪ opp U f)) :
    S.card ≤ 1 := by
  obtain ⟨x,hx,h⟩ := have_center sz sub st
  obtain ⟨a,aa,ar⟩ := opp_through sz he hx
  obtain ⟨b,bb,br⟩ := opp_through sz hf hx
  have ne : a ≠ b := fun eq => disjoint_left.mp (opp_away sz he hf out) aa (eq.symm ▸ bb)
  have lr : S ⊆ ray U x \ ({a,b} : Finset (Finset V)) := by
    intro t ht
    refine mem_sdiff.mpr ⟨ray_mem.mpr ⟨sub ht,h _ ht (sub ht)⟩,?_⟩
    intro w
    apply disjoint_left.mp dis ht
    rcases mem_insert.mp w with rfl | w
    · exact mem_union_left _ aa
    exact mem_union_right _ ((mem_singleton.mp w).symm ▸ bb)
  have c := card_sdiff_add_card_eq_card (insert_subset ar (singleton_subset_iff.mpr br))
  rw [ray_size sz hx,card_pair ne] at c
  exact (card_le_card lr).trans (by omega)

theorem survive_one (sz : U.card = 4) (he : e ∈ edges U) (hf : f ∈ edges U)
    (out : f ∉ opp U e) (sub : S ⊆ edges U) (st : Star (S \ {e}))
    (dis : Disjoint (S \ {e}) (opp U f ∪ {U \ e})) : Star S := by
  have d : Disjoint (S \ {e}) (opp U e ∪ opp U f) := by
    apply disjoint_left.mpr
    intro a ha h
    rcases mem_union.mp h with h | h
    · rcases mem_insert.mp h with rfl | h
      · exact (mem_sdiff.mp ha).2 (mem_singleton_self _)
      exact disjoint_left.mp dis ha (mem_union_right _ h)
    exact disjoint_left.mp dis ha (mem_union_left _ h)
  have le := two_pairs sz he hf out st (sdiff_subset.trans sub) d
  by_cases nil : S \ {e} = ∅
  · exact small_star sub ((card_le_card (sdiff_eq_empty_iff_subset.mp nil)).trans
      (card_singleton e).le)
  obtain ⟨a,ha⟩ := nonempty_of_ne_empty nil
  have meet : ¬ Disjoint e a := fun h => disjoint_left.mp dis ha
    (mem_union_right _ (mem_singleton.mpr (opp_other sz he (sub (mem_sdiff.mp ha).1) h)))
  obtain ⟨x,hx,xa⟩ := not_disjoint_iff.mp meet
  refine Or.inr ⟨x,?_⟩
  intro b hb
  by_cases eq : b = e
  · rwa [eq]
  exact (card_le_one_iff.mp le ha (mem_sdiff.mpr ⟨hb,mt mem_singleton.mp eq⟩)) ▸ xa

end Tuza.Overlap
