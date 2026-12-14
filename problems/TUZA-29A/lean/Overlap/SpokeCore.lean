import Overlap.CoreCost

/-! No new binary edge on original variables is ever made. A triangle
therefore contains an older bundle. On an all-spoke core we can always
form two disjoint choices with a common leg. -/
namespace Tuza.Overlap
open Finset
set_option linter.unusedSectionVars false
universe u
variable {α : Type u} [DecidableEq α] {s : Scheme α}
variable {V C S N L D H A : Finset (Finset α)} {x y z t r : Finset α}
variable {W : Finset α → ℕ} {F : Finset α → Finset α}
variable {a b c d k j : α} {E P : Finset α}
variable {w : ℕ} {U R Y : Finset (Finset α)} {K : Finset α}

theorem Board.triangle_bundle (q : Board s V W F) (sc : C ⊆ V)
    (o : OddCore (binaryGraph s) C) (size : C.card = 3) : ∃ e, Bonus s C e := by
  by_contra n
  have old : ∀ x ∈ C, Ordinary s x := by
    intro x hx
    rcases q.form _ (sc hx) with h | ⟨e,h⟩
    · exact h
    exact (n ⟨e,x,hx,h⟩).elim
  obtain ⟨x,y,z,xy,xz,yz,eq⟩ := card_eq_three.mp size
  have hx : x ∈ C := by rw [eq]; simp
  have hy : y ∈ C := by rw [eq]; simp
  have hz : z ∈ C := by rw [eq]; simp
  obtain ⟨a,_,rfl⟩ := old _ hx
  obtain ⟨b,_,rfl⟩ := old _ hy
  obtain ⟨c,_,rfl⟩ := old _ hz
  obtain ⟨ab,e⟩ := single_binary.mp (o.three size hx hy xy)
  obtain ⟨bc,f⟩ := single_binary.mp (o.three size hy hz yz)
  obtain ⟨ca,g⟩ := single_binary.mp (o.three size hz hx xz.symm)
  exact q.valid.simple a b c ab bc ca e f g

theorem Board.common_label (q : Board s V W F) (sc : C ⊆ V)
    (o : OddCore (binaryGraph s) C) (sp : ∀ x ∈ C, W x = 6) :
    ∃ d, ∀ x ∈ C, ∃ a b, x = {a} ∧ s.mark b a d := by
  obtain ⟨x,hx⟩ := o.some
  have pos : 0 < (neighbors (binaryGraph s) C x).card := by rw [o.full hx]; decide
  obtain ⟨y,memY⟩ := card_pos.mp pos
  obtain ⟨hy,e⟩ := neighbor_iff.mp memY
  obtain ⟨a,ha,rfl⟩ := q.single (sc hx) (sp _ hx)
  obtain ⟨k,hk,rfl⟩ := q.single (sc hy) (sp _ hy)
  obtain ⟨b,c,d,m,_⟩ := q.valid.seed _ ha _ hk (single_binary.mp e).2
  refine ⟨d,o.spread hx ⟨a,b,rfl,m⟩ ?_⟩
  rintro x h ⟨i,j,rfl,ij⟩ y g adj
  obtain ⟨l,hl,rfl⟩ := q.single (sc g) (sp _ g)
  obtain ⟨u,v,r,h₁,h₂⟩ := q.valid.seed i (q.valid.target _ _ _ ij) l hl (single_binary.mp adj).2
  have eq := q.valid.injective _ _ _ _ _ h₁ ij
  subst u
  have rd := (q.valid.unique _ _ _ _ _ h₁ ij).2
  exact ⟨l,v,rfl,rd ▸ h₂⟩

