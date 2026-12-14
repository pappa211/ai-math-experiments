import Overlap.Optimum

/-! Section 3.1, geometry forced by the cap on all graph edges. -/
namespace Tuza.Overlap
open Finset Tuza.Campaign
set_option linter.unusedSectionVars false
universe u
variable {V : Type u} [DecidableEq V]
variable {F P Q : Finset (Finset V)} {s t e f g : Finset V}
variable [Fintype V] {G : SimpleGraph V}
variable {A B C U W Z : Finset V} {x y : V}

def GlobalCap (G : SimpleGraph V) : Prop :=
  ∀ e : Finset V, G.IsNClique 2 e → (through (triangles G) e).card ≤ 3

noncomputable def exposedRows (G : SimpleGraph V) : Finset (Finset V) := by
  classical
  exact (triangles G).filter fun t => ∀ q, G.IsNClique 4 q → ¬ t ⊆ q

@[simp] theorem exposed_iff : t ∈ exposedRows G ↔
    t ∈ triangles G ∧ ∀ q, G.IsNClique 4 q → ¬ t ⊆ q := by
  classical
  exact mem_filter

theorem exposed_frame (p : Packing (exposedRows G) P) (sz : P.card = nu (exposedRows G)) :
    Frame G (exposedRows G) P :=
  ⟨fun _ ht => (exposed_iff.mp ht).1,fun _ ht => (exposed_iff.mp ht).2,p,sz⟩

theorem subset_clique {m n : ℕ} (h : G.IsNClique m A) (hs : s ⊆ A)
    (sz : s.card = n) : G.IsNClique n s :=
  ⟨fun _ hx _ hy hn => h.isClique (hs hx) (hs hy) hn,sz⟩

theorem graph_side {m : ℕ} (h : G.IsNClique m A) (he : e ∈ edges A) : G.IsNClique 2 e :=
  subset_clique h (mem_edges.mp he).1 (mem_edges.mp he).2

noncomputable def tips (G : SimpleGraph V) (e : Finset V) : Finset V := by
  classical
  exact univ.filter fun x => x ∉ e ∧ insert x e ∈ triangles G

@[simp] theorem tip_iff : x ∈ tips G e ↔ x ∉ e ∧ insert x e ∈ triangles G := by
  classical
  simp only [tips,mem_filter,mem_univ,true_and]

theorem GlobalCap.tip_bound (cap : GlobalCap G) (he : G.IsNClique 2 e) :
    (tips G e).card ≤ 3 := by
  have inj : Set.InjOn (fun x => insert x e) (↑(tips G e) : Set V) := by
    intro x hx y _ eq
    change insert x e = insert y e at eq
    have h : x ∈ insert y e := eq ▸ mem_insert_self x e
    exact (mem_insert.mp h).resolve_right (tip_iff.mp hx).1
  have sub : (tips G e).image (fun x => insert x e) ⊆ through (triangles G) e := by
    intro t ht
    obtain ⟨x,hx,rfl⟩ := mem_image.mp ht
    exact mem_through.mpr ⟨(tip_iff.mp hx).2,mem_edges.mpr ⟨subset_insert x e,he.card_eq⟩⟩
  rw [← card_image_of_injOn inj]
  exact (card_le_card sub).trans (cap _ he)

theorem clique_tips {m : ℕ} (h : G.IsNClique m A) (he : e ∈ edges A) :
    A \ e ⊆ tips G e := by
  intro x hx
  obtain ⟨ha,hn⟩ := mem_sdiff.mp hx
  refine tip_iff.mpr ⟨hn,mem_triangles.mpr (subset_clique h (insert_subset ha (mem_edges.mp he).1) ?_)⟩
  rw [card_insert_of_notMem hn,(mem_edges.mp he).2]

theorem four_five (ha : A.card = 4) (hb : B.card = 4) (hne : A ≠ B)
    (hu : (A ∪ B).card ≤ 5) : (A ∪ B).card = 5 := by
  have lt : A ⊂ A ∪ B := ⟨subset_union_left,fun h =>
    hne (eq_of_subset_of_card_le (subset_union_right.trans h) (by omega)).symm⟩
  have := card_lt_card lt
  omega

