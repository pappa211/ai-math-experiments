import Overlap.OwnerScheme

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

theorem clause_iff : H ∈ m.clauses ↔ ∃ X ∈ m.rows, 2 ≤ (contact P X).card ∧ contact P X = H := by
  simp only [clauses,mem_image,mem_filter,and_assoc]

theorem pair_row (h : ({a,k} : Finset (Finset V)) ∈ m.clauses) :
    ∃ X ∈ m.rows, a ∈ edges X ∧ k ∈ edges X ∧ contact P X = {a,k} := by
  obtain ⟨X,hx,_,eq⟩ := m.clause_iff.mp h
  exact ⟨X,hx,(mem_contact.mp (show a ∈ contact P X by rw [eq]; simp)).1,
    (mem_contact.mp (show k ∈ contact P X by rw [eq]; simp)).1,eq⟩

theorem as_binary (s : m.Sp I b a) (t : m.Sp J c k) (h : ({a,k} : Finset (Finset V)) ∈ m.clauses) :
    ∃ X, Binary m.rows P I J a k X := by
  obtain ⟨X,hx,ax,kx,eq⟩ := m.pair_row h
  have n : a ≠ k := by
    rintro rfl
    obtain ⟨Y,_,ge,e⟩ := m.clause_iff.mp h
    rw [e] at ge
    simp at ge
  refine ⟨X,s.owner,t.owner,s.side,t.side,hx,(m.info hx).2.1,ax,kx,n,?_⟩
  intro e he hp
  have mem := mem_contact.mpr ⟨he,hp⟩
  rwa [eq,mem_insert,mem_singleton] at mem

theorem incidence (sub : ∀ X ∈ m.rows, 2 ≤ (contact P X).card → e ∈ edges X → X ∈ R) :
    (occurrences m.clauses e).card ≤ R.card := by
  have le : occurrences m.clauses e ⊆ R.image (contact P) := by
    intro C h
    obtain ⟨hc,he⟩ := mem_filter.mp h
    obtain ⟨X,hx,ge,rfl⟩ := m.clause_iff.mp hc
    exact mem_image.mpr ⟨X,sub _ hx ge (mem_contact.mp he).1,rfl⟩
  exact (card_le_card le).trans card_image_le

include m in
theorem on_owner : ∀ e ∈ support P, (through (triangles G) e).card ≤ 3 := by
  intro e he
  obtain ⟨I,hi,ei⟩ := support_iff.mp he
  exact m.peak.cap _ (graph_side (mem_triangles.mp (ext_tri (m.peak.pk.1 hi))) ei)

include m in
theorem owners_in : Packing (triangles G) P :=
  ⟨fun _ hi => ext_tri (m.peak.pk.1 hi),m.peak.pk.2⟩

theorem two (h : e ∈ m.scheme.spokes ∪ m.scheme.high) : (occurrences m.clauses e).card ≤ 2 := by
  obtain ⟨I,hi,ei⟩ := support_iff.mp (m.loose_packed h)
  apply le_trans _ (cap_after_owner m.owners_in m.on_owner hi ei)
  apply m.incidence
  intro X hx _ ex
  exact mem_erase.mpr ⟨fun eq => (m.info hx).2.1 (eq.symm ▸ hi),mem_through.mpr ⟨m.scene.sub hx,ex⟩⟩

theorem one (h : b ∈ m.scheme.bases) : (occurrences m.clauses b).card ≤ 1 := by
  obtain ⟨a,L,I,x,d,p,_⟩ := base_iff.mp h
  rcases p.hub.mode with w | w
  · apply le_trans _ (cap_after_page m.owners_in m.on_owner w.page.owner w.page.side
      (m.scene.sub w.page.row) w.page.outside w.page.base)
    apply m.incidence
    intro X hx ge bx
    have ne : X ≠ insert d b := by
      rintro rfl
      rw [w.page.single_contact,card_singleton] at ge
      omega
    exact mem_erase.mpr ⟨ne,mem_erase.mpr ⟨fun eq => (m.info hx).2.1 (eq.symm ▸ p.hub.sp.owner),
      mem_through.mpr ⟨m.scene.sub hx,bx⟩⟩⟩
  apply le_trans _ (show (∅ : Finset (Finset V)).card ≤ 1 by simp)
  apply m.incidence
  intro X hx _ bx
  exact (m.contact_ordinary hx (mem_contact.mpr ⟨bx,p.packed⟩)
    (m.call_tag (mem_inter.mp w.extra.2).2).1).elim

theorem simple (hef : e ≠ f) (hfg : f ≠ g) (hge : g ≠ e)
    (h₁ : ({e,f} : Finset (Finset V)) ∈ m.clauses)
    (h₂ : ({f,g} : Finset (Finset V)) ∈ m.clauses)
    (h₃ : ({g,e} : Finset (Finset V)) ∈ m.clauses) : False := by
  obtain ⟨s,hs,hes,hfs,eq⟩ := m.pair_row h₁
  obtain ⟨t,ht,hft,hgt,eq'⟩ := m.pair_row h₂
  obtain ⟨X,hx,hgx,hex,_⟩ := m.pair_row h₃
  have ne : s ≠ t := by
    rintro rfl
    have mem : e ∈ contact P s := by rw [eq]; simp
    rw [eq',mem_insert,mem_singleton] at mem
    exact mem.elim hef (Ne.symm hge)
  exact no_fan m.scene.frame (m.sub hs) (m.scene.sub ht) ne hfs hft hes hgt hef.symm hfg
    (m.scene.sub hx) hex hgx

end Contract

end Tuza.Overlap
