import Overlap.Bonds

/-! Remove a triangle, protecting its extension with at most one new edge.
If every vertex has an outside neighbor, some pair of those neighbors can
safely be joined. At least one triangle vertex can then be added back. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α]
variable {G : SimpleGraph α} {U R S T C : Finset α} {x y z w : α}

theorem neighbor_split (sub : T ⊆ U) (G : SimpleGraph α) (x : α) :
    (neighbors G (U \ T) x).card + (neighbors G T x).card = (neighbors G U x).card := by
  have eq : neighbors G (U \ T) x = neighbors G U x \ neighbors G T x := by
    ext v
    simp only [neighbor_iff,mem_sdiff]
    exact ⟨fun h => ⟨⟨h.1.1,h.2⟩,fun h' => h.1.2 h'.1⟩,
      fun h => ⟨⟨h.1.1,fun h' => h.2 ⟨h',h.1.2⟩⟩,h.1.2⟩⟩
  rw [eq]
  exact card_sdiff_add_card_eq_card (neighbor_mono _ _ sub)

theorem one_attachment (deg : LowDegree G U 3) (sub : T ⊆ U) (tri : G.IsNClique 3 T)
    (hx : x ∈ T) : (neighbors G (U \ T) x).card ≤ 1 := by
  have eq : neighbors G T x = T.erase x := by
    ext v
    rw [neighbor_iff,mem_erase]
    exact ⟨fun h => ⟨h.2.ne.symm,h.1⟩,fun h => ⟨h.2,tri.isClique hx h.2 h.1.symm⟩⟩
  have sz := neighbor_split sub G x
  rw [eq,card_erase_of_mem hx,tri.card_eq] at sz
  have le := deg x (sub hx)
  omega

def Attached (G : SimpleGraph α) (U T : Finset α) (x : α) : Prop :=
  x ∈ U \ T ∧ ∃ t ∈ T, G.Adj x t

theorem Attached.room (ax : Attached G U T x) (deg : LowDegree G U 3) (sub : T ⊆ U) :
    (neighbors G (U \ T) x).card ≤ 2 := by
  obtain ⟨t,ht,e⟩ := ax.2
  have pos : 0 < (neighbors G T x).card := card_pos.mpr ⟨t,neighbor_iff.mpr ⟨ht,e⟩⟩
  have le := deg _ (mem_sdiff.mp ax.1).1
  have sz := neighbor_split sub G x
  omega

theorem safe_attachment_pair (deg : LowDegree G U 3) (no : NoComplete G U 4) (sub : T ⊆ U)
    (tri : G.IsNClique 3 T) (all : ∀ v ∈ T, ∃ x ∈ U \ T, G.Adj x v) :
    ∃ x y, Attached G U T x ∧ Attached G U T y ∧ x ≠ y ∧
      NoComplete (bond G x y) (U \ T) 4 := by
  by_contra fail
  have bad : ∀ x y, Attached G U T x → Attached G U T y → x ≠ y →
      ¬ NoComplete (bond G x y) (U \ T) 4 :=
    fun x y hx hy n h => fail ⟨x,y,hx,hy,n,h⟩
  have dg := deg.shrink (show U \ T ⊆ U from sdiff_subset)
  have no' := no.shrink (show U \ T ⊆ U from sdiff_subset)
  have one : ∀ x, Attached G U T x → (neighbors G T x).card ≤ 1 := by
    intro x ax
    have missing : ¬ ∀ t ∈ T, G.Adj x t := fun h =>
      no _ (insert_subset (mem_sdiff.mp ax.1).1 sub) (tri.insert h)
    push Not at missing
    obtain ⟨t,ht,nt⟩ := missing
    obtain ⟨y,hy,ey⟩ := all t ht
    have ay : Attached G U T y := ⟨hy,t,ht,ey⟩
    have ne : x ≠ y := by rintro rfl; contradiction
    have sz := (bond_obstruction dg no' ne (ax.room deg sub) (ay.room deg sub)
      (bad x y ax ay ne)).1
    have h := neighbor_split sub G x
    have le := deg x (mem_sdiff.mp ax.1).1
    omega
  obtain ⟨a,b,c,ab,ac,bc,eq⟩ := card_eq_three.mp tri.card_eq
  have ha : a ∈ T := by rw [eq]; simp
  have hb : b ∈ T := by rw [eq]; simp
  have hc : c ∈ T := by rw [eq]; simp
  obtain ⟨x,hx,ex⟩ := all a ha
  obtain ⟨y,hy,ey⟩ := all b hb
  obtain ⟨z,hz,ez⟩ := all c hc
  have ax : Attached G U T x := ⟨hx,a,ha,ex⟩
  have ay : Attached G U T y := ⟨hy,b,hb,ey⟩
  have az : Attached G U T z := ⟨hz,c,hc,ez⟩
  have xy : x ≠ y := by
    rintro rfl
    exact ab (card_le_one_iff.mp (one _ ax) (neighbor_iff.mpr ⟨ha,ex⟩) (neighbor_iff.mpr ⟨hb,ey⟩))
  have xz : x ≠ z := by
    rintro rfl
    exact ac (card_le_one_iff.mp (one _ ax) (neighbor_iff.mpr ⟨ha,ex⟩) (neighbor_iff.mpr ⟨hc,ez⟩))
  have yz : y ≠ z := by
    rintro rfl
    exact bc (card_le_one_iff.mp (one _ ay) (neighbor_iff.mpr ⟨hb,ey⟩) (neighbor_iff.mpr ⟨hc,ez⟩))
  have p := bond_obstruction dg no' xy (ax.room deg sub) (ay.room deg sub) (bad x y ax ay xy)
  have q := bond_obstruction dg no' xz (ax.room deg sub) (az.room deg sub) (bad x z ax az xz)
  exact p.2.2 z hz xz.symm yz.symm q.2.1

