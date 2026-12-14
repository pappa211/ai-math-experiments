import Overlap.Accounts
import Mathlib.Combinatorics.Hall.Finite

/-! The all-tag owner assignment of Section 4.1. The copies are concrete
pairs consisting of a block index and a zero-based slot. -/
namespace Tuza.Overlap
open Finset Tuza.Campaign
set_option linter.unusedSectionVars false
universe u
variable {V : Type u} [DecidableEq V]
variable {F P Q : Finset (Finset V)} {s t e f g : Finset V}

variable {ι : Type*} [DecidableEq ι] {α : Type*} [Fintype α]

def copies (tags : ι → Finset (Finset V)) (i : ι) : Finset (ι × ℕ) :=
  ({i} : Finset ι) ×ˢ range (((tags i).card + 2) / 3)

@[simp] theorem in_copies {tags : ι → Finset (Finset V)} {i : ι} {p : ι × ℕ} :
    p ∈ copies tags i ↔ p.1 = i ∧ p.2 < ((tags i).card + 2) / 3 := by
  simp only [copies,mem_product,mem_singleton,mem_range]

theorem edges_size (ht : t.card = 3) : (edges t).card = 3 := by
  rw [edges,card_powersetCard,ht]
  decide

theorem enough_copies (tags : ι → Finset (Finset V)) (B : Finset ι) :
    (B.biUnion tags).card ≤ 3 * (B.biUnion (copies tags)).card := by
  have sep : (↑B : Set ι).PairwiseDisjoint (copies tags) := by
    intro i _ j _ hn
    exact disjoint_left.mpr fun _ a b =>
      hn ((in_copies.mp a).1.symm.trans (in_copies.mp b).1)
  rw [card_biUnion sep, mul_sum]
  refine card_biUnion_le.trans (sum_le_sum ?_)
  intro i _
  simp only [copies, card_product, card_singleton, card_range, one_mul]
  omega

/-- Every side of each all-tag owner has a destination. Tags are occupied
ones, so the local capacity is the ceiling of their number divided by three. -/
theorem assignment_exists (tags : ι → Finset (Finset V)) (dest : α → Finset ι)
    (row : α → Finset V) (tri : ∀ x, (row x).card = 3)
    (ind : ∀ x y, x ≠ y → Disjoint (edges (row x)) (edges (row y)))
    (allTags : ∀ x, edges (row x) ⊆ (dest x).biUnion tags) :
    ∃ f : α → ι × ℕ, Function.Injective f ∧ ∀ x, f x ∈ (dest x).biUnion (copies tags) := by
  classical
  refine (all_card_le_biUnion_card_iff_existsInjective' _).mp ?_
  intro S
  have sep : (↑S : Set α).PairwiseDisjoint (fun x => edges (row x)) :=
    fun x _ y _ h => ind x y h
  have sz : (S.biUnion (fun x => edges (row x))).card = S.card * 3 := by
    rw [card_biUnion sep]
    rw [sum_congr rfl (fun x _ => edges_size (tri x))]
    simp
  have sub : S.biUnion (fun x => edges (row x)) ⊆ (S.biUnion dest).biUnion tags := by
    intro e he
    obtain ⟨x,hx,hex⟩ := mem_biUnion.mp he
    obtain ⟨i,hi,hei⟩ := mem_biUnion.mp (allTags x hex)
    exact mem_biUnion.mpr ⟨i,mem_biUnion.mpr ⟨x,hx,hi⟩,hei⟩
  have le := (card_le_card sub).trans (enough_copies tags (S.biUnion dest))
  rw [sz] at le
  have eq : (S.biUnion dest).biUnion (copies tags) =
      S.biUnion (fun x => (dest x).biUnion (copies tags)) := by
    ext p
    simp only [mem_biUnion]
    constructor
    · rintro ⟨i,⟨x,hx,hi⟩,hp⟩
      exact ⟨x,hx,i,hi,hp⟩
    · rintro ⟨x,hx,i,hi,hp⟩
      exact ⟨i,⟨x,hx,hi⟩,hp⟩
  rw [eq] at le
  omega

/-- Realize the assignment tie-break. An owner has at most one critical
destination among the remaining deficient blocks, by maximal initial pairing.
The result forces a payment at any such block with an available all-tag owner. -/
theorem assignment_preferred {slots : α → Finset (ι × ℕ)}
    (existsMatching : ∃ f, Function.Injective f ∧ ∀ x, f x ∈ slots x)
    (prefer : α → ι → Prop)
    (onlyOne : ∀ x i j, prefer x i → prefer x j → i = j)
    (available : ∀ x i, prefer x i → ∃ n, (i,n) ∈ slots x) :
    ∃ f, Function.Injective f ∧ (∀ x, f x ∈ slots x) ∧
      (∀ x i, prefer x i → ∃ y, (f y).1 = i) := by
  classical
  let happy (f : α → ι × ℕ) := univ.filter (fun x => prefer x (f x).1)
  let scores := univ.powerset.filter (fun A : Finset α =>
    ∃ f, Function.Injective f ∧ (∀ x, f x ∈ slots x) ∧ A = happy f)
  have nonempty : scores.Nonempty := by
    obtain ⟨f,inj,hf⟩ := existsMatching
    exact ⟨happy f,mem_filter.mpr ⟨mem_powerset.mpr (subset_univ _),f,inj,hf,rfl⟩⟩
  obtain ⟨A,ha,best⟩ := exists_max_image scores card nonempty
  obtain ⟨_,f,inj,hf,rfl⟩ := mem_filter.mp ha
  refine ⟨f,inj,hf,?_⟩
  intro x i pref
  by_contra hn
  have miss : ∀ y, (f y).1 ≠ i := fun y eq => hn ⟨y,eq⟩
  obtain ⟨n,hslot⟩ := available _ _ pref
  let g := Function.update f x (i,n)
  have ne : ∀ y, f y ≠ (i,n) := fun y eq => miss y (congrArg Prod.fst eq)
  have off : ∀ y, y ≠ x → g y = f y := fun y hy => Function.update_of_ne hy _ _
  have on_ : g x = (i,n) := Function.update_self _ _ _
  have inj' : Function.Injective g := by
    intro y z eq
    by_cases hy : y = x
    · subst y
      by_contra hz
      rw [on_,off z (Ne.symm hz)] at eq
      exact ne _ eq.symm
    by_cases hz : z = x
    · subst z
      rw [off y hy,on_] at eq
      exact (ne _ eq).elim
    rw [off y hy,off z hz] at eq
    exact inj eq
  have hg : ∀ y, g y ∈ slots y := by
    intro y
    by_cases hy : y = x
    · subst y
      rwa [on_]
    rw [off y hy]
    exact hf y
  have possible : happy g ∈ scores :=
    mem_filter.mpr ⟨mem_powerset.mpr (subset_univ _),g,inj',hg,rfl⟩
  have nx : x ∉ happy f := fun hx => miss x (onlyOne x _ i (mem_filter.mp hx).2 pref)
  have hx : x ∈ happy g := mem_filter.mpr ⟨mem_univ _,by rw [on_]; exact pref⟩
  have lt : happy f ⊂ happy g := by
    refine ⟨?_,fun h => nx (h hx)⟩
    intro y hy
    have yx : y ≠ x := by rintro rfl; contradiction
    exact mem_filter.mpr ⟨mem_univ _,by rw [off _ yx]; exact (mem_filter.mp hy).2⟩
  exact (not_lt_of_ge (best _ possible)) (card_lt_card lt)

end Tuza.Overlap
