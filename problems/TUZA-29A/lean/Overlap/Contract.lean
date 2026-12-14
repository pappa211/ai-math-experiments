import Overlap.DoubleFund
import Overlap.RequestProof
import Overlap.TheoremB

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

structure Contract (G : SimpleGraph V) (P : Finset (Finset V)) where
  peak : Peak G P
  alloc : Finset V → Finset (Finset V)
  hit : ∀ I ∈ allTagged G P, ∃ e ∈ edges I, e ∈ (blocks G).biUnion alloc
  seats : (∑ U ∈ blocks G, (alloc U).card) ≤ (allTagged G P).card
  fixed : Finset V → Finset (Finset V)
  risk : Finset V → Finset (Finset V)
  ask : Finset V → Finset (Finset V)
  n : Finset V → ℕ
  rules : ∀ U ∈ blocks G, Policy G P U (alloc U) (fixed U) (risk U) (ask U) (n U)

theorem contract_exists (p : Peak G P) : Nonempty (Contract G P) := by
  classical
  obtain ⟨a,aw,h,s⟩ := awards p
  have ex : ∀ U, ∃ F R A n, U ∈ blocks G → Policy G P U (a U) F R A n := by
    intro U
    by_cases hu : U ∈ blocks G
    · obtain ⟨F,R,A,n,ok⟩ := funded hu p (aw _ hu)
      exact ⟨F,R,A,n,fun _ => ok⟩
    exact ⟨∅,∅,∅,0,fun h => (hu h).elim⟩
  choose F R A n ok using ex
  exact ⟨⟨p,a,h,s,F,R,A,n,ok⟩⟩

namespace Contract

variable (m : Contract G P)

noncomputable def prepay := (blocks G).biUnion m.fixed
noncomputable def alerts := (blocks G).biUnion (fun U =>
  if blockLevel G P U = 0 then ∅ else m.risk U)
noncomputable def calls := (blocks G).biUnion m.ask
noncomputable def rows := (exposedRows G \ P).filter (fun X => Disjoint (edges X) m.prepay)
noncomputable def danger (X : Finset V) := edges X ∩ m.alerts
noncomputable def demand (I : Finset V) := edges I ∩ m.calls

theorem info (h : X ∈ m.rows) : X ∈ exposedRows G ∧ X ∉ P ∧ Disjoint (edges X) m.prepay :=
  ⟨(mem_sdiff.mp (mem_filter.mp h).1).1,(mem_sdiff.mp (mem_filter.mp h).1).2,(mem_filter.mp h).2⟩

theorem alert_info (h : e ∈ m.alerts) :
    ∃ U ∈ blocks G, e ∈ m.risk U ∧ blockLevel G P U ≠ 0 := by
  obtain ⟨U,hu,he⟩ := mem_biUnion.mp h
  by_cases n : blockLevel G P U = 0
  · simp [n] at he
  exact ⟨U,hu,by simpa [n] using he,n⟩

theorem alarm (h : e ∈ m.alerts) : e ∈ tags G ∧ e ∉ support P := by
  obtain ⟨U,hu,he,_⟩ := m.alert_info h
  obtain ⟨gu,miss⟩ := mem_sdiff.mp ((m.rules U hu).danger he)
  exact ⟨in_tag hu gu,fun ep => miss (mem_inter.mpr ⟨gu,ep⟩)⟩

theorem call (h : e ∈ m.calls) : ∃ U ∈ blocks G, e ∈ m.ask U ∧ Critical G P U e ∧
    e ∉ support (allTagged G P) ∧ ((taken G P U).card = 2 ∨
      ((taken G P U).card = 3 ∧ m.ask U = {e})) := by
  obtain ⟨U,hu,he⟩ := mem_biUnion.mp h
  exact ⟨U,hu,he,(m.rules U hu).requests _ he⟩

theorem call_tag (h : e ∈ m.calls) : e ∈ tags G ∧ e ∈ support P := by
  obtain ⟨U,hu,_,c,_⟩ := m.call h
  exact ⟨in_tag hu (mem_inter.mp c.held).1,(mem_inter.mp c.held).2⟩

theorem demand_le (hi : I ∈ P) : (m.demand I).card ≤ 1 := by
  apply card_le_one_iff.mpr
  intro e f he hf
  obtain ⟨ei,he⟩ := mem_inter.mp he
  obtain ⟨fi,hf⟩ := mem_inter.mp hf
  obtain ⟨_,_,_,c,_⟩ := m.call he
  obtain ⟨_,_,_,b,_⟩ := m.call hf
  exact c.same_tag b m.peak hi ei fi

theorem contact_ordinary (h : X ∈ m.rows) (he : e ∈ contact P X) : e ∉ tags G :=
  plain m.peak.cap m.peak.pk (m.info h).1 (m.info h).2.1 (mem_contact.mp he).1 (mem_contact.mp he).2

theorem danger_tag (X : Finset V) : m.danger X ⊆ tagged G X := by
  intro e he
  obtain ⟨a,b⟩ := mem_inter.mp he
  exact mem_inter.mpr ⟨a,(m.alarm b).1⟩

theorem unique (h : X ∈ m.rows) (h' : Y ∈ m.rows)
    (ex : e ∈ edges X) (ey : e ∈ edges Y) (et : e ∈ tags G) : X = Y := by
  obtain ⟨U,hu,eu⟩ := mem_biUnion.mp et
  exact (block_iff.mp hu).1.unique_contact m.peak.cap (m.info h).1 (m.info h').1 ex ey
    (mem_edges.mp (graph_iff.mp eu).1).1

theorem sub : m.rows ⊆ exposedRows G := fun _ hx => (m.info hx).1

theorem sz : Triangles m.rows := triangles_mono m.sub ext_sz

include m in
theorem ocard (hi : I ∈ P) : (ordinary G I).card + (tagged G I).card = 3 := by
  rw [ordinary,tagged,card_sdiff,inter_comm]
  have h := card_le_card (inter_subset_left (s₁ := edges I) (s₂ := tags G))
  rw [edges_size (ext_sz _ (m.peak.pk.1 hi))] at h ⊢
  omega

end Contract

end Tuza.Overlap
