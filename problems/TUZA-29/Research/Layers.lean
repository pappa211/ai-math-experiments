import Research.Representative

/-! Two sufficient conditions for the actual graph problem, with no rounding assumption hidden. -/
namespace Tuza.Label
open Finset
open scoped Classical
variable {V : Type*} [DecidableEq V]
variable {F C D : Finset (Finset V)}

def Layer (F D : Finset (Finset V)) : Prop :=
  ∃ r, Represents F D r ∧ Set.InjOn r (D : Set (Finset V)) ∧ Packing F (D.image r)

def Layers (F C : Finset (Finset V)) : Prop :=
  ∃ D ⊆ C, Layer F D ∧ Layer F (C \ D)

theorem layer_size (h : Layer F D) : D.card ≤ nu F := by
  obtain ⟨r,_,inj,pack⟩ := h
  rw [← card_image_iff.mpr inj]
  exact packing_card_le pack

theorem layers_suffice (cov : Covers F C) (h : Layers F C) : tau F ≤ 2 * nu F := by
  obtain ⟨D,sub,d,e⟩ := h
  have a := tau_le_card cov
  have b := layer_size d
  have c := layer_size e
  have k := card_le_card sub
  rw [card_sdiff_of_subset sub] at c
  omega

/-- It would even suffice to attain half the label weights in one layer,
separately for each weighting. -/
def LayerPrices (F C : Finset (Finset V)) : Prop :=
  ∀ a : Finset V → ℝ, (∀ c, 0 ≤ a c) →
    ∃ D ⊆ C, Layer F D ∧ (∑ c ∈ C, a c) ≤ 2 * ∑ c ∈ D, a c

theorem layers_price (h : Layers F C) : LayerPrices F C := by
  intro a _
  obtain ⟨D,sub,d,e⟩ := h
  have eq := sum_sdiff (f := a) sub
  rcases le_total (∑ i ∈ D, a i) (∑ i ∈ C \ D, a i) with k|k
  · exact ⟨_,sdiff_subset,e,by linarith⟩
  exact ⟨_,sub,d,by linarith⟩

theorem prices_suffice (cov : Covers F C) (h : LayerPrices F C) : tau F ≤ 2 * nu F := by
  obtain ⟨D,_,d,m⟩ := h (fun _ => 1) (fun _ => zero_le_one)
  have p : C.card ≤ 2 * D.card := by
    simp at m
    exact_mod_cast m
  exact (tau_le_card cov).trans (p.trans (Nat.mul_le_mul_left _ (layer_size d)))

theorem graph_by_layers [Fintype V] (G : SimpleGraph V)
    (h : ∃ C, Covers (triangles G) C ∧ Layers (triangles G) C) :
    tau (triangles G) ≤ 2 * nu (triangles G) :=
  let ⟨_,c,l⟩ := h
  layers_suffice c l

theorem graph_by_prices [Fintype V] (G : SimpleGraph V)
    (h : ∃ C, Covers (triangles G) C ∧ LayerPrices (triangles G) C) :
    tau (triangles G) ≤ 2 * nu (triangles G) :=
  let ⟨_,c,l⟩ := h
  prices_suffice c l

end Tuza.Label
