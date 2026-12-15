# Theorem map

[Manuscript](../output/pdf/DyadicSeries.pdf) · [Lean project](../lean/README.md) · [Machine-readable map](../formalization.yaml)

Summability and a lower bound for all integer parameters. For positive integers the formal proof gives a sharp constant, a strict margin, subsequential limits, nonconvergence and enclosures of width 10⁻²⁰ for the limit inferior and superior.

## Independent targets

[Challenge.lean](../lean/Challenge.lean) specifies 4 obligations. It imports Mathlib only. The corresponding declarations below are the proofs in [Solution.lean](../lean/Solution.lean). The checker compares types and referenced definitions in separate environments. The [configuration](../lean/comparator.json) permits no changes to definitions.

| Paper statement or proof step | Declaration and source |
| --- | --- |
| Theorem 1.1, integer convergence and a lower estimate | [`DyadicSeriesClaim.all_integers`](../lean/Solution.lean#L24) |
| Theorem 1.1, the largest uniform constant | [`DyadicSeriesClaim.best`](../lean/Solution.lean#L30) |
| Theorem 1.1, improvement by the strict inverse-size margin | [`DyadicSeriesClaim.improved`](../lean/Solution.lean#L39) |
| Theorem 1.1, both numerical enclosures and nonconvergence | [`DyadicSeriesClaim.fluctuation`](../lean/Solution.lean#L44) |

## Other audited declarations

Each of these 18 declarations is also checked for its axioms and included in the exported solution. A reference to a section identifies the part of the argument that the declaration supports. It does not imply that all text or calculations in that section have been formalized.

| Paper statement or proof step | Declaration and source |
| --- | --- |
| Section 1, initial logarithmic bound for positive integers | [`MO94143.mo94143`](../lean/DyadicSeries/Series.lean#L275) |
| Theorem 1.1, summability and the piecewise integer bound | [`MO94143.all_integers`](../lean/DyadicSeries/AllIntegers.lean#L133) |
| Section 3, negative integer exponents | [`MO94143.negative_exponents`](../lean/DyadicSeries/AllIntegers.lean#L97) |
| Section 3, evaluation at zero | [`MO94143.zero_exponent`](../lean/DyadicSeries/AllIntegers.lean#L125) |
| Section 2, doubling formula | [`MO94143.Dyadic.doubling`](../lean/DyadicSeries/DyadicProfile.lean#L87) |
| Section 2, continuity of the profile on the phase interval | [`MO94143.Dyadic.F_cont`](../lean/DyadicSeries/DyadicProfile.lean#L155) |
| Section 3, limit along a prescribed phase | [`MO94143.Dyadic.subsequence`](../lean/DyadicSeries/DyadicProfile.lean#L357) |
| Theorem 1.1, minimizer, optimality and approach along a subsequence | [`MO94143.Dyadic.best_constant`](../lean/DyadicSeries/DyadicProfile.lean#L384) |
| Proposition 3.2, strict lower margin against the profile | [`MO94143.Dyadic.margin`](../lean/DyadicSeries/DyadicProfile.lean#L533) |
| Theorem 1.1, criterion for a uniform additive bound | [`MO94143.Dyadic.uniform_bound_iff`](../lean/DyadicSeries/DyadicProfile.lean#L556) |
| Theorem 1.1, minimum as the limit inferior | [`MO94143.Dyadic.liminf_formula`](../lean/DyadicSeries/DyadicProfile.lean#L574) |
| Theorem 1.1, maximum as the limit superior | [`MO94143.Dyadic.limsup_formula`](../lean/DyadicSeries/DyadicProfile.lean#L586) |
| Theorem 1.1, separated phase values | [`MO94143.Dyadic.oscillation`](../lean/DyadicSeries/DyadicProfile.lean#L814) |
| Theorem 1.1, the offset has no limit | [`MO94143.Dyadic.no_limit`](../lean/DyadicSeries/DyadicProfile.lean#L819) |
| Sections 5 and 6, range of the profile by a separate formal calculation | [`MO94143.Dyadic.Bounds.range_bound`](../lean/DyadicSeries/ProfileDigits.lean#L843) |
| Theorem 1.1, lower limiting value to 20 places | [`MO94143.Dyadic.Bounds.liminf_digits`](../lean/DyadicSeries/ProfileDigits.lean#L855) |
| Theorem 1.1, upper limiting value to 20 places | [`MO94143.Dyadic.Bounds.limsup_digits`](../lean/DyadicSeries/ProfileDigits.lean#L863) |
| Theorem 1.1, numerical consequence of the margin | [`MO94143.Dyadic.Bounds.sharpened`](../lean/DyadicSeries/ProfileDigits.lean#L871) |

## Scope and separate calculations

The original benchmark considered s = 1. The project addresses the general MathOverflow question. Lean uses the upper error bound 1032/s. The paper gives 26/s, states the full interval of limit points and analyzes the first correction. The Hermite computation uses a different subdivision from the formal proof.

| Paper material | How to check it |
| --- | --- |
| Theorem 1.1, full interval of limit points | The intermediate value argument combining the profile statements is given in the paper. |
| Proposition 3.2, upper estimate | The paper proves the sharper 26/s bound. |
| Theorem 1.2 and Corollary 4.1 | The first correction, remainder and distinct scaled limits have paper proofs with rational bounds at two phases. |
| Section 5, Hermite interpolation | The separate exact computation and the formal proof use different subdivisions. |

The paper computation covers 173 dyadic subintervals, checks the two witnesses and proves distinct correction values at phases 1 and 3/2. The formal proof performs its own 131-leaf comparison.

See [computation notes](../computations/README.md) and the [verification record](../verification/README.md).
