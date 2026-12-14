import Overlap.OwnerIncidence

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

theorem seed (ha : a ∈ m.scheme.spokes) (hk : k ∈ m.scheme.spokes)
    (pair : ({a,k} : Finset (Finset V)) ∈ m.clauses) :
    ∃ b c L, m.label b a L ∧ m.label c k L ∧ ({b,c} : Finset (Finset V)) ∉ m.clauses := by
  obtain ⟨I,b,s⟩ := m.spoke_iff.mp ha
  obtain ⟨J,c,t⟩ := m.spoke_iff.mp hk
  obtain ⟨X,r⟩ := m.as_binary s t pair
  obtain ⟨x,d,p,q⟩ := partners s t r
  refine ⟨b,c,{x,d},⟨I,x,d,⟨p,J,c,k,X,q,r⟩,rfl⟩,⟨J,x,d,⟨q,I,b,a,X,p,r.swap⟩,rfl⟩,?_⟩
  intro h
  obtain ⟨Y,hy,by',cy,_⟩ := m.pair_row h
  exact distinct_names p q r hy by' cy

theorem short (ha : a ∈ m.scheme.spokes) (hb : b ∈ m.scheme.spokes)
    (hc : c ∈ m.scheme.spokes) (hk : k ∈ m.scheme.spokes)
    (ab : ({a,b} : Finset (Finset V)) ∈ m.clauses)
    (bc : ({b,c} : Finset (Finset V)) ∈ m.clauses)
    (ck : ({c,k} : Finset (Finset V)) ∈ m.clauses) : a = c ∨ b = k ∨ a = k := by
  obtain ⟨I,u,i⟩ := m.spoke_iff.mp ha
  obtain ⟨J,v,j⟩ := m.spoke_iff.mp hb
  obtain ⟨K,w,l⟩ := m.spoke_iff.mp hc
  obtain ⟨T,o,t⟩ := m.spoke_iff.mp hk
  obtain ⟨X,r⟩ := m.as_binary i j ab
  obtain ⟨Y,s⟩ := m.as_binary j l bc
  obtain ⟨Z,h⟩ := m.as_binary l t ck
  obtain ⟨x,d,p,q⟩ := partners i j r
  obtain ⟨y,e,q',g⟩ := partners j l s
  obtain ⟨z,f,g',n⟩ := partners l t h
  have xy := q.root q'
  have de := q.tip q'
  have yz := g.root g'
  have ef := g.tip g'
  subst z
  subst f
  subst y
  subst e
  have si : m.Seed I u a x d := ⟨p,J,v,b,X,q,r⟩
  have sj : m.Seed J v b x d := ⟨q,I,u,a,X,p,r.swap⟩
  have sk : m.Seed K w c x d := ⟨g,T,o,k,Z,n,h⟩
  have st : m.Seed T o k x d := ⟨n,K,w,c,Z,g,h.swap⟩
  exact run_bound si sj sk st r.diff s.diff h.diff

theorem valid : m.scheme.Requests := by
  refine ⟨m.kinds,fun _ h => m.slots h,m.apart,?_,fun _ h => m.two h,fun _ h => m.one h,
    fun _ _ _ u v w h g => m.simple u v w h g,fun _ a _ b _ c _ k => m.short a b c k,
    fun _ => base_iff,?_,fun _ _ _ _ _ h q => label.unique h q,fun _ h _ k => m.seed h k⟩
  · intro C h
    obtain ⟨X,_,le,rfl⟩ := m.clause_iff.mp h
    exact le
  intro b a L h
  obtain ⟨I,x,d,p,_⟩ := h
  exact m.spoke_iff.mpr ⟨I,b,p.hub.sp⟩

theorem selected : ∃ sel paid, m.scheme.ASolution sel paid := solve_requests m.valid

end Contract

end Tuza.Overlap
