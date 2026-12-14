import Overlap.ReductionB
import Overlap.SchemeProof

/-! The frozen proposition B, with no premise beyond those in the target. -/
namespace Tuza.Overlap
universe u

theorem theoremB : TheoremB.{u} :=
  theoremB_of_rounding solve_schemes

end Tuza.Overlap
