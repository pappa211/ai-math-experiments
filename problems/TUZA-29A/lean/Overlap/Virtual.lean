import Overlap.Mixed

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

namespace Contract

variable (m : Contract G P)

theorem pin (ea : e ∈ edges I) (fa : f ∈ edges I) (n : e ≠ f) (xe : x ∈ e) (xf : x ∈ f)
    (ye : y ∈ e) (yf : y ∈ f) : x = y := by
  by_contra ne
  have e' : ({x,y} : Finset V) = e := eq_of_subset_of_card_le
    (insert_subset xe (singleton_subset_iff.mpr ye)) (by rw [card_pair ne,(mem_edges.mp ea).2])
  exact n (e'.symm.trans (eq_of_subset_of_card_le
    (insert_subset xf (singleton_subset_iff.mpr yf)) (by rw [card_pair ne,(mem_edges.mp fa).2])))

structure Fourth (G : SimpleGraph V) (P : Finset (Finset V)) (U b : Finset V) (d : V) : Prop where
  crit : Critical G P U b
  fourth : d ∈ U
  notBase : d ∉ b
  notCenter : d ≠ Classical.choose crit.star

theorem Fourth.same (p : Fourth G P U b d) (q : Fourth G P U b d') : d = d' := by
  let x := Classical.choose p.crit.star
  have hx : OnStar U x ((taken G P U).erase b) := Classical.choose_spec p.crit.star
  have n : x ∉ b := by
    intro h
    apply single_bad p.crit.block p.crit.single.1 p.crit.zero
    refine Or.inr ⟨x,?_⟩
    intro f hf
    by_cases eq : f = b
    · rwa [eq]
    exact hx.2 _ (mem_erase.mpr ⟨eq,hf⟩) (held_sub hf)
  have be := held_sub p.crit.held
  have eb : b ∈ edges (U.erase x) := mem_edges.mpr ⟨fun _ h =>
    mem_erase.mpr ⟨fun eq => n (eq ▸ h),side_points be h⟩,(mem_edges.mp be).2⟩
  have sz : (U.erase x).card = 3 := by rw [card_erase_of_mem hx.1,p.crit.single.1.card_eq]
  exact outside_unique sz eb (mem_erase.mpr ⟨p.notCenter,p.fourth⟩) p.notBase
    (mem_erase.mpr ⟨q.notCenter,q.fourth⟩) q.notBase

structure Virtual (I b a : Finset V) (x d : V) : Prop where
  extra : m.Extra I b
  sp : m.Sp I b a
  basePoint : x ∈ b
  spokePoint : x ∈ a
  off : d ∉ I
  src : ∃ U ∈ blocks G, b ∈ m.ask U ∧ (taken G P U).card = 3 ∧ m.ask U = {b} ∧ Fourth G P U b d

variable {m}

theorem Virtual.tip_eq (p : m.Virtual I b a x d) (q : m.Virtual I b k y d') : d = d' := by
  obtain ⟨U,hu,_,_,_,u⟩ := p.src
  obtain ⟨T,ht,_,_,_,v⟩ := q.src
  have eq := tag_unique m.peak.cap hu ht (mem_inter.mp u.crit.held).1 (mem_inter.mp v.crit.held).1
  subst T
  exact u.same v

theorem Virtual.guide (p : m.Virtual I b a x d) : ({x,d} : Finset V) ∈ tags G := by
  obtain ⟨U,hu,_,_,_,u⟩ := p.src
  have xu := side_points (held_sub u.crit.held) p.basePoint
  exact in_tag hu (graph_of_single u.crit.single.1 (side_pair xu u.fourth
    (fun eq => p.off (eq ▸ side_points p.sp.base p.basePoint))))

theorem Virtual.face (p : m.Virtual I b a x d) :
    insert d b ∈ triangles G ∧ insert d b ∉ exposedRows G := by
  obtain ⟨U,hu,_,_,_,u⟩ := p.src
  have sub := insert_subset u.fourth (mem_edges.mp (held_sub u.crit.held)).1
  exact ⟨mem_triangles.mpr (subset_clique u.crit.single.1 sub
    (by rw [card_insert_of_notMem u.notBase,(mem_edges.mp p.sp.base).2])),
    fun hx => (exposed_iff.mp hx).2 _ u.crit.single.1 sub⟩

theorem Virtual.release (p : m.Virtual I b a x d) (hu : U ∈ blocks G) (he : b ∈ m.ask U) :
    (taken G P U).card = 3 ∧ ({x,d} : Finset V) ∈ edges U := by
  obtain ⟨T,ht,_,three,_,v⟩ := p.src
  have c := ((m.rules _ hu).requests _ he).1
  have eq := tag_unique m.peak.cap hu ht (mem_inter.mp c.held).1 (mem_inter.mp v.crit.held).1
  subst T
  exact ⟨three,side_pair (side_points (held_sub c.held) p.basePoint) v.fourth
    (fun e => v.notBase (e ▸ p.basePoint))⟩

end Contract

end Tuza.Overlap
