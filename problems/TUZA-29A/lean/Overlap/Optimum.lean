import Overlap.Assignments
import Overlap.Conflicts

/-! Keep the exterior optimum fixed, also after filtering. Both exchange tests
compare to the original packing, independently of the later record batch. -/
namespace Tuza.Overlap
open Finset Tuza.Campaign
set_option linter.unusedSectionVars false
universe u
variable {V : Type u} [DecidableEq V]
variable {F P Q : Finset (Finset V)} {s t e f g : Finset V}
variable [Fintype V] {G : SimpleGraph V}
variable {I J W Z X b c a k : Finset V} {D R M : Finset (Finset V)}
variable {x y z d d' : V}

variable {level tags : Finset (Finset V) → ℕ}

structure Optimum (F P : Finset (Finset V)) (level tags : Finset (Finset V) → ℕ) : Prop where
  pack : Packing F P
  size : P.card = nu F
  second : ∀ Q, Packing F Q → Q.card = P.card → level Q ≤ level P
  third : ∀ Q, Packing F Q → Q.card = P.card → level Q = level P → tags Q ≤ tags P

theorem optimum_exists (F : Finset (Finset V)) (L K : Finset (Finset V) → ℕ) :
    ∃ P, Optimum F P L K := by
  classical
  let top := F.powerset.filter (fun Q => Packing F Q ∧ Q.card = nu F)
  have top_iff : ∀ Q, Q ∈ top ↔ Packing F Q ∧ Q.card = nu F := by
    intro Q
    exact ⟨fun hh => (mem_filter.mp hh).2,fun hh => mem_filter.mpr ⟨mem_powerset.mpr hh.1.1,hh⟩⟩
  obtain ⟨T,ht,eq⟩ := exists_max_packing F
  obtain ⟨U,hu,best⟩ := exists_max_image top L ⟨T,(top_iff T).mpr ⟨ht,eq⟩⟩
  let next := top.filter fun Q => L Q = L U
  obtain ⟨P,hp,best'⟩ := exists_max_image next K ⟨U,mem_filter.mpr ⟨hu,rfl⟩⟩
  obtain ⟨hpt,hpl⟩ := mem_filter.mp hp
  obtain ⟨pack,sz⟩ := (top_iff _).mp hpt
  refine ⟨P,pack,sz,?_,?_⟩
  · intro Q hQ heq
    rw [hpl]
    exact best Q ((top_iff _).mpr ⟨hQ,heq.trans sz⟩)
  · intro Q hQ heq hL
    exact best' Q (mem_filter.mpr ⟨(top_iff _).mpr ⟨hQ,heq.trans sz⟩,hL.trans hpl⟩)

theorem Optimum.filtered (opt : Optimum F P level tags) (sub : Q ⊆ F) (hp : P ⊆ Q) :
    Optimum Q P level tags := by
  have pack : Packing Q P := ⟨hp,opt.pack.2⟩
  exact ⟨pack,le_antisymm (packing_card_le pack) ((nu_mono sub).trans opt.size.ge),
    fun T ht => opt.second T (packing_mono sub ht),fun T ht => opt.third T (packing_mono sub ht)⟩

def changed (P D R : Finset (Finset V)) := R ∪ (P \ D)

theorem Optimum.test (opt : Optimum F P level tags) (hf : Triangles F)
    (batch : Batch F P D R) (hd : D ⊆ P) (sz : R.card = D.card) :
    Packing F (changed P D R) ∧ (changed P D R).card = P.card ∧
    (level (changed P D R) < level P ∨
      (level (changed P D R) = level P ∧ tags (changed P D R) ≤ tags P)) := by
  obtain ⟨pack,eq⟩ := batch.realize hf opt.pack
  have le := card_sdiff_add_card_eq_card hd
  have cardEq : (changed P D R).card = P.card := by rw [changed,eq,sz,add_comm,le]
  refine ⟨pack,cardEq,?_⟩
  rcases (opt.second _ pack cardEq).lt_or_eq with lt | hL
  · exact Or.inl lt
  · exact Or.inr ⟨hL,opt.third _ pack cardEq hL⟩

theorem Page.switch (p : Page F P I b W) (h : Frame G F P) (opt : Optimum F P level tags) :
    let T := changed P {I} {W}
    Packing F T ∧ T.card = P.card ∧ (level T < level P ∨ (level T = level P ∧ tags T ≤ tags P)) :=
  opt.test h.sizes (Batch.one p.row (p.uses h.pack.2 (mem_singleton_self _)))
    (singleton_subset_iff.mpr p.owner) (by simp)

/-- A page switch preserving total rank cannot introduce a strict net tag gain.
This is the second tie-break required in the mixed case of Section 6. -/
theorem Page.no_gain (p : Page F P I b W) (h : Frame G F P) (opt : Optimum F P level tags)
    (safe : level P ≤ level (changed P {I} {W})) :
    tags (changed P {I} {W}) ≤ tags P := by
  rcases (p.switch h opt).2.2 with lt | eq
  · exact (not_lt_of_ge safe lt).elim
  · exact eq.2

/-- The mixed switch has two different old contacts on J. In particular its
rows are disjoint, so they really do test the secondary objective. -/
theorem Binary.mixed_switch (r : Binary F P I J a k X) (q : Page F P J c Z)
    (hc : c ≠ k) (h : Frame G F P) (opt : Optimum F P level tags) :
    let T := changed P {I,J} {Z,X}
    Packing F T ∧ T.card = P.card ∧ (level T < level P ∨ (level T = level P ∧ tags T ≤ tags P)) := by
  have i : I ∈ ({I,J} : Finset (Finset V)) := by simp
  have j : J ∈ ({I,J} : Finset (Finset V)) := by simp
  have b := Batch.one r.row (r.uses h.pack.2 i j)
  have sep : ∀ t ∈ ({X} : Finset (Finset V)), Disjoint (edges Z) (edges t) := by
    intro t ht
    rw [mem_singleton.mp ht]
    exact q.avoids h r.row r.outside r.second r.xd hc
  exact opt.test h.sizes (b.append q.row (q.uses h.pack.2 j) sep)
    (insert_subset r.left (singleton_subset_iff.mpr r.right))
    (by rw [append_card (h.sizes _ q.row) sep,card_singleton,card_pair (r.owners_ne h)])

variable {ι : Type*} [DecidableEq ι]

/-- Pointwise improvement at a source forces failure of some other local
guarantee. The explicit complement bound permits a gain at a
distinct remembered source to compensate for a loss in one good block. -/
theorem Binary.mixed_obstruction (r : Binary F P I J a k X) (q : Page F P J c Z)
    (hc : c ≠ k) (h : Frame G F P) (B : Finset ι) (value : Finset (Finset V) → ι → ℕ)
    (opt : Optimum F P (fun U => ∑ i ∈ B, value U i) tags) (src : ι) (hsrc : src ∈ B)
    (comp : (∑ i ∈ B.erase src, value P i) ≤
      ∑ i ∈ B.erase src, value (changed P {I,J} {Z,X}) i) :
    value (changed P {I,J} {Z,X}) src ≤ value P src := by
  let T := changed P {I,J} {Z,X}
  obtain ⟨hp,eq,_⟩ := r.mixed_switch q hc h opt
  have le : (∑ i ∈ B, value T i) ≤ ∑ i ∈ B, value P i := opt.second T hp eq
  rw [← add_sum_erase _ _ hsrc,← add_sum_erase B (value P) hsrc] at le
  change (∑ i ∈ B.erase src, value P i) ≤ ∑ i ∈ B.erase src, value T i at comp
  change value T src ≤ value P src
  omega

end Tuza.Overlap
