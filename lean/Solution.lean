module

public import DyadicSeries

/-!
# Solution for the paper

Complete proofs of the statements compared with the separate challenge.
See NOTICE for the external statements and contributions.
-/

@[expose] public section
noncomputable section
namespace DyadicSeriesClaim

open Real Filter
open scoped Topology

def series (s : ℕ) : ℝ :=
  ∑' k : ℕ, ∏ j ∈ Finset.Icc 1 k, (1 - (1 - (2 : ℝ)⁻¹ ^ j)^s)

def offset (s : ℕ) := series s - log s / log 2

theorem all_integers (s : ℤ) :
    Summable (fun k : ℕ => ∏ j ∈ Finset.Icc 1 k, (1 - (1 - (2 : ℝ)⁻¹ ^ j)^s)) ∧
    (if 0 < s then log s / log 2 + 1/2 else 1 - 4^s.natAbs * sinh s.natAbs) ≤
      ∑' k : ℕ, ∏ j ∈ Finset.Icc 1 k, (1 - (1 - (2 : ℝ)⁻¹ ^ j)^s) := by
  exact MO94143.all_integers s

theorem best :
    IsGreatest {c : ℝ | ∀ s : ℕ, 1 ≤ s → log s / log 2 + c ≤ series s}
      (liminf offset atTop) := by
  obtain ⟨x, _, hx, hbest, _⟩ := MO94143.Dyadic.best_constant
  change IsGreatest {c : ℝ | ∀ s : ℕ, 1 ≤ s → log s / log 2 + c ≤ MO94143.series s}
    (liminf MO94143.Dyadic.offset atTop)
  rw [MO94143.Dyadic.liminf_formula.unique hx]
  exact hbest

theorem improved (s : ℕ) (hs : 1 ≤ s) :
    log s / log 2 + liminf offset atTop + 1 / (10 * (s : ℝ)) < series s := by
  exact (MO94143.Dyadic.uniform_bound_iff _).mpr
    (fun x hx => MO94143.Dyadic.liminf_formula.2 ⟨x, hx, rfl⟩) s hs

theorem fluctuation :
    ((62949466975834344088 : ℝ) / 10^20 < liminf offset atTop ∧
      liminf offset atTop < (62949466975834344089 : ℝ) / 10^20) ∧
    ((62951249321033706246 : ℝ) / 10^20 < limsup offset atTop ∧
      limsup offset atTop < (62951249321033706247 : ℝ) / 10^20) ∧
    ∀ c : ℝ, ¬ Tendsto offset atTop (𝓝 c) := by
  exact ⟨MO94143.Dyadic.Bounds.liminf_digits, MO94143.Dyadic.Bounds.limsup_digits,
    MO94143.Dyadic.no_limit⟩

end DyadicSeriesClaim
end
