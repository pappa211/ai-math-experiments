import Tuza.Graph

/-! Resource deletion on actual finite simple graphs. No equality conjecture is assumed. -/
namespace Tuza.Campaign
open Finset
variable {V : Type*} [Fintype V] [DecidableEq V]
set_option linter.unusedSectionVars false
variable {G H : SimpleGraph V} {A B P : Finset (Finset V)} {e t : Finset V} {a b x : V}

noncomputable abbrev rank (G : SimpleGraph V) := nu (triangles G)
noncomputable abbrev cost (G : SimpleGraph V) := tau (triangles G)

def TuzaBound (G : SimpleGraph V) : Prop := cost G ≤ 2 * rank G
def Ordinary (G : SimpleGraph V) : Prop :=
  2 * rank G < cost G ∧ ∀ H < G, TuzaBound H
def Tight (G : SimpleGraph V) : Prop :=
  cost G = 2 * rank G ∧ ∀ H ≤ G, TuzaBound H

def cut (G : SimpleGraph V) (A : Finset (Finset V)) : SimpleGraph V where
  Adj u v := G.Adj u v ∧ ({u,v} : Finset V) ∉ A
  symm := ⟨fun u v h => ⟨h.1.symm, by rw [pair_comm]; exact h.2⟩⟩
  loopless := ⟨fun _ h => G.irrefl h.1⟩

theorem cut_le (G : SimpleGraph V) (A : Finset (Finset V)) : cut G A ≤ G := fun _ _ h => h.1

theorem cut_add (G : SimpleGraph V) (A B : Finset (Finset V)) :
    cut (cut G A) B = cut G (A ∪ B) := by
  ext u v
  simp [cut, and_assoc]

theorem cut_lt (h : G.Adj a b) (he : ({a,b} : Finset V) ∈ A) :
    cut G A < G := by
  apply lt_of_le_of_ne (cut_le ..)
  intro eq
  exact (show (cut G A).Adj a b from by rw [eq]; exact h).2 he

theorem survives_cut : t ∈ triangles (cut G A) ↔ t ∈ triangles G ∧ Disjoint (edges t) A := by
  constructor
  · intro ht
    refine ⟨triangles_mono_graph (cut_le ..) ht, disjoint_left.mpr ?_⟩
    intro f hf ha
    obtain ⟨u,v,ne,rfl⟩ := card_eq_two.mp (mem_edges.mp hf).2
    have sub := (mem_edges.mp hf).1
    exact ((mem_triangles.mp ht).isClique (sub (mem_insert_self ..))
      (sub (mem_insert_of_mem (mem_singleton_self v))) ne).2 ha
  · rintro ⟨ht,disj⟩
    apply mem_triangles.mpr
    refine ⟨?_,triangles_valid _ _ ht⟩
    intro u hu v hv ne
    refine ⟨(mem_triangles.mp ht).isClique hu hv ne,fun bad => disjoint_left.mp disj ?_ bad⟩
    exact mem_edges.mpr ⟨insert_subset hu (singleton_subset_iff.mpr hv),by simp [ne]⟩

theorem pay (G : SimpleGraph V) (A : Finset (Finset V)) :
    cost G ≤ cost (cut G A) + A.card := by
  obtain ⟨C,hC,sz⟩ := exists_min_cover (triangles_valid (cut G A))
  have h : Covers (triangles G) (C ∪ A) := by
    intro u hu
    by_cases d : Disjoint (edges u) A
    · obtain ⟨f,hf,hfu⟩ := hC u (survives_cut.mpr ⟨hu,d⟩)
      exact ⟨f,mem_union_left _ hf,hfu⟩
    obtain ⟨f,hfu,hf⟩ := not_disjoint_iff.mp d
    exact ⟨f,mem_union_right _ hf,hfu⟩
  exact (tau_le_card h).trans ((card_union_le C A).trans (by rw [sz]))

