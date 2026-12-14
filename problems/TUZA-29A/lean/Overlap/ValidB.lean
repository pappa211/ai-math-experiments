import Overlap.Clauses

/-! Discharge every graph hypothesis of the abstract selection problem. -/
namespace Tuza.Overlap
open Finset Tuza.Campaign
set_option linter.unusedSectionVars false
universe u
variable {V : Type u} [DecidableEq V]
variable {F P Q : Finset (Finset V)} {s t e f g : Finset V}
variable [Fintype V] {G : SimpleGraph V}
variable {I J W Z X b c a k : Finset V} {D R M : Finset (Finset V)}
variable {x y z d d' : V}

theorem MarkLeg.spoke (p : MarkLeg F P b a e) : a ∈ spokeSides F P := by
  obtain ⟨I,_,_,_,l,_⟩ := p
  obtain ⟨W,r⟩ := l.data
  exact mem_spoke.mpr ⟨I,b,W,r.page,r.spoke,r.different⟩

theorem MarkLeg.unique (p : MarkLeg F P b a e) (q : MarkLeg F P b k f) (h : Frame G F P) :
    a = k ∧ e = f := by
  obtain ⟨I,x,d,m,u,rfl⟩ := p
  obtain ⟨J,y,d',m',v,rfl⟩ := q
  obtain ⟨_,r⟩ := u.data
  obtain ⟨_,r'⟩ := v.data
  have eq := same_owner h.pack.2 r.page.owner r'.page.owner r.page.side r'.page.side
  subst J
  have ek := (m.one_spoke m' h).2
  subst k
  obtain ⟨rfl,rfl⟩ := u.intrinsic v h
  exact ⟨rfl,rfl⟩

theorem MarkLeg.injective (p : MarkLeg F P b a e) (q : MarkLeg F P c a f) (h : Frame G F P) :
    b = c := by
  obtain ⟨I,_,_,_,u,_⟩ := p
  obtain ⟨J,_,_,_,v,_⟩ := q
  obtain ⟨_,r⟩ := u.data
  obtain ⟨_,r'⟩ := v.data
  have eq := same_owner h.pack.2 r.page.owner r'.page.owner r.spoke r'.spoke
  subst J
  exact r.page.base_eq h r'.page

theorem MarkLeg.propagate (p : MarkLeg F P b a e) (h : Frame G F P)
    (hk : k ∈ spokeSides F P) (hc : ({b,k} : Finset (Finset V)) ∈ obligations F P) :
    ∃ c, MarkLeg F P c k e := by
  obtain ⟨I,x,d,m,u,rfl⟩ := p
  obtain ⟨W,w⟩ := u.data
  obtain ⟨J,c,Z,q,hk,nk⟩ := mem_spoke.mp hk
  obtain ⟨X,r⟩ := binary_of_pair w.page.owner q.owner w.page.side hk hc
  exact ⟨c,J,x,d,m.step r q nk,u.propagate h r q nk,rfl⟩

theorem seed_marks (h : Frame G F P) (ha : a ∈ spokeSides F P) (hk : k ∈ spokeSides F P)
    (hc : ({a,k} : Finset (Finset V)) ∈ obligations F P) :
    ∃ b c d, MarkLeg F P b a d ∧ MarkLeg F P c k d := by
  obtain ⟨I,b,W,p,ha,na⟩ := mem_spoke.mp ha
  obtain ⟨J,c,Z,q,hk,nk⟩ := mem_spoke.mp hk
  obtain ⟨X,r⟩ := binary_of_pair p.owner q.owner ha hk hc
  obtain ⟨x,d,m,m'⟩ := r.seed_group h p q na nk
  exact ⟨b,c,{x,d},⟨I,x,d,.seed r p q na nk,m,rfl⟩,⟨J,x,d,.seed r.swap q p nk na,m',rfl⟩⟩

theorem no_two_reserved (h : Frame G F P) (hb : b ∈ reserved F P) (hc : c ∈ reserved F P)
    (pair : ({b,c} : Finset (Finset V)) ∈ obligations F P) : False := by
  obtain ⟨_,_,_,_,_,m,u,_⟩ := mem_reserved.mp hb
  obtain ⟨_,_,_,_,_,m',v,_⟩ := mem_reserved.mp hc
  obtain ⟨_,w⟩ := u.data
  obtain ⟨_,z⟩ := v.data
  obtain ⟨X,r⟩ := binary_of_pair w.page.owner z.page.owner w.page.side z.page.side pair
  exact m.no_binary_bases m' h r

theorem scheme_valid (h : Frame G F P) (cap : ∀ e ∈ support P, (through F e).card ≤ 3) :
    (schemeOf F P).Valid := by
  refine ⟨sides_separate h,?_,?_,fun _ hc => obligation_arity h hc,?_,
    fun _ hb => occurrences_one h cap hb,fun _ _ _ h₁ h₂ h₃ c d =>
      binary_triangle_free h h₁ h₂ h₃ c d,
    fun _ => mem_reserved,fun _ _ _ hp => MarkLeg.spoke hp,
    fun _ _ _ _ _ hp hq => MarkLeg.unique hp hq h,
    fun _ _ _ _ _ hp hq => MarkLeg.injective hp hq h,
    fun _ ha _ hk => seed_marks h ha hk,
    fun _ _ _ hp _ hk => MarkLeg.propagate hp h hk,fun _ hb _ hc => no_two_reserved h hb hc⟩
  · intro T ht
    obtain ⟨I,hi,rfl⟩ := mem_image.mp ht
    exact ⟨fun e he => support_iff.mpr ⟨I,hi,he⟩,
      edges_size (h.sizes _ (h.pack.1 (mem_bare.mp hi).1))⟩
  · intro T ht U hu ne
    obtain ⟨I,hi,rfl⟩ := mem_image.mp ht
    obtain ⟨J,hj,rfl⟩ := mem_image.mp hu
    exact h.pack.2 _ (mem_bare.mp hi).1 _ (mem_bare.mp hj).1 (fun eq => ne (congrArg edges eq))
  · intro e he
    exact occurrences_two h cap (live_packed (mem_union_left (reserved F P) he))

end Tuza.Overlap