theorem Board.four_bases (q : Board s V W F) (sc : C ⊆ V)
    (o : OddCore (binaryGraph s) C) (sp : ∀ x ∈ C, W x = 6) :
    ∃ d B, 4 ≤ (B : Finset α).card ∧ ∀ b ∈ B, ∃ a, s.mark b a d ∧ ({a} : Finset α) ∈ C := by
  have four : 4 ≤ C.card := by
    have three := o.size
    by_contra n
    obtain ⟨e,x,hx,u⟩ := q.triangle_bundle sc o (by omega)
    exact u.notSpoke q.valid (q.single (sc hx) (sp _ hx))
  obtain ⟨d,h⟩ := q.common_label sc o sp
  have find : ∀ x ∈ C, ∃ b a, x = {a} ∧ s.mark b a d := by
    intro x hx
    obtain ⟨a,b,g,m⟩ := h _ hx
    exact ⟨b,a,g,m⟩
  let _ : Nonempty α := ⟨d⟩
  choose! f hf using find
  have inj : Set.InjOn f (↑C : Set (Finset α)) := by
    intro x hx y hy eq
    obtain ⟨a,xs,m⟩ := hf x hx
    obtain ⟨b,ys,k⟩ := hf y hy
    rw [eq] at m
    rw [xs,ys,(q.valid.unique _ _ _ _ _ m k).1]
  refine ⟨d,C.image f,by rw [card_image_of_injOn inj]; exact four,?_⟩
  intro b hb
  obtain ⟨x,hx,rfl⟩ := mem_image.mp hb
  obtain ⟨a,g,m⟩ := hf _ hx
  exact ⟨a,m,g ▸ hx⟩

theorem two_groups {B : Finset α} (size : 4 ≤ B.card) :
    ∃ N : Finset (Finset α), N.card = 2 ∧ Apart N ∧ touched N ⊆ B ∧ ∀ x ∈ N, x.card = 2 := by
  obtain ⟨x,sx,hx⟩ := exists_subset_card_eq (show 2 ≤ B.card by omega)
  have eq := card_sdiff_add_card_eq_card sx
  obtain ⟨y,sy,hy⟩ := exists_subset_card_eq (show 2 ≤ (B \ x).card by omega)
  have d : Disjoint x y := disjoint_sdiff_self_right.mono_right sy
  have n : x ≠ y := by
    intro e
    obtain ⟨a,ha⟩ := card_pos.mp (show 0 < x.card by omega)
    exact disjoint_left.mp d ha (e ▸ ha)
  refine ⟨{x,y},card_pair n,?_,?_,?_⟩
  · intro t ht r hr ne
    simp only [mem_insert,mem_singleton] at ht hr
    rcases ht with rfl | rfl <;> rcases hr with rfl | rfl
    · exact (ne rfl).elim
    · exact d
    · exact d.symm
    · exact (ne rfl).elim
  · intro b hb
    obtain ⟨t,ht,h⟩ := mem_biUnion.mp hb
    simp only [mem_insert,mem_singleton] at ht
    rcases ht with rfl | rfl
    · exact sx h
    exact (mem_sdiff.mp (sy h)).1
  intro t ht
  simp only [mem_insert,mem_singleton] at ht
  rcases ht with rfl | rfl <;> assumption

theorem Board.spoke_step (q : Board s V W F) (sc : C ⊆ V)
    (o : OddCore (binaryGraph s) C) (tiny : Tiny W (endsOf C W))
    (empty : (endsOf C W).card = 0) : Reduces s C W F := by
  have sp : ∀ x ∈ C, W x = 6 := by
    intro x hx
    by_contra h
    exact notMem_empty x ((card_eq_zero.mp empty) ▸ (show x ∈ endsOf C W from mem_filter.mpr ⟨hx,h⟩))
  obtain ⟨d,B,sz,h⟩ := q.four_bases sc o sp
  obtain ⟨N,n,sep,sub,two⟩ := two_groups sz
  have p : PlanB s C N d F 4 := by
    have size := o.size
    refine ⟨card_pos.mp (by omega),by omega,sep,?_,fun _ k => h _ (sub k),?_⟩
    · intro x hx
      have xx := two x hx
      refine ⟨card_pos.mp (by omega),xx.le,?_⟩
      intro b hb
      obtain ⟨a,m,_⟩ := h _ (sub (mem_biUnion.mpr ⟨x,hx,hb⟩))
      exact ⟨a,m⟩
    have cap := q.slot_sum sc
    rw [card_eq_zero.mp empty,sum_empty] at cap
    exact Or.inl ⟨rfl,by omega⟩
  have cost : CycleCost C N W 4 := by
    rw [CycleCost,sum_congr rfl sp,sum_const,smul_eq_mul,n]
    omega
  exact ⟨_,_,_,p,p.pair_modes q.valid o tiny cost two (fun _ => sp)⟩

end Tuza.Overlap
