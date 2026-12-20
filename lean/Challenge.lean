module

public import Mathlib

/-!
# Challenge for the paper

Independent statements for comparison. The placeholders specify proof obligations.
See NOTICE for the external statements and contributions.
-/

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

namespace DyadicSeriesClaim
open Real Filter
open MO94143.Dyadic (F B)
open scoped Topology

/-- Convergence and explicit lower bounds for every integer exponent, including negative values. -/
theorem all_integers (s : ℤ) :
    Summable (fun k : ℕ => ∏ j ∈ Finset.Icc 1 k, (1 - (1 - (2 : ℝ)⁻¹ ^ j)^s)) ∧
    (if 0 < s then log s / log 2 + 1/2 else 1 - 4^s.natAbs * sinh s.natAbs) ≤
      ∑' k : ℕ, ∏ j ∈ Finset.Icc 1 k, (1 - (1 - (2 : ℝ)⁻¹ ^ j)^s) := by
  sorry

/-- The best additive constant in the uniform logarithmic lower bound. -/
theorem best :
    IsGreatest {c : ℝ | ∀ s : ℕ, 1 ≤ s → log s / log 2 + c ≤ series s}
      (liminf offset atTop) := by
  sorry

/-- The strict margin of Theorem 1.1 for every positive exponent. -/
theorem improved (s : ℕ) (hs : 1 ≤ s) :
    log s / log 2 + liminf offset atTop + 1 / (10 * (s : ℝ)) < series s := by
  sorry

/-- Certified enclosures for both extrema and nonconvergence. -/
theorem fluctuation :
    ((62949466975834344088 : ℝ) / 10^20 < liminf offset atTop ∧
      liminf offset atTop < (62949466975834344089 : ℝ) / 10^20) ∧
    ((62951249321033706246 : ℝ) / 10^20 < limsup offset atTop ∧
      limsup offset atTop < (62951249321033706247 : ℝ) / 10^20) ∧
    ∀ c : ℝ, ¬ Tendsto offset atTop (𝓝 c) := by
  sorry

/-- Worked example in the question, also the whole catalogue statement. -/
theorem catalogueExample :
    (∀ k : ℕ, ∏ l ∈ Finset.Icc 1 k, (1 - (1 - (2 : ℝ)⁻¹ ^ l) ^ (1 : ℕ)) = ((2 : ℝ)⁻¹) ^ (k * (k + 1) / 2)) ∧
    Summable (fun k : ℕ => ∏ l ∈ Finset.Icc 1 k, (1 - (1 - (2 : ℝ)⁻¹ ^ l) ^ (1 : ℕ))) := by
  sorry

/-- The value of the series at the remaining nonnegative exponent. -/
theorem zero :
    (∑' k : ℕ, ∏ j ∈ Finset.Icc 1 k, (1 - (1 - (2 : ℝ)⁻¹ ^ j)^(0 : ℤ))) = 1 := by
  sorry

/-- The infimum over positive integers is the lower limiting value. -/
theorem infimum :
    sInf (offset '' Set.Ici 1) = liminf offset atTop := by
  sorry

/-- The exponential sum and its continuous offset along dyadic scales. -/
theorem profile (x : ℝ) (hx : 0 < x) :
    ContinuousAt F x ∧ F (2*x) = F x ∧
    Tendsto (fun n : ℕ => B (2^n*x) - n - log x/log 2) atTop (𝓝 (F x)) := by
  sorry

/-- Proposition 3.2, including the upper estimate with constant 26. -/
theorem comparison (s : ℕ) (hs : 1 ≤ s) :
    1 / (10 * (s : ℝ)) < offset s - F s ∧ offset s - F s ≤ 26 / s := by
  sorry

/-- The complete interval of limits of strictly increasing subsequences. -/
theorem limitPoints (c : ℝ) :
    (∃ u : ℕ → ℕ, StrictMono u ∧ Tendsto (fun k => offset (u k)) atTop (𝓝 c)) ↔
      c ∈ Set.Icc (liminf offset atTop) (limsup offset atTop) := by
  sorry

end DyadicSeriesClaim
end
