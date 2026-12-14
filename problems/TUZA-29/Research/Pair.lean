import Research.Base

namespace Tuza.Campaign
open Finset
set_option linter.unusedSectionVars false
variable {V : Type*} [Fintype V] [DecidableEq V]
variable {G H L : SimpleGraph V} {a b x : V} {t : Finset V} {P : Finset (Finset V)}

def marks (a b x : V) : Finset (Finset V) := {{a,x}, {b,x}}

def Blocker (L : SimpleGraph V) (a b x : V) : Prop :=
  a ≠ b ∧ L.Adj a x ∧ L.Adj b x ∧ ¬ L.Adj a b ∧
  Tight L ∧ rank (cut L (marks a b x)) < rank L

def Smallest (L : SimpleGraph V) (a b x : V) : Prop :=
  Blocker L a b x ∧ ∀ K < L, ¬ ∃ u v w, Blocker K u v w

theorem marks_card (ab : a ≠ b) (ax : a ≠ x) :
    (marks a b x).card = 2 := by
  have ne : ({a,x} : Finset V) ≠ {b,x} := by
    intro eq
    have ha : a ∈ ({b,x} : Finset V) := eq ▸ mem_insert_self ..
    simp [ab,ax] at ha
  simp [marks,ne]

theorem triple_edges (ab : a ≠ b) (ax : a ≠ x) (bx : b ≠ x) :
    edges {a,b,x} = {{a,b}} ∪ marks a b x := by
  apply Eq.symm
  apply eq_of_subset_of_card_le
  · apply union_subset
    · exact singleton_subset_iff.mpr (mem_edges.mpr ⟨by simp, by simp [ab]⟩)
    · exact insert_subset (mem_edges.mpr ⟨by simp, by simp [ax]⟩)
        (singleton_subset_iff.mpr (mem_edges.mpr ⟨by simp, by simp [bx]⟩))
  · have size := card_triple_eq_three_iff.mpr ⟨ab,ax,bx⟩
    have miss : ({a,b} : Finset V) ∉ marks a b x := by
      intro h
      have hx : x ∈ ({a,b} : Finset V) := by
        rcases mem_insert.mp h with eq|eq
        · rw [eq]; simp
        · rw [mem_singleton.mp eq]; simp
      simp [Ne.symm ax, Ne.symm bx] at hx
    rw [singleton_union,card_insert_of_notMem miss,marks_card ab ax]
    simp [edges,size]

theorem triple_of_three (ab : G.Adj a b) (ax : G.Adj a x) (bx : G.Adj b x) :
    {a,b,x} ∈ triangles G := by
  refine mem_triangles.mpr ⟨?_,card_triple_eq_three_iff.mpr ⟨ab.ne,ax.ne,bx.ne⟩⟩
  intro u hu v hv ne
  simp only [mem_coe,mem_insert,mem_singleton] at hu hv
  rcases hu with rfl|rfl|rfl <;> rcases hv with rfl|rfl|rfl <;>
    first | exact (ne rfl).elim | assumption | exact ab.symm | exact ax.symm | exact bx.symm

theorem failure_from_any_triangle (bad : Ordinary G)
    (ab : G.Adj a b) (ax : G.Adj a x) (bx : G.Adj b x) :
    Blocker (cut G {{a,b}}) a b x := by
  have miss : x ∉ ({a,b} : Finset V) := by simp [Ne.symm ax.ne, Ne.symm bx.ne]
  refine ⟨ab.ne,⟨ax,fun h => miss ?_⟩,⟨bx,fun h => miss ?_⟩,
    fun h => h.2 (mem_singleton_self _),(tight_after_single bad ab).1,?_⟩
  · rw [← mem_singleton.mp h]; simp
  · rw [← mem_singleton.mp h]; simp
  · rw [cut_add, ←triple_edges ab.ne ax.ne bx.ne, (tight_after_single bad ab).2.1]
    have h := append_one (triple_of_three ab ax bx) Subset.rfl
    omega

theorem marked_minimum (fail : ¬ TuzaBound G) :
    ∃ L < G, ∃ a b x, Smallest L a b x := by
  obtain ⟨H,le,bad⟩ := ordinary_below fail
  have hn : (triangles H).Nonempty := by
    by_contra empty
    have h := bad.1
    simp [rank,cost,not_nonempty_iff_eq_empty.mp empty] at h
  obtain ⟨t,ht⟩ := hn
  obtain ⟨u,v,w,uv,uw,vw,rfl⟩ := card_eq_three.mp (triangles_valid H _ ht)
  have adj := (mem_triangles.mp ht).isClique
  have edge : H.Adj u v := adj (by simp) (by simp) uv
  have h₀ := failure_from_any_triangle bad edge
    (show H.Adj u w from adj (by simp) (by simp) uw)
    (show H.Adj v w from adj (by simp) (by simp) vw)
  obtain ⟨L,sub,⟨a,b,x,h⟩,mn⟩ := minimal_below
    (fun J : SimpleGraph V => ∃ a b x, Blocker J a b x)
    (G := cut H {{u,v}}) ⟨u,v,w,h₀⟩
  exact ⟨L,lt_of_le_of_lt sub (lt_of_lt_of_le (cut_lt edge (mem_singleton_self _)) le),
    a,b,x,h,mn⟩

theorem marked_residual (h : Blocker L a b x) :
    Tight (cut L (marks a b x)) ∧ rank (cut L (marks a b x)) + 1 = rank L := by
  obtain ⟨ab,ax,_,_,⟨tight,hered⟩,drop⟩ := h
  have price := pay L (marks a b x)
  rw [marks_card ab ax.ne] at price
  have bound := hered _ (cut_le L (marks a b x))
  unfold TuzaBound at bound
  exact ⟨⟨by omega,fun _ sub => hered _ (sub.trans (cut_le ..))⟩,by omega⟩

theorem marks_preserved (h : Blocker L a b x) (le : H ≤ L)
    (ax : H.Adj a x) (bx : H.Adj b x) (tight : Tight H)
    (less : rank (cut H (marks a b x)) < rank H) : Blocker H a b x :=
  ⟨h.1,ax,bx,fun e => h.2.2.2.1 (le e),tight,less⟩

theorem marked_descent (h : Smallest L a b x) (le : H < L)
    (ax : H.Adj a x) (bx : H.Adj b x) (tight : Tight H) :
    rank (cut H (marks a b x)) = rank H := by
  have le' := rank_mono (cut_le H (marks a b x))
  exact le_antisymm le' (le_of_not_gt (fun bad =>
    h.2 H le ⟨a,b,x,marks_preserved h.1 le.le ax bx tight bad⟩))

theorem tuza_of_no_smallest
    (no : ∀ (J : SimpleGraph V) (u v w : V), ¬ Smallest J u v w) :
    ∀ G : SimpleGraph V, tau (triangles G) ≤ 2 * nu (triangles G) := by
  intro G
  by_contra fail
  obtain ⟨L,_,a,b,x,h⟩ := marked_minimum (G := G) fail
  exact no L a b x h

end Tuza.Campaign
