import Overlap.Kinds

/-! Initial clauses are kept whole. No deletion or multiplicity bound on a
free edge is used to obtain either of the occurrence inequalities. -/
namespace Tuza.Overlap
open Finset Tuza.Campaign
set_option linter.unusedSectionVars false
universe u
variable {V : Type u} [DecidableEq V]
variable {F P Q : Finset (Finset V)} {s t e f g : Finset V}
variable [Fintype V] {G : SimpleGraph V}
variable {I J W Z X b c a k : Finset V} {D R M : Finset (Finset V)}
variable {x y z d d' : V}

noncomputable def contact (P : Finset (Finset V)) (t : Finset V) := edges t ∩ support P

noncomputable def obligations (F P : Finset (Finset V)) : Finset (Finset (Finset V)) := by
  classical
  exact ((F \ P).filter fun t => 2 ≤ (contact P t).card ∧ contact P t ⊆ live F P).image (contact P)

noncomputable def schemeOf (F P : Finset (Finset V)) : Scheme (Finset V) where
  spokes := spokeSides F P
  high := bareSides F P
  bases := reserved F P
  triples := (bareOwners F P).image edges
  clauses := obligations F P
  mark := MarkLeg F P

theorem mem_contact : e ∈ contact P t ↔ e ∈ edges t ∧ e ∈ support P := mem_inter

theorem obligation_iff : Q ∈ obligations F P ↔
    ∃ t ∈ F, t ∉ P ∧ 2 ≤ (contact P t).card ∧ contact P t ⊆ live F P ∧ contact P t = Q := by
  classical
  rw [obligations,mem_image]
  constructor
  · rintro ⟨t,ht,rfl⟩
    obtain ⟨h₁,h₂,h₃⟩ := mem_filter.mp ht
    obtain ⟨h₄,h₅⟩ := mem_sdiff.mp h₁
    exact ⟨t,h₄,h₅,h₂,h₃,rfl⟩
  · rintro ⟨t,ht,hn,hs,hl,rfl⟩
    exact ⟨t,mem_filter.mpr ⟨mem_sdiff.mpr ⟨ht,hn⟩,hs,hl⟩,rfl⟩

theorem obligation_arity (h : Frame G F P) (hQ : Q ∈ obligations F P) :
    Q ⊆ live F P ∧ 2 ≤ Q.card ∧ Q.card ≤ 3 := by
  obtain ⟨t,ht,_,hs,hl,rfl⟩ := obligation_iff.mp hQ
  exact ⟨hl,hs,(card_le_card inter_subset_left).trans (edges_size (h.sizes _ ht)).le⟩

theorem binary_of_pair (hi : I ∈ P) (hj : J ∈ P)
    (ha : a ∈ edges I) (hk : k ∈ edges J)
    (hc : ({a,k} : Finset (Finset V)) ∈ obligations F P) : ∃ X, Binary F P I J a k X := by
  obtain ⟨X,hx,hn,hs,_,eq⟩ := obligation_iff.mp hc
  have xa : a ∈ contact P X := by rw [eq]; simp
  have xk : k ∈ contact P X := by rw [eq]; simp
  have ne : a ≠ k := by
    rintro rfl
    rw [eq] at hs
    simp at hs
  refine ⟨X,hi,hj,ha,hk,hx,hn,(mem_contact.mp xa).1,(mem_contact.mp xk).1,ne,?_⟩
  intro e he hp
  have heq := mem_contact.mpr ⟨he,hp⟩
  rw [eq,mem_insert,mem_singleton] at heq
  exact heq

theorem Page.single_contact (p : Page F P I b W) : contact P W = {b} := by
  apply eq_singleton_iff_unique_mem.mpr
  exact ⟨mem_contact.mpr ⟨p.base,p.packed⟩,
    fun e he => p.only _ (mem_contact.mp he).1 (mem_contact.mp he).2⟩

theorem obligation_count (sub : ∀ t ∈ F, t ∉ P → 2 ≤ (contact P t).card → e ∈ edges t → t ∈ R) :
    (occurrences (obligations F P) e).card ≤ R.card := by
  have ss : occurrences (obligations F P) e ⊆ R.image (contact P) := by
    intro q hq
    obtain ⟨hc,he⟩ := mem_filter.mp hq
    obtain ⟨t,ht,hn,hs,_,rfl⟩ := obligation_iff.mp hc
    exact mem_image.mpr ⟨t,sub _ ht hn hs (mem_contact.mp he).1,rfl⟩
  exact (card_le_card ss).trans card_image_le

theorem occurrences_two (h : Frame G F P)
    (cap : ∀ e ∈ support P, (through F e).card ≤ 3) (he : e ∈ support P) :
    (occurrences (obligations F P) e).card ≤ 2 := by
  obtain ⟨I,hi,hei⟩ := support_iff.mp he
  apply le_trans _ (cap_after_owner h.pack cap hi hei)
  apply obligation_count
  intro t ht hn _ het
  exact mem_erase.mpr ⟨by rintro rfl; contradiction,mem_through.mpr ⟨ht,het⟩⟩

theorem occurrences_one (h : Frame G F P)
    (cap : ∀ e ∈ support P, (through F e).card ≤ 3) (hb : b ∈ reserved F P) :
    (occurrences (obligations F P) b).card ≤ 1 := by
  obtain ⟨a,e,I,x,d,_,cert,_⟩ := mem_reserved.mp hb
  obtain ⟨W,p⟩ := cert.data
  apply le_trans _ (cap_after_page h.pack cap p.page.owner p.page.side p.page.row
    p.page.outside p.page.base)
  apply obligation_count
  intro t ht hn hs het
  have nt : t ≠ W := by
    rintro rfl
    rw [p.page.single_contact,card_singleton] at hs
    omega
  exact mem_erase.mpr ⟨nt,mem_erase.mpr ⟨fun eq => hn (eq.symm ▸ p.page.owner),
    mem_through.mpr ⟨ht,het⟩⟩⟩

theorem pair_row (hc : ({a,k} : Finset (Finset V)) ∈ obligations F P) :
    ∃ X ∈ F, a ∈ edges X ∧ k ∈ edges X ∧ contact P X = {a,k} := by
  obtain ⟨X,ht,_,_,_,eq⟩ := obligation_iff.mp hc
  exact ⟨X,ht,(mem_contact.mp (show a ∈ contact P X by rw [eq]; simp)).1,
    (mem_contact.mp (show k ∈ contact P X by rw [eq]; simp)).1,eq⟩

theorem binary_triangle_free (h : Frame G F P)
    (hef : e ≠ f) (hfg : f ≠ g) (hge : g ≠ e)
    (h₁ : ({e,f} : Finset (Finset V)) ∈ obligations F P)
    (h₂ : ({f,g} : Finset (Finset V)) ∈ obligations F P)
    (h₃ : ({g,e} : Finset (Finset V)) ∈ obligations F P) : False := by
  obtain ⟨s,hs,hes,hfs,eq⟩ := pair_row h₁
  obtain ⟨t,ht,hft,hgt,eq'⟩ := pair_row h₂
  obtain ⟨X,hx,hgx,hex,_⟩ := pair_row h₃
  have ne : s ≠ t := by
    rintro rfl
    have mem : e ∈ contact P s := by rw [eq]; simp
    rw [eq',mem_insert,mem_singleton] at mem
    exact mem.elim hef (Ne.symm hge)
  exact no_fan h hs (h.sub ht) ne hfs hft hes hgt hef.symm hfg (h.sub hx) hex hgx

end Tuza.Overlap