theorem extend_triangle (_deg : LowDegree G U 3) (sub : T ⊆ U) (tri : G.IsNClique 3 T)
    (ss : S ⊆ U \ T) (st : Stable G S) (bound : (U \ T).card ≤ 3 * S.card)
    (ht : x ∈ T) (free : ∀ y ∈ S, ¬ G.Adj x y) :
    ∃ L ⊆ U, Stable G L ∧ U.card ≤ 3 * L.card := by
  have hxs : x ∉ S := fun h => (mem_sdiff.mp (ss h)).2 ht
  have eq := card_sdiff_add_card_eq_card sub
  rw [tri.card_eq] at eq
  exact ⟨_,insert_subset (sub ht) (ss.trans sdiff_subset),st.extend free,
    by rw [card_insert_of_notMem hxs]; omega⟩

theorem stable_subcubic (deg : LowDegree G U 3) (no : NoComplete G U 4) :
    ∃ S ⊆ U, Stable G S ∧ U.card ≤ 3 * S.card := by
  classical
  induction U using Finset.strongInductionOn generalizing G with
  | _ U ih =>
    by_cases clear : NoComplete G U 3
    · exact stable_triangle_free deg clear
    unfold NoComplete at clear
    push Not at clear
    obtain ⟨T,sub,tri⟩ := clear
    have lt : U \ T ⊂ U := by
      refine ⟨sdiff_subset,?_⟩
      intro back
      obtain ⟨x,hx⟩ := card_pos.mp (show 0 < T.card by rw [tri.card_eq]; decide)
      exact (mem_sdiff.mp (back (sub hx))).2 hx
    have dg := deg.shrink lt.1
    by_cases attached : ∀ v ∈ T, ∃ x ∈ U \ T, G.Adj x v
    · obtain ⟨x,y,ax,ay,ne,safe⟩ := safe_attachment_pair deg no sub tri attached
      obtain ⟨S,ss,st,bound⟩ := ih _ lt
        (bond_deg dg (ax.room deg sub) (ay.room deg sub)) safe
      have old : Stable G S := fun a ha b hb e => st _ ha _ hb (Or.inl e)
      have missing : x ∉ S ∨ y ∉ S := by
        by_cases hx : x ∈ S
        · exact Or.inr (fun hy => st _ hx _ hy (Or.inr ⟨ne,Or.inl rfl,Or.inr rfl⟩))
        · exact Or.inl hx
      have extend : ∀ z, Attached G U T z → z ∉ S → ∃ L ⊆ U, Stable G L ∧ U.card ≤ 3 * L.card := by
        intro z az nz
        obtain ⟨v,hv,ev⟩ := az.2
        apply extend_triangle deg sub tri ss old bound hv
        intro w hw ew
        have e : w = z := card_le_one_iff.mp (one_attachment deg sub tri hv)
          (neighbor_iff.mpr ⟨ss hw,ew⟩) (neighbor_iff.mpr ⟨az.1,ev.symm⟩)
        exact nz (e ▸ hw)
      exact missing.elim (extend _ ax) (extend _ ay)
    · push Not at attached
      obtain ⟨v,hv,miss⟩ := attached
      obtain ⟨S,ss,st,bound⟩ := ih _ lt dg (no.shrink lt.1)
      exact extend_triangle deg sub tri ss st bound hv (fun w hw e => miss w (ss hw) e.symm)

end Tuza.Overlap
