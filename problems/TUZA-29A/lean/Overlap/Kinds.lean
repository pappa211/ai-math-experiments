import Overlap.Scheme
import Overlap.Assignments

/-! Owner classification and support counts, without bounding any free side. -/
namespace Tuza.Overlap
open Finset Tuza.Campaign
set_option linter.unusedSectionVars false
universe u
variable {V : Type u} [DecidableEq V]
variable {F P Q : Finset (Finset V)} {s t e f g : Finset V}
variable [Fintype V] {G : SimpleGraph V}
variable {I J W Z X b c a k : Finset V} {D R M : Finset (Finset V)}
variable {x y z d d' : V}

def Active (F P : Finset (Finset V)) (I : Finset V) : Prop := ∃ b W, Page F P I b W

noncomputable def active (F P : Finset (Finset V)) : Finset (Finset V) := by
  classical
  exact P.filter (Active F P)

noncomputable def bareOwners (F P : Finset (Finset V)) := P \ active F P

noncomputable def spokeSides (F P : Finset (Finset V)) : Finset (Finset V) := by
  classical
  exact (support P).filter (fun a => ∃ I b W, Page F P I b W ∧ a ∈ edges I ∧ b ≠ a)

noncomputable def bareSides (F P : Finset (Finset V)) := support (bareOwners F P)

def MarkLeg (F P : Finset (Finset V)) (b a e : Finset V) : Prop :=
  ∃ I x d, Marked F P I b a ∧ Certified F P I b a x d ∧ e = {x,d}

noncomputable def reserved (F P : Finset (Finset V)) : Finset (Finset V) := by
  classical
  exact (support P).filter fun b => ∃ a e, MarkLeg F P b a e

noncomputable def live (F P : Finset (Finset V)) :=
  spokeSides F P ∪ bareSides F P ∪ reserved F P

@[simp] theorem mem_active : I ∈ active F P ↔ Active F P I := by
  classical
  unfold active
  rw [mem_filter]
  exact ⟨And.right, fun h => ⟨by obtain ⟨_,_,p⟩ := h; exact p.owner,h⟩⟩

theorem Page.active (p : Page F P I b W) : I ∈ active F P := mem_active.mpr ⟨b,W,p⟩

theorem mem_bare : I ∈ bareOwners F P ↔ I ∈ P ∧ ¬ Active F P I := by
  rw [bareOwners,mem_sdiff,mem_active]

theorem mem_spoke : a ∈ spokeSides F P ↔
    ∃ I b W, Page F P I b W ∧ a ∈ edges I ∧ b ≠ a := by
  classical
  rw [spokeSides,mem_filter]
  refine ⟨And.right,?_⟩
  rintro ⟨I,b,W,p,he,ne⟩
  exact ⟨support_iff.mpr ⟨I,p.owner,he⟩,I,b,W,p,he,ne⟩

theorem mem_reserved : b ∈ reserved F P ↔ ∃ a e, MarkLeg F P b a e := by
  classical
  rw [reserved,mem_filter]
  refine ⟨And.right,?_⟩
  rintro ⟨a,e,I,x,d,m,c,h⟩
  obtain ⟨_,p⟩ := c.data
  exact ⟨p.page.packed,a,e,I,x,d,m,c,h⟩

theorem live_packed : live F P ⊆ support P := by
  classical
  refine union_subset (union_subset (filter_subset _ _) ?_) (filter_subset _ _)
  intro e he
  obtain ⟨I,hi,hai⟩ := support_iff.mp he
  exact support_iff.mpr ⟨I,(mem_bare.mp hi).1,hai⟩

theorem Page.not_bare (p : Page F P I b W) (hp : Independent P) (ha : a ∈ edges I) :
    a ∉ bareSides F P := by
  intro he
  obtain ⟨J,hj,haj⟩ := support_iff.mp he
  obtain ⟨hjp,hn⟩ := mem_bare.mp hj
  have eq := same_owner hp p.owner hjp ha haj
  subst J
  exact hn ⟨b,W,p⟩

theorem Page.base_not_spoke (p : Page F P I b W) (h : Frame G F P) : b ∉ spokeSides F P := by
  intro he
  obtain ⟨J,c,Z,q,hbj,ne⟩ := mem_spoke.mp he
  have eq := same_owner h.pack.2 p.owner q.owner p.side hbj
  subst J
  exact ne (q.base_eq h p)

theorem Page.live_base (p : Page F P I b W) (h : Frame G F P) (hb : b ∈ live F P) :
    b ∈ reserved F P := by
  refine (mem_union.mp hb).resolve_left ?_
  intro hh
  exact (mem_union.mp hh).elim (p.base_not_spoke h) (p.not_bare h.pack.2 p.side)

theorem sides_separate (h : Frame G F P) :
    Disjoint (spokeSides F P) (bareSides F P) ∧
    Disjoint (spokeSides F P ∪ bareSides F P) (reserved F P) := by
  constructor
  · apply disjoint_left.mpr
    intro a ha
    obtain ⟨_,_,_,p,he,_⟩ := mem_spoke.mp ha
    exact p.not_bare h.pack.2 he
  · apply disjoint_left.mpr
    intro b hb hr
    obtain ⟨_,_,_,_,_,_,cert,_⟩ := mem_reserved.mp hr
    obtain ⟨_,p⟩ := cert.data
    exact (mem_union.mp hb).elim (p.page.base_not_spoke h) (p.page.not_bare h.pack.2 p.page.side)

theorem support_size (ht : Triangles P) (ip : Independent P) :
    (support P).card = 3 * P.card := by
  have pd : (↑P : Set (Finset V)).PairwiseDisjoint edges := fun i hi j hj ne => ip i hi j hj ne
  rw [support,card_biUnion pd,sum_congr rfl (fun t h => edges_size (ht t h))]
  simp [Nat.mul_comm]

theorem spokes_at_owner (h : Frame G F P) (p : Page F P I b W) :
    edges I ∩ spokeSides F P = (edges I).erase b := by
  ext e
  rw [mem_inter,mem_erase]
  constructor
  · rintro ⟨hi,hs⟩
    exact ⟨fun eq => p.base_not_spoke h (eq ▸ hs),hi⟩
  · rintro ⟨ne,hi⟩
    exact ⟨hi,mem_spoke.mpr ⟨I,b,W,p,hi,ne.symm⟩⟩

theorem spokes_size (h : Frame G F P) : (spokeSides F P).card = 2 * (active F P).card := by
  let parts := fun I => edges I ∩ spokeSides F P
  have eq : spokeSides F P = (active F P).biUnion parts := by
    ext a
    constructor
    · intro ha
      obtain ⟨I,b,W,p,he,ne⟩ := mem_spoke.mp ha
      exact mem_biUnion.mpr ⟨I,p.active,mem_inter.mpr ⟨he,ha⟩⟩
    · intro ha
      obtain ⟨i,hi,hi'⟩ := mem_biUnion.mp ha
      exact (mem_inter.mp hi').2
  have sub : active F P ⊆ P := by
    intro i hi
    obtain ⟨_,_,p⟩ := mem_active.mp hi
    exact p.owner
  have pd : (↑(active F P) : Set (Finset V)).PairwiseDisjoint parts :=
    fun i hi j hj ne => Disjoint.mono inter_subset_left inter_subset_left (h.pack.2 i (sub hi) j (sub hj) ne)
  have count : ∀ i ∈ active F P, (parts i).card = 2 := by
    intro i hi
    obtain ⟨_,_,p⟩ := mem_active.mp hi
    dsimp [parts]
    rw [spokes_at_owner h p,card_erase_of_mem p.side,edges_size (h.sizes _ (h.pack.1 p.owner))]
  rw [eq,card_biUnion pd,sum_congr rfl count]
  simp [Nat.mul_comm]

theorem targets (h : Frame G F P) :
    6 * (spokeSides F P).card + 4 * (bareSides F P).card = 12 * P.card := by
  have sub : active F P ⊆ P := by
    intro i hi
    obtain ⟨_,_,p⟩ := mem_active.mp hi
    exact p.owner
  have hb : bareOwners F P ⊆ P := sdiff_subset
  have hp := triangles_mono h.pack.1 h.sizes
  have sz : (bareOwners F P).card + (active F P).card = P.card := card_sdiff_add_card_eq_card sub
  rw [spokes_size h,bareSides,support_size (triangles_mono hb hp) (independent_mono hb h.pack.2)]
  omega

end Tuza.Overlap
