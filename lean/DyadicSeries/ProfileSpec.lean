module

public import Mathlib

@[expose] public section
noncomputable section
namespace DyadicSeriesClaim

open Real Filter
open scoped Topology

/-- The sum of the dyadic products in MO 94143, at natural exponents. -/
def series (s : ℕ) : ℝ :=
  ∑' k : ℕ, ∏ j ∈ Finset.Icc 1 k, (1 - (1 - (2 : ℝ)⁻¹ ^ j)^s)

/-- Difference from the binary logarithm, used at positive indices. -/
def offset (s : ℕ) := series s - log s / log 2

end DyadicSeriesClaim

namespace MO94143.Dyadic
open Real

/-- The finite product with each defect replaced by its Poisson analogue. -/
def P (x : ℝ) : ℕ → ℝ
  | 0 => 1
  | k+1 => P x k * (1 - exp (-x / 2^(k+1)))

/-- Sum of the exponential products, including the empty product. -/
def B (x : ℝ) := ∑' k, P x k

/-- The discarded term at scale k in the doubling recurrence (2.1). -/
def loss (x : ℝ) (k : ℕ) := exp (-(2^k * x)) * B (2^k * x)

/-- The continuous offset on positive reals in (1.3), periodic under doubling. -/
def F (x : ℝ) := B x - (∑' k, loss x k) - log x / log 2

end MO94143.Dyadic
end
