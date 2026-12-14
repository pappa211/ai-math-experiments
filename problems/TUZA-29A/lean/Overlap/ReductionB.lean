import Overlap.ValidB

/-! Reconstruction, and the precise outstanding graph-free obligation for B. -/
namespace Tuza.Overlap
open Finset Tuza.Campaign
set_option linter.unusedSectionVars false
universe u
variable {V : Type u} [DecidableEq V]
variable {F P Q : Finset (Finset V)} {s t e f g : Finset V}
variable [Fintype V] {G : SimpleGraph V}
variable {I J W Z X b c a k : Finset V} {D R M : Finset (Finset V)}
variable {x y z d d' : V}

variable {sel paid : Finset (Finset V)}

theorem Page.released (p : Page F P I b W) (h : Frame G F P)
    (sol : (schemeOf F P).Solution sel paid) (hb : b ∈ sel) :
    (∃ a ∈ edges I, a ∈ support P ∧ a ∉ sel) ∧ ∃ e ∈ edges W, e ∈ paid := by
  have hr := p.live_base h (sol.allowed hb)
  obtain ⟨a,e,mark⟩ := mem_reserved.mp hr
  obtain ⟨ha,he⟩ := sol.release b a e mark hb
  obtain ⟨J,x,d,_,c,rfl⟩ := mark
  obtain ⟨Z,z⟩ := c.data
  have eq := same_owner h.pack.2 p.owner z.page.owner p.side z.page.side
  subst J
  have ew := z.unique W p
  subst Z
  have n : x ≠ d := fun eq => z.off (eq ▸ z.center)
  exact ⟨⟨a,z.spoke,support_iff.mpr ⟨I,p.owner,z.spoke⟩,ha⟩,
    ⟨_,side_pair (side_points p.base z.basePoint) z.tip n,he⟩⟩

theorem private_of_small (h : Frame G F P) (ht : t ∈ F) (hn : t ∉ P)
    (small : (contact P t).card < 2) : ∃ I b, Page F P I b t := by
  obtain ⟨b,hb,hp⟩ := h.meets ht
  obtain ⟨I,hi,hei⟩ := support_iff.mp hp
  have le : (contact P t).card ≤ 1 := by omega
  exact ⟨I,b,hi,hei,ht,hn,hb,fun _ he hep =>
    card_le_one_iff.mp le (mem_contact.mpr ⟨he,hep⟩)
      (mem_contact.mpr ⟨hb,support_iff.mpr ⟨I,hi,hei⟩⟩)⟩

theorem reconstruct (h : Frame G F P) (sol : (schemeOf F P).Solution sel paid) :
    Covers F ((support P \ sel) ∪ paid) := by
  intro t ht
  have via : ∀ e ∈ edges t, e ∈ support P → e ∉ sel →
      ∃ f ∈ (support P \ sel) ∪ paid, f ∈ edges t := fun e he hp hn =>
    ⟨e,mem_union_left _ (mem_sdiff.mpr ⟨hp,hn⟩),he⟩
  by_cases own : t ∈ P
  · by_cases act : Active F P t
    · obtain ⟨b,W,p⟩ := act
      by_cases skip : b ∈ sel
      · obtain ⟨a,ha,hp,hn⟩ := (p.released h sol skip).1
        exact via a ha hp hn
      · exact via b p.side p.packed skip
    · have bare := mem_bare.mpr (show t ∈ P ∧ ¬ Active F P t from ⟨own,act⟩)
      obtain ⟨a,ha,hn⟩ := not_subset.mp (sol.bare _ (mem_image.mpr ⟨t,bare,rfl⟩))
      exact via a ha (support_iff.mpr ⟨t,own,ha⟩) hn
  by_cases small : (contact P t).card < 2
  · obtain ⟨I,b,p⟩ := private_of_small h ht own small
    by_cases skip : b ∈ sel
    · obtain ⟨e,he,hp⟩ := (p.released h sol skip).2
      exact ⟨e,mem_union_right _ hp,he⟩
    · exact via b p.base p.packed skip
  have ns : ¬ contact P t ⊆ sel := by
    intro sub
    have live_ : contact P t ⊆ live F P := sub.trans sol.allowed
    have hc := obligation_iff.mpr ⟨t,ht,own,le_of_not_gt small,live_,rfl⟩
    exact sol.hits _ hc sub
  obtain ⟨e,he,hn⟩ := not_subset.mp ns
  exact via e (mem_contact.mp he).1 (mem_contact.mp he).2 hn

theorem reconstructed_bound (h : Frame G F P) (sol : (schemeOf F P).Solution sel paid) :
    tau F ≤ 2 * nu F := by
  have sub : sel ⊆ support P := sol.allowed.trans live_packed
  have sz := card_sdiff_add_card_eq_card sub
  have hp := support_size (triangles_mono h.pack.1 h.sizes) h.pack.2
  have hs : 6 * (spokeSides F P).card + 4 * (bareSides F P).card + 12 * paid.card ≤
      12 * sel.card := sol.saves
  rw [targets h] at hs
  have cost := (tau_le_card (reconstruct h sol)).trans (card_union_le _ _)
  rw [← h.best]
  omega

/-- Conditional reduction only. Every graph-specific side condition, including
the original maximum, is discharged before invoking the finite selection premise. -/
theorem theoremB_of_rounding (solve : SchemeRounding.{u}) : TheoremB.{u} := by
  intro V _ _ G hk hp
  obtain ⟨P,pack,sz,cap⟩ := hp
  have h := Frame.of_free hk pack sz
  obtain ⟨sel,paid,sol⟩ := solve (Finset V) (schemeOf (triangles G) P) (scheme_valid h cap)
  exact reconstructed_bound h sol

end Tuza.Overlap
