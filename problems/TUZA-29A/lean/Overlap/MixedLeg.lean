import Overlap.Virtual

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

variable {m}

theorem mixed_leg (s : m.Sp I b a) (t : m.Sp J c k) (r : Binary m.rows P I J a k X)
    (h : m.Extra I b) (w : Page m.rows P J c W) :
    ∃ x d, m.Virtual I b a x d ∧ x ∈ c ∧ x ∈ k ∧ d ∈ W ∧ d ∉ J ∧
      ({x,d} : Finset V) ∈ edges W := by
  obtain ⟨U,hu,bu,crit,_⟩ := s.source h
  obtain ⟨three,only⟩ := mixed_three s t r w hu bu
  let v := Classical.choose crit.star
  have star : OnStar U v ((taken G P U).erase b) := Classical.choose_spec crit.star
  obtain ⟨f,fw,fu,miss,free⟩ := force_tag s t r w hu bu star
  have vs : (U.erase v).card = 3 := by rw [card_erase_of_mem star.1,crit.single.1.card_eq]
  have no : v ∉ b := by
    intro vb
    apply single_bad hu crit.single.1 crit.zero
    refine Or.inr ⟨v,?_⟩
    intro e he
    by_cases same : e = b
    · rwa [same]
    exact star.2 _ (mem_erase.mpr ⟨same,he⟩) (held_sub he)
  have bf : b ∈ edges (U.erase v) := mem_edges.mpr ⟨fun _ he =>
    mem_erase.mpr ⟨fun eq => no (eq ▸ he),side_points (held_sub crit.held) he⟩,(mem_edges.mp s.base).2⟩
  have ff : f ∈ edges (U.erase v) := mem_edges.mpr ⟨fun _ he =>
    mem_erase.mpr ⟨fun eq => miss (eq ▸ he),side_points (graph_iff.mp fu).1 he⟩,(mem_edges.mp fw).2⟩
  obtain ⟨x,xb,xf⟩ := side_meets vs bf ff
  obtain ⟨d,df,ne,fd⟩ := side_other ff xf
  have db : d ∉ b := by
    intro mem
    have eq := eq_of_subset_of_card_le (insert_subset xb (singleton_subset_iff.mpr mem))
      (by rw [card_pair ne,(mem_edges.mp s.base).2])
    exact free (support_iff.mpr ⟨I,r.left,(fd.trans eq).symm ▸ s.base⟩)
  have di : d ∉ I := fun m' => free (support_iff.mpr
    ⟨I,r.left,fd.symm ▸ side_pair (side_points s.base xb) m' ne⟩)
  have xi := side_points s.base xb
  obtain ⟨y,ya,yk⟩ := side_meets (m.sz _ r.row) r.xa r.xd
  have yi := side_points r.first ya
  have yj := side_points r.second yk
  have xw := side_points fw xf
  have xj := w.no_tip_in_ownerA m.scene r.left yj yi xw xi
  have eq := owners_point m.peak.pk.2 r.left r.right (r.owners_neA m.scene) xi xj yi yj
  subst y
  have xc : x ∈ c := by
    rw [← shared_side (ext_sz _ (m.peak.pk.1 r.right)) (m.sz _ w.row)
      (fun eq => w.outside (eq ▸ r.right)) w.side w.base]
    exact mem_inter.mpr ⟨xj,xw⟩
  have dj : d ∉ J := fun mem => free (support_iff.mpr ⟨J,r.right,fd.symm ▸ side_pair xj mem ne⟩)
  have fourth : Fourth G P U b d := ⟨crit,side_points (graph_iff.mp fu).1 df,db,fun e => miss (show Classical.choose crit.star ∈ f from e ▸ df)⟩
  exact ⟨x,d,⟨h,s,xb,ya,di,U,hu,bu,three,only,fourth⟩,xc,yk,side_points fw df,dj,fd ▸ fw⟩

theorem mixed_pair (s : m.Sp I b a) (t : m.Sp J c k) (r : Binary m.rows P I J a k X)
    (h : m.Extra I b) (w : Page m.rows P J c W) :
    ∃ x d, m.Virtual I b a x d ∧ Rooted m.rows P J c k W x d := by
  obtain ⟨x,d,vir,xc,xk,dw,dj,leg⟩ := mixed_leg s t r h w
  refine ⟨x,d,vir,w,t.side,t.diff,xc,xk,dw,dj,?_⟩
  intro Z z
  obtain ⟨y,f,v,_,_,_,_,l⟩ := mixed_leg s t r h z
  have eq := pin s.base s.side s.diff vir.basePoint vir.spokePoint v.basePoint v.spokePoint
  have tip := vir.tip_eq v
  subst y
  subst f
  exact m.unique w.row z.row leg l vir.guide

end Contract

end Tuza.Overlap
