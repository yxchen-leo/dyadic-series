# Theorem map

[Manuscript](../output/pdf/DyadicSeries.pdf) · [Lean project](../lean/README.md) · [Machine-readable map](../formalization.yaml)

Lean proves all conclusions of Theorem 1.1 for the stated integer domains, including the full interval of subsequential limits. It also proves (2.2) and both inequalities of Proposition 3.2. The example at s = 1 has a separate proof.

The [MathOverflow question](https://mathoverflow.net/questions/94143/useful-lower-bound-on-an-infinite-sum) asks for useful lower bounds for arbitrary integers. The [Left to Solve statement](https://github.com/lefttosolve2/open-math-agents/blob/37f96a4f7249374ead37e516187574b024a998bd/statements/mo-94143.lean#L19) asks for an identity and summability only at $s=1$. The latter is proved separately in `DyadicSeriesClaim.catalogueExample`. It places no constraint on any other exponent. See the [discussion of the discrepancy](https://github.com/lefttosolve2/open-math-agents/issues/162214).

## Independently stated results

[Challenge.lean](../lean/Challenge.lean) imports Mathlib only. [Solution.lean](../lean/Solution.lean) gives the proofs in a separate environment. The [configuration](../lean/comparator.json) compares the types and referenced definitions of these 10 results.

| Statement or proof step | Lean module | Declaration |
| --- | --- | --- |
| Theorem 1.1, all-integer summability and explicit lower bounds, including the initial positive bound in Section 6 | [Solution](../lean/Solution.lean) | `DyadicSeriesClaim.all_integers` |
| Theorem 1.1, the largest uniform constant | [Solution](../lean/Solution.lean) | `DyadicSeriesClaim.best` |
| Theorem 1.1, improvement by the strict inverse-size margin | [Solution](../lean/Solution.lean) | `DyadicSeriesClaim.improved` |
| Theorem 1.1, both numerical enclosures and nonconvergence | [Solution](../lean/Solution.lean) | `DyadicSeriesClaim.fluctuation` |
| Section 1, the identity and summability at s = 1 in the Left to Solve statement | [Solution](../lean/Solution.lean) | `DyadicSeriesClaim.catalogueExample` |
| Theorem 1.1, exact value at zero | [Solution](../lean/Solution.lean) | `DyadicSeriesClaim.zero` |
| Theorem 1.1, infimum of the offset over positive integers | [Solution](../lean/Solution.lean) | `DyadicSeriesClaim.infimum` |
| Section 2, continuity on the positive reals, invariance under doubling and (2.2) | [Solution](../lean/Solution.lean) | `DyadicSeriesClaim.profile` |
| Proposition 3.2, both inequalities with upper constant 26 | [Solution](../lean/Solution.lean) | `DyadicSeriesClaim.comparison` |
| Theorem 1.1, both directions of the assertion about subsequential limits | [Solution](../lean/Solution.lean) | `DyadicSeriesClaim.limitPoints` |

## Further declarations

The [audit](../lean/audit.json) also checks the axioms and replays the dependencies of the following 30 results. They have no separate specification in the comparison file.

| Statement or proof step | Lean module | Declaration |
| --- | --- | --- |
| Section 6, initial logarithmic bound for positive integers | [DyadicSeries.Series](../lean/DyadicSeries/Series.lean) | `MO94143.mo94143` |
| Theorem 1.1, summability and the piecewise integer bound | [DyadicSeries.AllIntegers](../lean/DyadicSeries/AllIntegers.lean) | `MO94143.all_integers` |
| Section 3, negative integer exponents | [DyadicSeries.AllIntegers](../lean/DyadicSeries/AllIntegers.lean) | `MO94143.negative_exponents` |
| Section 3, evaluation at zero | [DyadicSeries.AllIntegers](../lean/DyadicSeries/AllIntegers.lean) | `MO94143.zero_exponent` |
| Section 2, doubling formula | [DyadicSeries.DyadicProfile](../lean/DyadicSeries/DyadicProfile.lean) | `MO94143.Dyadic.doubling` |
| Section 2, continuity of the profile on the phase interval | [DyadicSeries.DyadicProfile](../lean/DyadicSeries/DyadicProfile.lean) | `MO94143.Dyadic.F_cont` |
| Section 3, limit along a prescribed phase | [DyadicSeries.DyadicProfile](../lean/DyadicSeries/DyadicProfile.lean) | `MO94143.Dyadic.subsequence` |
| Theorem 1.1, minimizer, optimality and approach along a subsequence | [DyadicSeries.DyadicProfile](../lean/DyadicSeries/DyadicProfile.lean) | `MO94143.Dyadic.best_constant` |
| Proposition 3.2, strict lower margin against the profile | [DyadicSeries.DyadicProfile](../lean/DyadicSeries/DyadicProfile.lean) | `MO94143.Dyadic.margin` |
| Theorem 1.1, criterion for a uniform additive bound | [DyadicSeries.DyadicProfile](../lean/DyadicSeries/DyadicProfile.lean) | `MO94143.Dyadic.uniform_bound_iff` |
| Theorem 1.1, minimum as the limit inferior | [DyadicSeries.DyadicProfile](../lean/DyadicSeries/DyadicProfile.lean) | `MO94143.Dyadic.liminf_formula` |
| Theorem 1.1, maximum as the limit superior | [DyadicSeries.DyadicProfile](../lean/DyadicSeries/DyadicProfile.lean) | `MO94143.Dyadic.limsup_formula` |
| Theorem 1.1, separated phase values | [DyadicSeries.DyadicProfile](../lean/DyadicSeries/DyadicProfile.lean) | `MO94143.Dyadic.oscillation` |
| Theorem 1.1, the offset has no limit | [DyadicSeries.DyadicProfile](../lean/DyadicSeries/DyadicProfile.lean) | `MO94143.Dyadic.no_limit` |
| Sections 5 and 6, range of the profile by a separate formal calculation | [DyadicSeries.ProfileDigits](../lean/DyadicSeries/ProfileDigits.lean) | `MO94143.Dyadic.Bounds.range_bound` |
| Theorem 1.1, lower limiting value to 20 places | [DyadicSeries.ProfileDigits](../lean/DyadicSeries/ProfileDigits.lean) | `MO94143.Dyadic.Bounds.liminf_digits` |
| Theorem 1.1, upper limiting value to 20 places | [DyadicSeries.ProfileDigits](../lean/DyadicSeries/ProfileDigits.lean) | `MO94143.Dyadic.Bounds.limsup_digits` |
| Theorem 1.1, numerical consequence of the margin | [DyadicSeries.ProfileDigits](../lean/DyadicSeries/ProfileDigits.lean) | `MO94143.Dyadic.Bounds.sharpened` |
| Section 2, convergence of the series defining B | [DyadicSeries.DyadicProfile](../lean/DyadicSeries/DyadicProfile.lean) | `MO94143.Dyadic.P_sum` |
| Section 2, bounds on B | [DyadicSeries.DyadicProfile](../lean/DyadicSeries/DyadicProfile.lean) | `MO94143.Dyadic.B_bounds` |
| Section 2, continuity of B at every positive argument | [DyadicSeries.Refinements](../lean/DyadicSeries/Refinements.lean) | `MO94143.Dyadic.B_continuousAt` |
| Section 6, positivity and the bound R(x) ≤ 8/x | [DyadicSeries.DyadicProfile](../lean/DyadicSeries/DyadicProfile.lean) | `MO94143.Dyadic.loss_bounds` |
| Section 2, doubling law for F | [DyadicSeries.DyadicProfile](../lean/DyadicSeries/DyadicProfile.lean) | `MO94143.Dyadic.periodic` |
| Section 2, continuity of F at every positive argument | [DyadicSeries.Refinements](../lean/DyadicSeries/Refinements.lean) | `MO94143.Dyadic.F_continuousAt` |
| Equation (2.2), limiting formula for F | [DyadicSeries.Refinements](../lean/DyadicSeries/Refinements.lean) | `MO94143.Dyadic.doubling_limit` |
| Section 6, S(s) − B(s) ≤ 18/s | [DyadicSeries.Refinements](../lean/DyadicSeries/Refinements.lean) | `MO94143.Dyadic.difference_bound` |
| Proposition 3.2, comparison with the continuous function F | [DyadicSeries.Refinements](../lean/DyadicSeries/Refinements.lean) | `MO94143.Dyadic.profile_gap` |
| Theorem 1.1, range of subsequential limits | [DyadicSeries.Refinements](../lean/DyadicSeries/Refinements.lean) | `MO94143.Dyadic.cluster_interval` |
| Theorem 1.1, the infimum equals the limit inferior | [DyadicSeries.Refinements](../lean/DyadicSeries/Refinements.lean) | `MO94143.Dyadic.infimum_formula` |
| Section 1, product formula and convergence for the worked example | [DyadicSeries.Refinements](../lean/DyadicSeries/Refinements.lean) | `MO94143.Dyadic.unit_example` |

## Arguments outside the formal proof

| Passage | Evidence and limits |
| --- | --- |
| Section 2, counting model and (2.3) | The Poisson interpretation and the bilateral formula using Q are analytic arguments. Lean works with the doubling identity (2.1). |
| Section 3, (3.1), (3.2) and Lemma 3.1 | The all-scale integral estimate, logarithmic expansion and factor replacement identity are paper arguments. Lean proves Proposition 3.2 by a recurrence and the telescoping estimate in Section 6. |
| Theorem 1.2 | The expansion with a positive continuous G invariant under doubling and the uniform remainder 640/s² have an analytic proof in Section 4. The 17 finite examples only test selected inputs. |
| Corollary 4.1 and the table in Section 4 | The distinct limits use Theorem 1.2 and outward-rounded rational bounds on G(1) and G(3/2). The six table rows illustrate the convergence. |
| Lemma 5.1 and the Hermite calculation in Section 5 | The derivative and truncation bounds are in the paper. Python checks 173 intervals by integer arithmetic. Lean proves (1.2) independently on 131 intervals, with its own pair of rational witnesses. |

[Computation notes](../computations/README.md)

[Verification record](../verification/README.md) · [Reproduction guide](reproducibility.md)