theorem GlobalCap.shared (cap : GlobalCap G) (ha : G.IsNClique 4 A)
    (hb : G.IsNClique 4 B) (ne : A ≠ B) (he : e ∈ edges A) (hf : e ∈ edges B) :
    (A ∪ B).card = 5 ∧ (A ∩ B).card = 3 := by
  have sub : (A ∪ B) \ e ⊆ tips G e := by
    intro x hx
    obtain ⟨hu,hne⟩ := mem_sdiff.mp hx
    rcases mem_union.mp hu with h | h
    · exact clique_tips ha he (mem_sdiff.mpr ⟨h,hne⟩)
    · exact clique_tips hb hf (mem_sdiff.mpr ⟨h,hne⟩)
  have le := (card_le_card sub).trans (cap.tip_bound (graph_side ha he))
  have eq := card_sdiff_add_card_eq_card ((mem_edges.mp he).1.trans (subset_union_left (s₂ := B)))
  rw [(mem_edges.mp he).2] at eq
  have sz := four_five ha.card_eq hb.card_eq ne (by omega)
  have hi := card_union_add_card_inter A B
  rw [ha.card_eq,hb.card_eq] at hi
  exact ⟨sz,by omega⟩

/-- Once the endpoints and the three tips are present, an incident
clique of any order stays on those five vertices. -/
theorem GlobalCap.saturated (cap : GlobalCap G) {m n l : ℕ}
    (ha : G.IsNClique m A) (hb : G.IsNClique n B) (hu : (A ∪ B).card = 5)
    (ea : e ∈ edges A) (eb : e ∈ edges B) (ht : G.IsNClique l t) (et : e ∈ edges t) :
    t ⊆ A ∪ B := by
  have sub : (A ∪ B) \ e ⊆ tips G e := by
    intro x hx
    obtain ⟨h,hne⟩ := mem_sdiff.mp hx
    rcases mem_union.mp h with h | h
    · exact clique_tips ha ea (mem_sdiff.mpr ⟨h,hne⟩)
    · exact clique_tips hb eb (mem_sdiff.mpr ⟨h,hne⟩)
  have le := cap.tip_bound (graph_side ha ea)
  have eq := card_sdiff_add_card_eq_card ((mem_edges.mp ea).1.trans (subset_union_left (s₂ := B)))
  rw [(mem_edges.mp ea).2,hu] at eq
  have full := eq_of_subset_of_card_le sub (by omega)
  intro x hx
  by_cases he : x ∈ e
  · exact mem_union_left _ ((mem_edges.mp ea).1 he)
  have h := clique_tips ht et (mem_sdiff.mpr ⟨hx,he⟩)
  rw [← full] at h
  exact (mem_sdiff.mp h).1

theorem GlobalCap.five_sealed (cap : GlobalCap G) (hu : G.IsNClique 5 U)
    (he : e ∈ edges U) (ht : t ∈ triangles G) (het : e ∈ edges t) : t ⊆ U := by
  simpa only [union_idempotent] using
    cap.saturated hu hu (by simpa only [union_idempotent] using hu.card_eq)
      he he (mem_triangles.mp ht) het

/-- A second adjacent four-clique makes a five-vertex block closed to
further edge-sharing four-cliques. -/
theorem GlobalCap.sealed (cap : GlobalCap G) (ha : G.IsNClique 4 A)
    (hb : G.IsNClique 4 B) (hu : (A ∪ B).card = 5)
    (hc : G.IsNClique 4 C) (he : e ∈ edges A) (hf : e ∈ edges C) : C ⊆ A ∪ B := by
  by_cases eq : A = C
  · subst C
    exact subset_union_left
  have hab := card_union_add_card_inter A B
  rw [ha.card_eq,hb.card_eq,hu] at hab
  have hac := (cap.shared ha hc eq he hf).2
  have le := card_le_card (union_subset (inter_subset_left (s₂ := B)) (inter_subset_left (s₂ := C)) :
    (A ∩ B) ∪ (A ∩ C) ⊆ A)
  have eq2 := card_union_add_card_inter (A ∩ B) (A ∩ C)
  rw [ha.card_eq] at le
  obtain ⟨f,hf'⟩ := edges_nonempty (s := (A ∩ B) ∩ (A ∩ C)) (by omega)
  have ea := edges_mono (show (A ∩ B) ∩ (A ∩ C) ⊆ A from
    inter_subset_left.trans inter_subset_left) hf'
  have eb := edges_mono (show (A ∩ B) ∩ (A ∩ C) ⊆ B from
    inter_subset_left.trans inter_subset_right) hf'
  have ec := edges_mono (show (A ∩ B) ∩ (A ∩ C) ⊆ C from
    inter_subset_right.trans inter_subset_right) hf'
  exact cap.saturated ha hb hu ea eb hc ec

end Tuza.Overlap
