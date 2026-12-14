import Overlap.Routes

/-! Marked is the least predicate containing both orientations of each
free pair and closed under the stated binary base-to-spoke rule. -/
namespace Tuza.Overlap
open Finset Tuza.Campaign
set_option linter.unusedSectionVars false
universe u
variable {V : Type u} [DecidableEq V]
variable {F P Q : Finset (Finset V)} {s t e f g : Finset V}
variable [Fintype V] {G : SimpleGraph V}
variable {I J W Z X b c a k : Finset V} {D R M : Finset (Finset V)}
variable {x y z d d' : V}

inductive Marked (F P : Finset (Finset V)) : Finset V → Finset V → Finset V → Prop where
  | seed {I J a k X b c W Z : Finset V} (r : Binary F P I J a k X)
      (p : Page F P I b W) (q : Page F P J c Z) (hb : b ≠ a) (hc : c ≠ k) :
      Marked F P I b a
  | step {I J a k X b c Z : Finset V} (prior : Marked F P I b a)
      (r : Binary F P I J b k X) (q : Page F P J c Z) (hc : c ≠ k) : Marked F P J c k

/-- Every member of M has a certificate whose owners stay in M. This is
the prefix invariant, without an arbitrary choice of a shortest path. -/
def ClosedRoutes (F P M : Finset (Finset V)) (x d : V) : Prop :=
  ∀ I ∈ M, ∃ b a W D R, D ⊆ M ∧ Route F P I b a W x d D R

def Certified (F P : Finset (Finset V)) (I b a : Finset V) (x d : V) : Prop :=
  ∃ M W D R, ClosedRoutes F P M x d ∧ D ⊆ M ∧ Route F P I b a W x d D R

theorem Certified.seed (h : Frame G F P) (r : Binary F P I J a k X)
    (p : Rooted F P I b a W x d) (q : Rooted F P J c k Z x d) :
    Certified F P I b a x d := by
  have r₁ := Route.seed h r p q
  have r₂ := Route.seed h r.swap q p
  refine ⟨{I,J},W,{I,J},{Z,X},?_,Subset.rfl,r₁⟩
  intro t ht
  rcases mem_insert.mp ht with rfl | ht
  · exact ⟨b,a,W,_,_,Subset.rfl,r₁⟩
  · rw [mem_singleton.mp ht]
    exact ⟨c,k,Z,_,_,by rw [pair_comm],r₂⟩

theorem Certified.data (m : Certified F P I b a x d) : ∃ W, Rooted F P I b a W x d := by
  obtain ⟨_,W,_,_,_,_,l⟩ := m
  exact ⟨W,l.data⟩

theorem Certified.propagate (m : Certified F P I b a x d) (h : Frame G F P)
    (r : Binary F P I J b k X) (q : Page F P J c Z) (hc : c ≠ k) :
    Certified F P J c k x d := by
  obtain ⟨M,W,D,R,closed,sub,l⟩ := m
  by_cases hm : J ∈ M
  · obtain ⟨c',k',U,T,S,sub',l'⟩ := closed J hm
    have ec := l'.data.page.base_eq h q
    subst c'
    obtain ⟨y,hyb,hyk⟩ := side_meets (h.sizes _ r.row) r.xa r.xd
    have xy := owners_point h.pack.2 r.left r.right (r.owners_ne h) l.data.center
      l'.data.center (side_points r.first hyb) (side_points r.second hyk)
    have ek := l'.data.same_spoke h r.second hc (xy.symm ▸ hyk)
    subst k'
    exact ⟨M,U,T,S,closed,sub',l'⟩
  · have l' := l.extend h r (fun hj => hm (sub hj)) q hc
    have sub' := insert_subset_insert J sub
    refine ⟨insert J M,Z,_,_,?_,sub',l'⟩
    intro t ht
    rcases mem_insert.mp ht with eq | ht
    · subst t
      exact ⟨c,k,Z,_,_,sub',l'⟩
    · obtain ⟨f,g,U,T,S,st,lt⟩ := closed _ ht
      exact ⟨f,g,U,T,S,st.trans (subset_insert J M),lt⟩

theorem Marked.certified (m : Marked F P I b a) (h : Frame G F P) :
    ∃ x d, Certified F P I b a x d := by
  induction m with
  | seed r p q hb hc =>
    obtain ⟨x,d,pi,pj⟩ := r.rooted_pair h p q hb hc
    exact ⟨x,d,Certified.seed h r pi pj⟩
  | step _ r q hc ih =>
    obtain ⟨x,d,cert⟩ := ih
    exact ⟨x,d,cert.propagate h r q hc⟩

theorem Certified.intrinsic (m : Certified F P I b a x d) (n : Certified F P I b a y d')
    (h : Frame G F P) : x = y ∧ d = d' := by
  obtain ⟨_,p⟩ := m.data
  obtain ⟨_,q⟩ := n.data
  exact ⟨p.same_root q,p.same_tip q h⟩

/-- Every marking step, including a return to an old owner, preserves the group. -/
theorem Marked.step_group (m : Marked F P I b a) (h : Frame G F P)
    (r : Binary F P I J b k X) (q : Page F P J c Z) (hc : c ≠ k) :
    ∃ x d, Certified F P I b a x d ∧ Certified F P J c k x d := by
  obtain ⟨x,d,l⟩ := m.certified h
  exact ⟨x,d,l,l.propagate h r q hc⟩

theorem Binary.seed_group (r : Binary F P I J a k X) (h : Frame G F P)
    (p : Page F P I b W) (q : Page F P J c Z) (hb : b ≠ a) (hc : c ≠ k) :
    ∃ x d, Certified F P I b a x d ∧ Certified F P J c k x d := by
  obtain ⟨x,d,pi,pj⟩ := r.rooted_pair h p q hb hc
  exact ⟨x,d,Certified.seed h r pi pj,Certified.seed h r.swap pj pi⟩

end Tuza.Overlap