theorem extend (hP : Packing (triangles G) P) (sub : support P ⊆ A) :
    P.card + rank (cut G A) ≤ rank G := by
  have h := nu_union_lower (triangles_valid G) hP (K := triangles (cut G A))
    (fun u hu v hv => disjoint_left.mpr fun f hfu hfv =>
      disjoint_left.mp (survives_cut.mp hv).2 hfv (sub (mem_biUnion.mpr ⟨u,hu,hfu⟩)))
  rw [union_eq_left.mpr (triangles_mono_graph (cut_le G A))] at h
  exact h

theorem append_one (ht : t ∈ triangles G) (sub : edges t ⊆ A) :
    1 + rank (cut G A) ≤ rank G := by
  simpa using extend (packing_singleton ht) (A := A) (by simpa [support] using sub)

theorem rank_mono (le : H ≤ G) : rank H ≤ rank G :=
  nu_mono (triangles_mono_graph le)

theorem tight_after_single (bad : Ordinary G) (h : G.Adj a b) :
    let L := cut G {{a,b}}
    Tight L ∧ rank L = rank G ∧ cost G = 2 * rank G + 1 := by
  have lt := cut_lt h (mem_singleton_self _)
  have good := bad.2 _ lt
  have p := pay G {{a,b}}
  rw [card_singleton] at p
  have r := rank_mono lt.le
  have k := bad.1
  unfold TuzaBound at good
  refine ⟨⟨?_,fun _ hH => bad.2 _ (lt_of_le_of_lt hH lt)⟩,?_,?_⟩ <;> omega

theorem single_avoid (hG : Tight G) (e : Finset V) : rank (cut G {e}) = rank G := by
  have a := hG.1
  have b := hG.2 _ (cut_le G {e})
  unfold TuzaBound at b
  have d := pay G {e}
  rw [card_singleton] at d
  have r := rank_mono (cut_le G {e})
  omega

noncomputable def links (G : SimpleGraph V) : Finset (Finset V) := by
  classical
  exact G.cliqueFinset 2

theorem links_lt (lt : H < G) : (links H).card < (links G).card := by
  classical
  apply card_lt_card
  constructor
  · intro f hf
    exact SimpleGraph.mem_cliqueFinset_iff.mpr ((SimpleGraph.mem_cliqueFinset_iff.mp hf).mono lt.le)
  · intro rev
    apply lt.not_ge
    intro u v huv
    have hu : ({u,v} : Finset V) ∈ links G := by
      apply SimpleGraph.mem_cliqueFinset_iff.mpr
      refine ⟨?_,by simp [huv.ne]⟩
      intro i hi j hj ne
      simp only [mem_coe,mem_insert,mem_singleton] at hi hj
      rcases hi with rfl|rfl <;> rcases hj with rfl|rfl <;> first | exact (ne rfl).elim | exact huv | exact huv.symm
    exact (SimpleGraph.mem_cliqueFinset_iff.mp (rev hu)).isClique
      (mem_insert_self ..) (mem_insert_of_mem (mem_singleton_self v)) huv.ne

theorem minimal_below (p : SimpleGraph V → Prop) (hG : p G) :
    ∃ H ≤ G, p H ∧ ∀ K < H, ¬ p K := by
  classical
  let f (n : ℕ) := ∃ H : SimpleGraph V, H ≤ G ∧ p H ∧ (links H).card = n
  have ex : ∃ n, f n := ⟨_,G,le_rfl,hG,rfl⟩
  obtain ⟨H,h,hp,eq⟩ := Nat.find_spec ex
  refine ⟨H,h,hp,fun K lt pK => ?_⟩
  have low := Nat.find_min' ex (show f (links K).card from ⟨K,lt.le.trans h,pK,rfl⟩)
  have less := links_lt lt
  omega

theorem ordinary_below (fail : ¬ TuzaBound G) : ∃ H ≤ G, Ordinary H := by
  obtain ⟨H,sub,h,small⟩ := minimal_below (fun H => ¬ TuzaBound H) fail
  exact ⟨H,sub,lt_of_not_ge h,fun K hk => Classical.byContradiction (small K hk)⟩

end Tuza.Campaign
