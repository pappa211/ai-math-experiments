import Overlap.SafeTriples

/-! A forced bond pays at most two new saturated vertices. A complete
component of order four consumes four of those vertices. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α]
variable {G : SimpleGraph α} {U R S T C : Finset α} {x y z w : α}
variable {L K : Finset (Finset α)}

noncomputable def fullDegree (G : SimpleGraph α) (U : Finset α) :=
  U.filter (fun x => 3 ≤ (neighbors G U x).card)

theorem full_four (deg : LowDegree G U 3) (sub : C ⊆ U) (cl : G.IsNClique 4 C) (hx : x ∈ C) :
    C.erase x = neighbors G U x ∧ x ∈ fullDegree G U := by
  have sz : (C.erase x).card = 3 := by rw [card_erase_of_mem hx,cl.card_eq]
  have eq : C.erase x = neighbors G U x := by
    apply eq_of_subset_of_card_le
    · intro v hv
      obtain ⟨n,vc⟩ := mem_erase.mp hv
      exact neighbor_iff.mpr ⟨sub vc,cl.isClique hx vc n.symm⟩
    · rw [sz]
      exact deg _ (sub hx)
  exact ⟨eq,mem_filter.mpr ⟨sub hx,by rw [← eq,sz]⟩⟩

theorem triple_debt (deg : LowDegree G U 3) (free : FreeSlots G U L) (sep : Apart L)
    (triples : ∀ T ∈ L, T.card = 3) :
    ∃ S ⊆ U, Stable G S ∧ Respects L S ∧ 4 * U.card ≤ 12 * S.card + (fullDegree G U).card := by
  classical
  induction U using Finset.strongInductionOn with
  | _ U ih =>
    by_cases no : NoComplete G U 4
    · obtain ⟨S,ss,st,res,sz⟩ := stable_triples deg no free sep triples
      exact ⟨S,ss,st,res,by omega⟩
    unfold NoComplete at no
    push Not at no
    obtain ⟨C,sub,cl⟩ := no
    have all : C ⊆ fullDegree G U := fun _ hx => (full_four deg sub cl hx).2
    have four := cl.card_eq
    obtain ⟨x,hx⟩ := card_pos.mp (show 0 < C.card by omega)
    have lt : U \ C ⊂ U := ⟨sdiff_subset,fun h => (mem_sdiff.mp (h (sub hx))).2 hx⟩
    have away : ∀ T ∈ L, T ⊆ U \ C := by
      intro T ht v hv
      obtain ⟨ss,r⟩ := free T ht
      refine mem_sdiff.mpr ⟨ss hv,?_⟩
      intro vc
      have le := (mem_filter.mp (all vc)).2
      have le' := r _ hv
      omega
    have free' : FreeSlots G (U \ C) L := fun T ht => ⟨away _ ht,fun v hv =>
      (card_le_card (neighbor_mono G v lt.1)).trans ((free T ht).2 _ hv)⟩
    obtain ⟨S,ss,st,res,sz⟩ := ih _ lt (deg.shrink lt.1) free'
    have hxs : x ∉ S := fun h => (mem_sdiff.mp (ss h)).2 hx
    have adj : ∀ y ∈ S, ¬ G.Adj x y := by
      intro y hy e
      have hy' := neighbor_iff.mpr ⟨lt.1 (ss hy),e⟩
      rw [← (full_four deg sub cl hx).1] at hy'
      exact (mem_sdiff.mp (ss hy)).2 (mem_erase.mp hy').2
    refine ⟨_,insert_subset (sub hx) (ss.trans lt.1),st.extend adj,?_,?_⟩
    · intro T ht hT
      apply res T ht
      intro y hy
      exact (mem_insert.mp (hT hy)).resolve_left fun eq =>
        (mem_sdiff.mp (away T ht hy)).2 (eq.symm ▸ hx)
    · have sub' : fullDegree G (U \ C) ⊆ fullDegree G U \ C := by
        intro y hy
        obtain ⟨hy,le⟩ := mem_filter.mp hy
        exact mem_sdiff.mpr ⟨mem_filter.mpr ⟨lt.1 hy,
          le.trans (card_le_card (neighbor_mono _ _ lt.1))⟩,(mem_sdiff.mp hy).2⟩
      have le := card_le_card sub'
      have eq := card_sdiff_add_card_eq_card all
      have eq' := card_sdiff_add_card_eq_card sub
      rw [card_insert_of_notMem hxs]
      omega

theorem bond_debt (G : SimpleGraph α) (U : Finset α) (x y : α) :
    (fullDegree (bond G x y) U).card ≤ (fullDegree G U).card + 2 := by
  have sub : fullDegree (bond G x y) U ⊆ fullDegree G U ∪ {x,y} := by
    intro z hz
    by_cases inPair : z ∈ ({x,y} : Finset α)
    · exact mem_union_right _ inPair
    have nx : z ≠ x := fun e => inPair (mem_insert.mpr (Or.inl e))
    have ny : z ≠ y := fun e => inPair (mem_insert.mpr (Or.inr (mem_singleton.mpr e)))
    obtain ⟨hu,hdeg⟩ := mem_filter.mp hz
    rw [neighbor_bond_off nx ny] at hdeg
    exact mem_union_left _ (mem_filter.mpr ⟨hu,hdeg⟩)
  exact (card_le_card sub).trans ((card_union_le _ _).trans (Nat.add_le_add_left card_le_two _))

def touched (L : Finset (Finset α)) := L.biUnion id

def SmallRows (U : Finset α) (L : Finset (Finset α)) : Prop :=
  ∀ T ∈ L, T ⊆ U ∧ (T.card = 2 ∨ T.card = 3)

theorem apart_bound (deg : LowDegree G U 3) (free : FreeSlots G U L)
    (sep : Apart L) (arity : SmallRows U L) :
    ∃ S ⊆ U, Stable G S ∧ Respects L S ∧
      4 * U.card + 2 * (touched L).card ≤ 12 * S.card + 6 * L.card + (fullDegree G U).card := by
  classical
  induction L using Finset.strongInductionOn generalizing G with
  | _ L ih =>
    by_cases triples : ∀ T ∈ L, T.card = 3
    · obtain ⟨S,ss,st,res,sz⟩ := triple_debt deg free sep triples
      have le : (touched L).card ≤ L.card * 3 := by
        unfold touched
        refine card_biUnion_le.trans ?_
        change (∑ t ∈ L, t.card) ≤ L.card * 3
        rw [sum_congr rfl triples,sum_const,smul_eq_mul]
      exact ⟨S,ss,st,res,by omega⟩
    push Not at triples
    obtain ⟨T,ht,hnt⟩ := triples
    have two := ((arity _ ht).2).resolve_right hnt
    obtain ⟨x,y,ne,eq⟩ := card_eq_two.mp two
    have hx : x ∈ T := by rw [eq]; simp
    have hy : y ∈ T := by rw [eq]; simp
    have room := (free _ ht).2
    obtain ⟨S,ss,st,res,sz⟩ := ih _ (erase_ssubset ht)
      (bond_deg deg (room _ hx) (room _ hy)) (free.bond_rest sep ht hx hy) (sep.erase T)
      (fun _ h => arity _ (mem_erase.mp h).2)
    refine ⟨S,ss,st.unbond,res.unbond st ne hx hy,?_⟩
    have le := bond_debt G U x y
    have sub : touched L ⊆ T ∪ touched (L.erase T) := by
      intro v hv
      obtain ⟨A,ha,hv⟩ := mem_biUnion.mp hv
      by_cases e : A = T
      · subst A
        exact mem_union_left _ hv
      exact mem_union_right _ (mem_biUnion.mpr ⟨A,mem_erase.mpr ⟨e,ha⟩,hv⟩)
    have bound := (card_le_card sub).trans (card_union_le _ _)
    rw [card_erase_of_mem ht] at sz
    have pos := card_pos.mpr (show L.Nonempty from ⟨T,ht⟩)
    omega

end Tuza.Overlap
