import Overlap.Booking

/-! From local reservations and available internal faces to a single
packing with all the gains. The original exterior maximum is never replaced
in any optimality test. -/
namespace Tuza.Overlap
open Finset Tuza.Campaign
set_option linter.unusedSectionVars false
universe u
variable {V : Type u} [DecidableEq V]
variable {F P Q : Finset (Finset V)} {s t e f g : Finset V}

variable {D₀ R : Finset (Finset V)}
variable {debit : Finset V → Finset (Finset V)} {closing : Finset V → Finset V}
variable {ι : Type*} [DecidableEq ι] {B C : Finset ι}
variable {tags reserve pieces : ι → Finset (Finset V)} {level : ι → ℕ}

/-- Local face choices may be made independently. The forbidden set is the
reservation together with all tags actually reached by a recorded row. -/
def Available (F tag held R : Finset (Finset V)) (n : ℕ) : Prop :=
  ∃ L, Packing F L ∧ L.card = n ∧ support L ⊆ tag ∧
    Disjoint (support L) (held ∪ (tag ∩ support R))

theorem Available.shrink {tag held held' : Finset (Finset V)} {n : ℕ}
    (ok : Available F tag held R n) (sub : held' ⊆ held) : Available F tag held' R n := by
  obtain ⟨L,hp,sz,inside,dis⟩ := ok
  exact ⟨L,hp,sz,inside,Disjoint.mono_right (union_subset_union sub Subset.rfl) dis⟩

structure BlocksReady (F P D₀ R : Finset (Finset V)) (debit : Finset V → Finset (Finset V))
    (B C : Finset ι) (tags reserve : ι → Finset (Finset V)) (level : ι → ℕ) : Prop where
  commitments : C ⊆ B
  gains : C.card = 2 * (D₀.card + R.card)
  separated : ∀ i ∈ B, ∀ j ∈ B, i ≠ j → Disjoint (tags i) (tags j)
  protectedTags : ∀ i ∈ B, ∀ t ∈ P, ∀ e ∈ edges t, e ∈ tags i →
    e ∈ reserve i ∨ t ∈ deleted D₀ R debit
  available : ∀ i ∈ B, Available F (tags i) (reserve i) R (level i + if i ∈ C then 1 else 0)

theorem BlocksReady.internal (a : BlocksReady F P D₀ R debit B C tags reserve level)
    (hf : Triangles F) :
    ∃ L, Packing F L ∧ L.card = (∑ i ∈ B, level i) + 2 * (D₀.card + R.card) ∧
      ∀ s ∈ L, ∀ t ∈ exterior P D₀ R debit, Disjoint (edges s) (edges t) := by
  let pick (i : ι) : Finset (Finset V) :=
    if hi : i ∈ B then Classical.choose (a.available i hi) else ∅
  have good : ∀ i ∈ B, Packing F (pick i) ∧
      (pick i).card = level i + (if i ∈ C then 1 else 0) ∧ support (pick i) ⊆ tags i ∧
      Disjoint (support (pick i)) (reserve i ∪ (tags i ∩ support R)) := by
    intro i hi
    dsimp [pick]
    rw [dif_pos hi]
    exact Classical.choose_spec (a.available i hi)
  obtain ⟨pk,sz⟩ := gather_faces hf (fun i hi => (good i hi).1)
    (fun i hi => (good i hi).2.2.1) a.separated
  refine ⟨_,pk,?_,?_⟩
  · rw [sz,sum_congr rfl (fun i hi => (good i hi).2.1),sum_add_distrib]
    have hfilter : B.filter (fun i => i ∈ C) = C := by
      ext i
      simp only [mem_filter]
      exact ⟨And.right,fun h => ⟨a.commitments h,h⟩⟩
    rw [← sum_filter,hfilter,sum_const,smul_eq_mul,mul_one,a.gains]
  · intro s hs t ht
    obtain ⟨i,hi,hsi⟩ := mem_biUnion.mp hs
    apply disjoint_left.mpr
    intro e hes het
    have ha := support_iff.mpr ⟨s,hsi,hes⟩
    have he := (good i hi).2.2.1 ha
    apply disjoint_left.mp (good i hi).2.2.2 ha
    rcases mem_union.mp ht with hr | hp
    · exact mem_union_right _ (mem_inter.mpr ⟨he,support_iff.mpr ⟨t,hr,het⟩⟩)
    · obtain ⟨htp,hn⟩ := mem_sdiff.mp hp
      exact mem_union_left _ ((a.protectedTags i hi t htp e het he).resolve_right hn)

/-- Lemma 7, the simultaneous witness. Its premises are checkable locally
at records and blocks. There is no premise asserting a global packing gain. -/
theorem simultaneous (hf : Triangles F) (hp : Packing F P) (hr : R ⊆ F)
    (book : Booked P D₀ R debit closing)
    (ready : BlocksReady F P D₀ R debit B C tags reserve level) :
    ∃ L, Packing F L ∧ Packing F (L ∪ exterior P D₀ R debit) ∧
      (L ∪ exterior P D₀ R debit).card = P.card + (∑ i ∈ B, level i) + (D₀.card + R.card) := by
  obtain ⟨p,sz⟩ := book.replace hf hp hr
  obtain ⟨L,q,sz',sep⟩ := ready.internal hf
  have cross := cross_disjoint (triangles_mono q.1 hf) sep
  refine ⟨L,q,⟨union_subset q.1 p.1,(packing_union q p sep).2⟩,?_⟩
  rw [card_union_of_disjoint cross,sz']
  omega

theorem simultaneous_lower (hf : Triangles F) (hp : Packing F P) (hr : R ⊆ F)
    (book : Booked P D₀ R debit closing)
    (ready : BlocksReady F P D₀ R debit B C tags reserve level) :
    P.card + (∑ i ∈ B, level i) + (D₀.card + R.card) ≤ nu F := by
  obtain ⟨_,_,pack,sz⟩ := simultaneous hf hp hr book ready
  rw [← sz]
  exact packing_card_le pack

end Tuza.Overlap
