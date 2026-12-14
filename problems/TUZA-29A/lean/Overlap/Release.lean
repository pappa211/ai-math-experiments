import Overlap.OwnerValid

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

variable {sel paid : Finset (Finset V)} {pay : Finset V → Finset (Finset V)}

structure Finished (sel paid : Finset (Finset V)) (pay : Finset V → Finset (Finset V)) : Prop where
  sol : m.scheme.ASolution sel paid
  blocksPaid : ∀ U ∈ blocks G, Covers (insideRows G U) (pay U ∪ paid) ∧
    m.fixed U ∪ m.alloc U ∪ (m.ask U \ sel) ⊆ pay U ∧
    (pay U).card + (m.ask U ∩ sel).card ≤ m.n U

theorem ask_tag (hu : U ∈ blocks G) (he : b ∈ m.ask U) : b ∈ graphEdges G U :=
  (mem_inter.mp ((m.rules U hu).requests _ he).1.held).1

theorem selected_call (sol : m.scheme.ASolution sel paid)
    (h : b ∈ m.calls) (hb : b ∈ sel) : ∃ I a x d, m.Virtual I b a x d ∧
      a ∉ sel ∧ ({x,d} : Finset V) ∈ paid := by
  have ht := (m.call_tag h).1
  have base := (mem_union.mp (sol.allowed hb)).resolve_left (fun he => m.loose_plain he ht)
  obtain ⟨a,L,hL⟩ := base_iff.mp base
  have rel := sol.release _ _ _ hL hb
  obtain ⟨I,x,d,p,rfl⟩ := hL
  rcases p.hub.mode with r | r
  · exact ((mem_sdiff.mp (m.pages_plain _ (m.page_mem.mpr ⟨_,r.page⟩))).2 ht).elim
  exact ⟨I,a,x,d,r,rel⟩

theorem selected_page (sol : m.scheme.ASolution sel paid)
    (w : Page m.rows P I b W) (hb : b ∈ sel) :
    (∃ a ∈ ordinary G I, a ∉ sel) ∧ ∃ f ∈ paid, f ∈ edges W := by
  have base := (mem_union.mp (sol.allowed hb)).resolve_left (m.loose_no_page w)
  obtain ⟨a,L,hL⟩ := base_iff.mp base
  have rel := sol.release _ _ _ hL hb
  obtain ⟨J,x,d,p,rfl⟩ := hL
  have eq := same_owner m.peak.pk.2 w.owner p.hub.sp.owner w.side p.hub.sp.base
  subst J
  refine ⟨⟨a,p.hub.sp.plain,rel.1⟩,{x,d},rel.2,?_⟩
  rcases p.hub.mode with r | r
  · rw [← r.unique _ w]
    exact p.hub.leg
  have mem := m.page_mem.mpr ⟨_,w⟩
  rw [r.extra.1] at mem
  contradiction

theorem finish_exists (sol : m.scheme.ASolution sel paid) : ∃ pay, m.Finished sel paid pay := by
  have buy : ∀ U, ∃ B, U ∈ blocks G → Covers (insideRows G U) (B ∪ paid) ∧
      m.fixed U ∪ m.alloc U ∪ (m.ask U \ sel) ⊆ B ∧ B.card + (m.ask U ∩ sel).card ≤ m.n U := by
    intro U
    by_cases hu : U ∈ blocks G
    · have rel : Release G P U (m.ask U) sel paid := by
        intro e he hs
        have h : e ∈ m.calls := mem_biUnion.mpr ⟨U,hu,he⟩
        obtain ⟨I,a,x,d,v,_,leg⟩ := m.selected_call sol h hs
        obtain ⟨three,inside⟩ := v.release hu he
        exact ⟨three,_,leg,inside⟩
      obtain ⟨B,h⟩ := (m.rules U hu).finish sel paid rel
      exact ⟨B,fun _ => h⟩
    exact ⟨∅,fun h => (hu h).elim⟩
  choose pay hp using buy
  exact ⟨pay,sol,hp⟩

theorem zero_payment : ∃ Z, Covers m.isolated Z ∧ Z.card ≤ m.isolated.card := by
  have chooseOne : ∀ X, ∃ e, X ∈ m.isolated → e ∈ edges X := by
    intro X
    by_cases hx : X ∈ m.isolated
    · obtain ⟨e,he⟩ := edges_nonempty (s := X) (by rw [m.sz _ (mem_filter.mp hx).1]; decide)
      exact ⟨e,fun _ => he⟩
    exact ⟨∅,fun h => (hx h).elim⟩
  choose f hf using chooseOne
  exact ⟨m.isolated.image f,fun X hx => ⟨f X,mem_image_of_mem f hx,hf _ hx⟩,card_image_le⟩

noncomputable def plainSupport (G : SimpleGraph V) (P : Finset (Finset V)) := support P \ tags G
noncomputable def total (G : SimpleGraph V) (P sel paid Z : Finset (Finset V))
    (pay : Finset V → Finset (Finset V)) :=
  plainSupport G P \ sel ∪ paid ∪ Z ∪ (blocks G).biUnion pay

variable {m}
variable (fin : m.Finished sel paid pay)
include fin

theorem Finished.keep_call (h : b ∈ m.calls) (n : b ∉ sel) : b ∈ (blocks G).biUnion pay := by
  obtain ⟨U,hu,hb⟩ := mem_biUnion.mp h
  exact mem_biUnion.mpr ⟨U,hu,(fin.blocksPaid _ hu).2.1 (mem_union_right _ (mem_sdiff.mpr ⟨hb,n⟩))⟩

theorem Finished.keep_all (h : I ∈ allTagged G P) :
    ∃ e ∈ (blocks G).biUnion pay, e ∈ edges I := by
  obtain ⟨e,ei,mem⟩ := m.hit _ h
  obtain ⟨U,hu,hb⟩ := mem_biUnion.mp mem
  exact ⟨e,mem_biUnion.mpr ⟨U,hu,(fin.blocksPaid _ hu).2.1
    (mem_union_left _ (mem_union_right _ hb))⟩,ei⟩

theorem Finished.keep_fixed (h : e ∈ m.prepay) : e ∈ (blocks G).biUnion pay := by
  obtain ⟨U,hu,hb⟩ := mem_biUnion.mp h
  exact mem_biUnion.mpr ⟨U,hu,(fin.blocksPaid _ hu).2.1
    (mem_union_left _ (mem_union_left _ hb))⟩

end Contract

end Tuza.Overlap
