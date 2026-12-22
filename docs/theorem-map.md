# Theorem map

[Manuscript](../output/pdf/DyadicSeries.pdf) · [Lean project](../lean/README.md) · [Machine-readable map](../formalization.yaml)

Lean proves both main theorems, the scaled limits and the other numbered results. It verifies the independent count models, the product representation, the moment and replacement estimates, the first correction, the table and two enclosures of the limiting extrema.

The [MathOverflow question](https://mathoverflow.net/questions/94143/useful-lower-bound-on-an-infinite-sum) asks for useful lower bounds for arbitrary integers. The [Left to Solve statement](https://github.com/lefttosolve2/open-math-agents/blob/37f96a4f7249374ead37e516187574b024a998bd/statements/mo-94143.lean#L19) asks for an identity and summability only at $s=1$. The latter is proved separately in `DyadicSeriesClaim.catalogueExample`. It places no constraint on any other exponent. See the [discussion of the discrepancy](https://github.com/lefttosolve2/open-math-agents/issues/162214).

## Independently stated results

[Challenge.lean](../lean/Challenge.lean) imports Mathlib only. [Solution.lean](../lean/Solution.lean) gives the proofs in a separate environment. The [configuration](../lean/comparator.json) compares the types and referenced definitions of these 27 results.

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
| Equation (2.3), the product representation of the periodic profile. | [DyProfile](../lean/DyadicSeries/DyProfile.lean) | `MO94143.Dyadic.Correction.product_profile` |
| Equation (3.1) in the original direction of indexing, including the integral. | [DyComparison](../lean/DyadicSeries/DyComparison.lean) | `MO94143.Dyadic.Correction.grid_bound` |
| All four inequalities of equation (3.2). | [DyComparison](../lean/DyadicSeries/DyComparison.lean) | `MO94143.Dyadic.Correction.logarithm_bounds` |
| Positivity and upper bound for a single change at any admissible scale. | [DyComparison](../lean/DyadicSeries/DyComparison.lean) | `MO94143.Dyadic.Correction.delta_bounds` |
| Lemma 3.1, replacing the exponential factors one at a time. | [DyReplace](../lean/DyadicSeries/DyReplace.lean) | `MO94143.Dyadic.Correction.replacement` |
| Theorem 1.2 with the series formula, continuity, positivity, period and error. | [DyLarge](../lean/DyadicSeries/DyLarge.lean) | `MO94143.Dyadic.Correction.first_correction` |
| The uniform remainder in the first correction with constant 633. | [DyComparison](../lean/DyadicSeries/DyComparison.lean) | `MO94143.Dyadic.Correction.sharper_error` |
| The scaled residual along any positive rounded dyadic ray. | [DyLimits](../lean/DyadicSeries/DyLimits.lean) | `MO94143.Dyadic.Correction.rounded_limit` |
| Corollary 4.1, two distinct limits of the scaled residual. | [DyLimits](../lean/DyadicSeries/DyLimits.lean) | `MO94143.Dyadic.Correction.two_limits` |
| The full sequence of scaled residuals cannot converge. | [DyLimits](../lean/DyadicSeries/DyLimits.lean) | `MO94143.Dyadic.Correction.no_scaled_limit` |
| Section 4, both strict bounds in all six rows. | [DyRows](../lean/DyadicSeries/DyRows.lean) | `MO94143.Dyadic.Correction.table_rows` |
| Lemma 5.1 with explicit slack in both uniform bounds. | [DyFourth](../lean/DyadicSeries/DyFourth.lean) | `MO94143.Dyadic.Correction.truncation_bounds` |
| The strict global decimal bounds from the Hermite subdivision. | [DyCover](../lean/DyadicSeries/DyCover.lean) | `MO94143.Dyadic.Correction.hermite_range` |
| Section 5, both witnesses at the paper's exact dyadic coordinates. | [DyPoints](../lean/DyadicSeries/DyPoints.lean) | `MO94143.Dyadic.Correction.hermite_witnesses` |
| The first two cell counts of one nonempty shared sample are dependent. | [DyDependence](../lean/DyadicSeries/DyDependence.lean) | `MO94143.Dyadic.Correction.shared_sample` |
| Expected first empty index and initial run length for independent Poisson counts. | [DyLaws](../lean/DyadicSeries/DyLaws.lean) | `MO94143.Dyadic.Correction.poisson_model` |
| Expected first empty index for independent binomial counts. | [DyLaws](../lean/DyadicSeries/DyLaws.lean) | `MO94143.Dyadic.Correction.binomial_model` |

## Supporting results

The [audit](../lean/audit.json) records 198 further results. Each has an axiom report and is included in the kernel replay. Only the first table is checked against a separately compiled specification.

| Statement or proof step | Lean module | Declaration |
| --- | --- | --- |
| Section 6, initial logarithmic bound for positive integers | [Series](../lean/DyadicSeries/Series.lean) | `MO94143.mo94143` |
| Theorem 1.1, summability and the piecewise integer bound | [AllIntegers](../lean/DyadicSeries/AllIntegers.lean) | `MO94143.all_integers` |
| Section 3, negative integer exponents | [AllIntegers](../lean/DyadicSeries/AllIntegers.lean) | `MO94143.negative_exponents` |
| Section 3, evaluation at zero | [AllIntegers](../lean/DyadicSeries/AllIntegers.lean) | `MO94143.zero_exponent` |
| Section 2, doubling formula | [DyadicProfile](../lean/DyadicSeries/DyadicProfile.lean) | `MO94143.Dyadic.doubling` |
| Section 2, continuity of the profile on the phase interval | [DyadicProfile](../lean/DyadicSeries/DyadicProfile.lean) | `MO94143.Dyadic.F_cont` |
| Section 3, limit along a prescribed phase | [DyadicProfile](../lean/DyadicSeries/DyadicProfile.lean) | `MO94143.Dyadic.subsequence` |
| Theorem 1.1, minimizer, optimality and approach along a subsequence | [DyadicProfile](../lean/DyadicSeries/DyadicProfile.lean) | `MO94143.Dyadic.best_constant` |
| Proposition 3.2, strict lower margin against the profile | [DyadicProfile](../lean/DyadicSeries/DyadicProfile.lean) | `MO94143.Dyadic.margin` |
| Theorem 1.1, criterion for a uniform additive bound | [DyadicProfile](../lean/DyadicSeries/DyadicProfile.lean) | `MO94143.Dyadic.uniform_bound_iff` |
| Theorem 1.1, minimum as the limit inferior | [DyadicProfile](../lean/DyadicSeries/DyadicProfile.lean) | `MO94143.Dyadic.liminf_formula` |
| Theorem 1.1, maximum as the limit superior | [DyadicProfile](../lean/DyadicSeries/DyadicProfile.lean) | `MO94143.Dyadic.limsup_formula` |
| Theorem 1.1, separated phase values | [DyadicProfile](../lean/DyadicSeries/DyadicProfile.lean) | `MO94143.Dyadic.oscillation` |
| Theorem 1.1, the offset has no limit | [DyadicProfile](../lean/DyadicSeries/DyadicProfile.lean) | `MO94143.Dyadic.no_limit` |
| Sections 5 and 6, range of the profile by a separate formal calculation | [ProfileDigits](../lean/DyadicSeries/ProfileDigits.lean) | `MO94143.Dyadic.Bounds.range_bound` |
| Theorem 1.1, lower limiting value to 20 places | [ProfileDigits](../lean/DyadicSeries/ProfileDigits.lean) | `MO94143.Dyadic.Bounds.liminf_digits` |
| Theorem 1.1, upper limiting value to 20 places | [ProfileDigits](../lean/DyadicSeries/ProfileDigits.lean) | `MO94143.Dyadic.Bounds.limsup_digits` |
| Theorem 1.1, numerical consequence of the margin | [ProfileDigits](../lean/DyadicSeries/ProfileDigits.lean) | `MO94143.Dyadic.Bounds.sharpened` |
| Section 2, convergence of the series defining B | [DyadicProfile](../lean/DyadicSeries/DyadicProfile.lean) | `MO94143.Dyadic.P_sum` |
| Section 2, bounds on B | [DyadicProfile](../lean/DyadicSeries/DyadicProfile.lean) | `MO94143.Dyadic.B_bounds` |
| Section 2, continuity of B at every positive argument | [Refinements](../lean/DyadicSeries/Refinements.lean) | `MO94143.Dyadic.B_continuousAt` |
| Section 6, positivity and the bound R(x) ≤ 8/x | [DyadicProfile](../lean/DyadicSeries/DyadicProfile.lean) | `MO94143.Dyadic.loss_bounds` |
| Section 2, doubling law for F | [DyadicProfile](../lean/DyadicSeries/DyadicProfile.lean) | `MO94143.Dyadic.periodic` |
| Section 2, continuity of F at every positive argument | [Refinements](../lean/DyadicSeries/Refinements.lean) | `MO94143.Dyadic.F_continuousAt` |
| Equation (2.2), limiting formula for F | [Refinements](../lean/DyadicSeries/Refinements.lean) | `MO94143.Dyadic.doubling_limit` |
| Section 6, S(s) − B(s) ≤ 18/s | [Refinements](../lean/DyadicSeries/Refinements.lean) | `MO94143.Dyadic.difference_bound` |
| Proposition 3.2, comparison with the continuous function F | [Refinements](../lean/DyadicSeries/Refinements.lean) | `MO94143.Dyadic.profile_gap` |
| Theorem 1.1, range of subsequential limits | [Refinements](../lean/DyadicSeries/Refinements.lean) | `MO94143.Dyadic.cluster_interval` |
| Theorem 1.1, the infimum equals the limit inferior | [Refinements](../lean/DyadicSeries/Refinements.lean) | `MO94143.Dyadic.infimum_formula` |
| Section 1, product formula and convergence for the worked example | [Refinements](../lean/DyadicSeries/Refinements.lean) | `MO94143.Dyadic.unit_example` |
| Positivity on the bilateral grid. | [DyMoment](../lean/DyadicSeries/DyMoment.lean) | `MO94143.Dyadic.Correction.grid_pos` |
| Grid at nonnegative integer exponents. | [DyMoment](../lean/DyadicSeries/DyMoment.lean) | `MO94143.Dyadic.Correction.grid_up` |
| Grid at strictly negative integer exponents. | [DyMoment](../lean/DyadicSeries/DyMoment.lean) | `MO94143.Dyadic.Correction.grid_down` |
| Moving to the next scale doubles the argument. | [DyMoment](../lean/DyadicSeries/DyMoment.lean) | `MO94143.Dyadic.Correction.grid_step` |
| Disjointness of adjacent-scale integration bands. | [DyMoment](../lean/DyadicSeries/DyMoment.lean) | `MO94143.Dyadic.Correction.band_disjoint` |
| Exact gamma integral of the moment density. | [DyMoment](../lean/DyadicSeries/DyMoment.lean) | `MO94143.Dyadic.Correction.kernel_integral` |
| Lower bound on the integral over a single band. | [DyMoment](../lean/DyadicSeries/DyMoment.lean) | `MO94143.Dyadic.Correction.band_lower` |
| A common bound for every finite moment sum. | [DyMoment](../lean/DyadicSeries/DyMoment.lean) | `MO94143.Dyadic.Correction.moment_finite` |
| Section 3, equation (3.1) on the entire dyadic grid. | [DyMoment](../lean/DyadicSeries/DyMoment.lean) | `MO94143.Dyadic.Correction.moment_grid` |
| Positivity at growing scales. | [DyMoment](../lean/DyadicSeries/DyMoment.lean) | `MO94143.Dyadic.Correction.grow_pos` |
| Positivity at shrinking scales. | [DyMoment](../lean/DyadicSeries/DyMoment.lean) | `MO94143.Dyadic.Correction.shrink_pos` |
| Strict positivity of a power times the exponential. | [DyMoment](../lean/DyadicSeries/DyMoment.lean) | `MO94143.Dyadic.Correction.moment_pos` |
| Restriction of the moment bound to an injective subsequence. | [DyMoment](../lean/DyadicSeries/DyMoment.lean) | `MO94143.Dyadic.Correction.moment_along` |
| Moment bound at growing scales. | [DyMoment](../lean/DyadicSeries/DyMoment.lean) | `MO94143.Dyadic.Correction.moment_grow` |
| Moment bound at shrinking scales. | [DyMoment](../lean/DyadicSeries/DyMoment.lean) | `MO94143.Dyadic.Correction.moment_shrink` |
| Splitting a bilateral sum into the two directions. | [DyMoment](../lean/DyadicSeries/DyMoment.lean) | `MO94143.Dyadic.Correction.split_grid` |
| Geometric pointwise estimate for the dyadic exponential. | [DyProduct](../lean/DyadicSeries/DyProduct.lean) | `MO94143.Dyadic.Correction.dyadic_exp_bound` |
| Summing the exponential majorant. | [DyProduct](../lean/DyadicSeries/DyProduct.lean) | `MO94143.Dyadic.Correction.dyadic_exp` |
| Existence of the infinite product Q. | [DyProduct](../lean/DyadicSeries/DyProduct.lean) | `MO94143.Dyadic.Correction.Q_converges` |
| Strict positivity of Q. | [DyProduct](../lean/DyadicSeries/DyProduct.lean) | `MO94143.Dyadic.Correction.Q_positive` |
| Upper bound of one for Q. | [DyProduct](../lean/DyadicSeries/DyProduct.lean) | `MO94143.Dyadic.Correction.Q_le_one` |
| Removing the first factor of Q. | [DyProduct](../lean/DyadicSeries/DyProduct.lean) | `MO94143.Dyadic.Correction.Q_double` |
| Q is bounded by its argument. | [DyProduct](../lean/DyadicSeries/DyProduct.lean) | `MO94143.Dyadic.Correction.Q_le_arg` |
| Bounding the deficit of Q by the missing exponentials. | [DyProduct](../lean/DyadicSeries/DyProduct.lean) | `MO94143.Dyadic.Correction.Q_tail` |
| An inverse bound on the deficit of Q. | [DyProduct](../lean/DyadicSeries/DyProduct.lean) | `MO94143.Dyadic.Correction.Q_error` |
| Continuity of Q on positive compact intervals. | [DyProduct](../lean/DyadicSeries/DyProduct.lean) | `MO94143.Dyadic.Correction.Q_continuous` |
| Continuity of Q at any positive argument. | [DyProduct](../lean/DyadicSeries/DyProduct.lean) | `MO94143.Dyadic.Correction.Q_at` |
| Cubic remainder bound for the logarithm in equation (3.2). | [DySingle](../lean/DyadicSeries/DySingle.lean) | `MO94143.Dyadic.Correction.log_cubic` |
| A quadratic estimate for the exponential remainder. | [DySingle](../lean/DyadicSeries/DySingle.lean) | `MO94143.Dyadic.Correction.exp_remainder` |
| Bounds on the excess beyond the linear term of the logarithm. | [DySingle](../lean/DyadicSeries/DySingle.lean) | `MO94143.Dyadic.Correction.excess_bounds` |
| Exponential representation of the difference in one factor. | [DySingle](../lean/DyadicSeries/DySingle.lean) | `MO94143.Dyadic.Correction.delta_exp` |
| The single-factor estimate used in Theorem 1.2. | [DySingle](../lean/DyadicSeries/DySingle.lean) | `MO94143.Dyadic.Correction.single_approximation` |
| Positivity of each summand of G. | [DyCoefficient](../lean/DyadicSeries/DyCoefficient.lean) | `MO94143.Dyadic.Correction.basis_pos` |
| Moment majorant for the summands of G. | [DyCoefficient](../lean/DyadicSeries/DyCoefficient.lean) | `MO94143.Dyadic.Correction.basis_bound` |
| Summability of the defining bilateral series for G. | [DyCoefficient](../lean/DyadicSeries/DyCoefficient.lean) | `MO94143.Dyadic.Correction.G_summable` |
| Strict positivity of the correction G. | [DyCoefficient](../lean/DyadicSeries/DyCoefficient.lean) | `MO94143.Dyadic.Correction.G_pos` |
| Invariance of G under doubling. | [DyCoefficient](../lean/DyadicSeries/DyCoefficient.lean) | `MO94143.Dyadic.Correction.G_periodic` |
| Invariance of G under repeated doubling. | [DyCoefficient](../lean/DyadicSeries/DyCoefficient.lean) | `MO94143.Dyadic.Correction.G_doubling` |
| Section 1, equation (1.4) for the correction. | [DyCoefficient](../lean/DyadicSeries/DyCoefficient.lean) | `MO94143.Dyadic.Correction.G_formula` |
| Splitting G at the initial scale. | [DyCoefficient](../lean/DyadicSeries/DyCoefficient.lean) | `MO94143.Dyadic.Correction.G_split` |
| Continuity of one summand of G. | [DyCoefficient](../lean/DyadicSeries/DyCoefficient.lean) | `MO94143.Dyadic.Correction.basis_at` |
| A local summable majorant for G. | [DyCoefficient](../lean/DyadicSeries/DyCoefficient.lean) | `MO94143.Dyadic.Correction.basis_local` |
| Continuity of the correction on the positive ray. | [DyCoefficient](../lean/DyadicSeries/DyCoefficient.lean) | `MO94143.Dyadic.Correction.G_continuous` |
| A shrinking scale is at most half the argument. | [DyReplace](../lean/DyadicSeries/DyReplace.lean) | `MO94143.Dyadic.Correction.shrink_le` |
| Ratio of a shrinking scale to the original argument. | [DyReplace](../lean/DyadicSeries/DyReplace.lean) | `MO94143.Dyadic.Correction.shrink_ratio` |
| One factor at the successive integer positions. | [DyReplace](../lean/DyadicSeries/DyReplace.lean) | `MO94143.Dyadic.Correction.delta_step` |
| Uniform expansion at one dyadic position. | [DyReplace](../lean/DyadicSeries/DyReplace.lean) | `MO94143.Dyadic.Correction.single_step` |
| The effect of changing one factor is bounded. | [DyReplace](../lean/DyadicSeries/DyReplace.lean) | `MO94143.Dyadic.Correction.effect_bounds` |
| Summability of the individual changes. | [DyReplace](../lean/DyadicSeries/DyReplace.lean) | `MO94143.Dyadic.Correction.effect_sum` |
| Telescoping one change against the remaining tail. | [DyReplace](../lean/DyadicSeries/DyReplace.lean) | `MO94143.Dyadic.Correction.residual_step` |
| The terminal residual tends to zero. | [DyReplace](../lean/DyadicSeries/DyReplace.lean) | `MO94143.Dyadic.Correction.residual_limit` |
| Relation between the truncated product and Q. | [DyPrefix](../lean/DyadicSeries/DyPrefix.lean) | `MO94143.Dyadic.Correction.Q_prefix` |
| One step of the prefix comparison. | [DyPrefix](../lean/DyadicSeries/DyPrefix.lean) | `MO94143.Dyadic.Correction.prefix_step` |
| Cumulative bound on changes before a given factor. | [DyPrefix](../lean/DyadicSeries/DyPrefix.lean) | `MO94143.Dyadic.Correction.prefix_error` |
| Error in replacing the preceding product by Q. | [DyPrefix](../lean/DyadicSeries/DyPrefix.lean) | `MO94143.Dyadic.Correction.product_error` |
| Sum of the power moment error estimates. | [DySmall](../lean/DyadicSeries/DySmall.lean) | `MO94143.Dyadic.Correction.cost_sum` |
| Algebraic decomposition of the error for one product. | [DySmall](../lean/DyadicSeries/DySmall.lean) | `MO94143.Dyadic.Correction.error_algebra` |
| Error bound at a single shrinking scale. | [DySmall](../lean/DyadicSeries/DySmall.lean) | `MO94143.Dyadic.Correction.error_one` |
| The combined error from the small scales. | [DySmall](../lean/DyadicSeries/DySmall.lean) | `MO94143.Dyadic.Correction.small_scales` |
| Growing scales dominate the starting point. | [DyLarge](../lean/DyadicSeries/DyLarge.lean) | `MO94143.Dyadic.Correction.grow_ge` |
| Contribution of the omitted large scales of G. | [DyLarge](../lean/DyadicSeries/DyLarge.lean) | `MO94143.Dyadic.Correction.large_basis` |
| Bound on the loss term at large scales. | [DyLarge](../lean/DyadicSeries/DyLarge.lean) | `MO94143.Dyadic.Correction.large_loss` |
| Uniform bound of 633 for the second-order scaled error. | [DyLarge](../lean/DyadicSeries/DyLarge.lean) | `MO94143.Dyadic.Correction.scaled_error` |
| The remainder 640 divided by s squared in Theorem 1.2. | [DyLarge](../lean/DyadicSeries/DyLarge.lean) | `MO94143.Dyadic.Correction.expansion` |
| Bounding the discarded low-frequency tail of G. | [DyCut](../lean/DyadicSeries/DyCut.lean) | `MO94143.Dyadic.Correction.low_tail` |
| Product deficit at arguments at least 128. | [DyCut](../lean/DyadicSeries/DyCut.lean) | `MO94143.Dyadic.Correction.high_product` |
| Bounding the discarded high-frequency tail of G. | [DyCut](../lean/DyadicSeries/DyCut.lean) | `MO94143.Dyadic.Correction.high_tail` |
| One step in the growing grid. | [DySegment](../lean/DyadicSeries/DySegment.lean) | `MO94143.Dyadic.Correction.grow_succ` |
| Tail recurrence on doubling. | [DySegment](../lean/DyadicSeries/DySegment.lean) | `MO94143.Dyadic.Correction.tail_step` |
| The finite recurrence represents the retained correction terms. | [DySegment](../lean/DyadicSeries/DySegment.lean) | `MO94143.Dyadic.Correction.segment_exact` |
| Nonnegativity of the finite approximation. | [DySegment](../lean/DyadicSeries/DySegment.lean) | `MO94143.Dyadic.Correction.segment_nonneg` |
| Rigorous truncation of the correction G. | [DySegment](../lean/DyadicSeries/DySegment.lean) | `MO94143.Dyadic.Correction.truncation` |
| Soundness of the simultaneous recurrence for the exponential, B and G. | [DyCalc](../lean/DyadicSeries/DyCalc.lean) | `MO94143.Dyadic.Correction.run_valid` |
| The interval data are independent of the unknown initial point. | [DyCalc](../lean/DyadicSeries/DyCalc.lean) | `MO94143.Dyadic.Correction.run_same` |
| Translation of a true box test to a strict bound on the finite segment. | [DyCalc](../lean/DyadicSeries/DyCalc.lean) | `MO94143.Dyadic.Correction.box_valid` |
| Kernel calculation of the retained segment at the first witness. | [DyValues](../lean/DyadicSeries/DyValues.lean) | `MO94143.Dyadic.Correction.box_one` |
| Kernel calculation at the second witness. | [DyValues](../lean/DyadicSeries/DyValues.lean) | `MO94143.Dyadic.Correction.box_other` |
| Corollary 4.1, strict decimal bounds on G at one. | [DyValues](../lean/DyadicSeries/DyValues.lean) | `MO94143.Dyadic.Correction.first_value` |
| Corollary 4.1, strict decimal bounds on G at three halves. | [DyValues](../lean/DyadicSeries/DyValues.lean) | `MO94143.Dyadic.Correction.second_value` |
| Strict separation of the two values of G. | [DyValues](../lean/DyadicSeries/DyValues.lean) | `MO94143.Dyadic.Correction.G_separated` |
| Difference of the scaled residual from its limiting profile. | [DyLimits](../lean/DyadicSeries/DyLimits.lean) | `MO94143.Dyadic.Correction.slope_bound` |
| Passing convergence of the correction to the scaled residual. | [DyLimits](../lean/DyadicSeries/DyLimits.lean) | `MO94143.Dyadic.Correction.slope_limit` |
| The special case of an integral multiple of a dyadic power. | [DyLimits](../lean/DyadicSeries/DyLimits.lean) | `MO94143.Dyadic.Correction.power_limit` |
| Geometric control on the product deficit. | [DyProfile](../lean/DyadicSeries/DyProfile.lean) | `MO94143.Dyadic.Correction.geometric_error` |
| Quadratic control on the boundary error. | [DyProfile](../lean/DyadicSeries/DyProfile.lean) | `MO94143.Dyadic.Correction.quadratic_error` |
| The boundary term at infinity vanishes. | [DyProfile](../lean/DyadicSeries/DyProfile.lean) | `MO94143.Dyadic.Correction.boundary_limit` |
| Summing the smaller product scales. | [DyProfile](../lean/DyadicSeries/DyProfile.lean) | `MO94143.Dyadic.Correction.smaller_products` |
| Convergence of the sum over larger product scales. | [DyProfile](../lean/DyadicSeries/DyProfile.lean) | `MO94143.Dyadic.Correction.larger_sum` |
| Boundary term in the telescoping product formula. | [DyProfile](../lean/DyadicSeries/DyProfile.lean) | `MO94143.Dyadic.Correction.boundary_step` |
| The nineteen retained products in the definition of H. | [DyTruncate](../lean/DyadicSeries/DyTruncate.lean) | `MO94143.Dyadic.Correction.H_terms` |
| Splitting B into a finite sum and a rescaled remainder. | [DyTruncate](../lean/DyadicSeries/DyTruncate.lean) | `MO94143.Dyadic.Correction.B_prefix` |
| A bound for the next factor of P. | [DyTruncate](../lean/DyadicSeries/DyTruncate.lean) | `MO94143.Dyadic.Correction.P_step_bound` |
| Estimate after shifting beyond the top scale. | [DyTruncate](../lean/DyadicSeries/DyTruncate.lean) | `MO94143.Dyadic.Correction.shifted_bound` |
| An explicit error bound for truncating B after twenty terms. | [DyTruncate](../lean/DyadicSeries/DyTruncate.lean) | `MO94143.Dyadic.Correction.finite_tail` |
| Upper bound for the exponential at minus 64. | [DyAccuracy](../lean/DyadicSeries/DyAccuracy.lean) | `MO94143.Dyadic.Correction.top_exponential` |
| Geometric majorant for the omitted losses. | [DyAccuracy](../lean/DyadicSeries/DyAccuracy.lean) | `MO94143.Dyadic.Correction.loss_majorant` |
| Uniform estimate for the loss above 64 times x. | [DyAccuracy](../lean/DyadicSeries/DyAccuracy.lean) | `MO94143.Dyadic.Correction.loss_tiny` |
| Exact representation of F after six doublings. | [DyAccuracy](../lean/DyadicSeries/DyAccuracy.lean) | `MO94143.Dyadic.Correction.F_doubled` |
| Uniform truncation error in Lemma 5.1. | [DyAccuracy](../lean/DyadicSeries/DyAccuracy.lean) | `MO94143.Dyadic.Correction.H_error` |
| A Bell polynomial inequality for four applications of the product rule. | [DyBell](../lean/DyadicSeries/DyBell.lean) | `MO94143.Dyadic.Correction.bell_product` |
| Nonnegativity of the truncated moments. | [DyBell](../lean/DyadicSeries/DyBell.lean) | `MO94143.Dyadic.Correction.partial_nonneg` |
| Uniform control of all partial moments. | [DyBell](../lean/DyadicSeries/DyBell.lean) | `MO94143.Dyadic.Correction.partial_le` |
| Bell majorant after multiplying by one more factor. | [DyBell](../lean/DyadicSeries/DyBell.lean) | `MO94143.Dyadic.Correction.bell_step` |
| The fourth Bell polynomial is at most 384. | [DyBell](../lean/DyadicSeries/DyBell.lean) | `MO94143.Dyadic.Correction.bell_four` |
| Derivative bounds on a single exponential factor. | [DyLeaf](../lean/DyadicSeries/DyLeaf.lean) | `MO94143.Dyadic.Correction.leaf_bound` |
| Recursion for each retained product. | [DyLeaf](../lean/DyadicSeries/DyLeaf.lean) | `MO94143.Dyadic.Correction.qterm_succ` |
| Smoothness of every finite product. | [DyLeaf](../lean/DyadicSeries/DyLeaf.lean) | `MO94143.Dyadic.Correction.qterm_smooth` |
| Induction on the product for all derivative orders up to four. | [DyLeaf](../lean/DyadicSeries/DyLeaf.lean) | `MO94143.Dyadic.Correction.qterm_bound` |
| The fourth derivative of each product has magnitude at most 384. | [DyLeaf](../lean/DyadicSeries/DyLeaf.lean) | `MO94143.Dyadic.Correction.product_four` |
| Explicit fourth derivative of the natural logarithm. | [DyFourth](../lean/DyadicSeries/DyFourth.lean) | `MO94143.Dyadic.Correction.log_four` |
| Derivative bound for the base-two logarithm. | [DyFourth](../lean/DyadicSeries/DyFourth.lean) | `MO94143.Dyadic.Correction.log2_four` |
| Smoothness of the finite sum of products. | [DyFourth](../lean/DyadicSeries/DyFourth.lean) | `MO94143.Dyadic.Correction.core_smooth` |
| Fourth derivative bound for the sum of products. | [DyFourth](../lean/DyadicSeries/DyFourth.lean) | `MO94143.Dyadic.Correction.core_four` |
| A uniform fourth derivative bound of 7692 for H. | [DyFourth](../lean/DyadicSeries/DyFourth.lean) | `MO94143.Dyadic.Correction.H_four` |
| Final-factor estimate for the integer product. | [DyTable](../lean/DyadicSeries/DyTable.lean) | `MO94143.Dyadic.Correction.term_cap` |
| Geometric tail after any finite number of integer products. | [DyTable](../lean/DyadicSeries/DyTable.lean) | `MO94143.Dyadic.Correction.series_cap` |
| Error in the finite test for the scaled residual. | [DyTable](../lean/DyadicSeries/DyTable.lean) | `MO94143.Dyadic.Correction.sample_error` |
| Correctness of repeated squaring in fixed-point arithmetic. | [DyTable](../lean/DyadicSeries/DyTable.lean) | `MO94143.Dyadic.Correction.square_value` |
| Correctness of the finite product and sum in the decimal table. | [DyTable](../lean/DyadicSeries/DyTable.lean) | `MO94143.Dyadic.Correction.prefix_value` |
| Translating the arithmetic test into two strict decimal bounds. | [DyTest](../lean/DyadicSeries/DyTest.lean) | `MO94143.Dyadic.Correction.estimate_row` |
| Kernel test for the table at s equal to eight. | [DyTest](../lean/DyadicSeries/DyTest.lean) | `MO94143.Dyadic.Correction.check_8` |
| Kernel test for the table at s equal to 32. | [DyRows](../lean/DyadicSeries/DyRows.lean) | `MO94143.Dyadic.Correction.check_32` |
| Kernel test for the table at s equal to 512. | [DyRows](../lean/DyadicSeries/DyRows.lean) | `MO94143.Dyadic.Correction.check_512` |
| Kernel test for the table at s equal to 2048. | [DyRows](../lean/DyadicSeries/DyRows.lean) | `MO94143.Dyadic.Correction.check_2048` |
| Kernel test for the table at s equal to 96. | [DyRows](../lean/DyadicSeries/DyRows.lean) | `MO94143.Dyadic.Correction.check_96` |
| Kernel test for the table at s equal to 384. | [DyRows](../lean/DyadicSeries/DyRows.lean) | `MO94143.Dyadic.Correction.check_384` |
| A critical point between two zeros. | [DyRolle](../lean/DyadicSeries/DyRolle.lean) | `MO94143.Dyadic.Correction.between_zeros` |
| Four applications of Rolle's theorem with double endpoints. | [DyRolle](../lean/DyadicSeries/DyRolle.lean) | `MO94143.Dyadic.Correction.rolle_four` |
| Derivative of a polynomial in powers about the left endpoint. | [DyQuartic](../lean/DyadicSeries/DyQuartic.lean) | `MO94143.Dyadic.Correction.poly_derivative` |
| Fourth derivative determined by the leading coefficient. | [DyQuartic](../lean/DyadicSeries/DyQuartic.lean) | `MO94143.Dyadic.Correction.poly_four` |
| Fourth derivative of the corrected interpolant. | [DyQuartic](../lean/DyadicSeries/DyQuartic.lean) | `MO94143.Dyadic.Correction.bridge_four` |
| Smoothness of the corrected interpolant. | [DyQuartic](../lean/DyadicSeries/DyQuartic.lean) | `MO94143.Dyadic.Correction.bridge_smooth` |
| Both values and slopes at the endpoints. | [DyQuartic](../lean/DyadicSeries/DyQuartic.lean) | `MO94143.Dyadic.Correction.bridge_ends` |
| Adding the multiple of the quartic error factor. | [DyQuartic](../lean/DyadicSeries/DyQuartic.lean) | `MO94143.Dyadic.Correction.bridge_delta` |
| Exact Hermite remainder at an interior point. | [DyHermite](../lean/DyadicSeries/DyHermite.lean) | `MO94143.Dyadic.Correction.hermite_remainder` |
| Bound on the product of the two squared distances. | [DyHermite](../lean/DyadicSeries/DyHermite.lean) | `MO94143.Dyadic.Correction.squared_gap` |
| Hermite error at every point of the closed interval. | [DyHermite](../lean/DyadicSeries/DyHermite.lean) | `MO94143.Dyadic.Correction.hermite_error` |
| Equation (5.1), the Bernstein representation of the cubic. | [DyBernstein](../lean/DyadicSeries/DyBernstein.lean) | `MO94143.Dyadic.Correction.bernstein_identity` |
| Bounds from the four Bernstein coefficients. | [DyBernstein](../lean/DyadicSeries/DyBernstein.lean) | `MO94143.Dyadic.Correction.bernstein_bounds` |
| Smoothness of H at every positive input. | [DyBernstein](../lean/DyadicSeries/DyBernstein.lean) | `MO94143.Dyadic.Correction.H_smooth` |
| Interpolation test for F including both sources of error. | [DyBernstein](../lean/DyadicSeries/DyBernstein.lean) | `MO94143.Dyadic.Correction.interpolation_test` |
| Recursion for the partial sum of products. | [DyJet](../lean/DyadicSeries/DyJet.lean) | `MO94143.Dyadic.Correction.cut_succ` |
| Derivative recursion for each retained product. | [DyJet](../lean/DyadicSeries/DyJet.lean) | `MO94143.Dyadic.Correction.qterm_deriv` |
| Derivative of the partial sum after one step. | [DyJet](../lean/DyadicSeries/DyJet.lean) | `MO94143.Dyadic.Correction.cut_deriv` |
| Derivative formula for H. | [DyJet](../lean/DyadicSeries/DyJet.lean) | `MO94143.Dyadic.Correction.H_deriv` |
| Exponent represented by the scale parameter. | [DyJet](../lean/DyadicSeries/DyJet.lean) | `MO94143.Dyadic.Correction.jet_scale` |
| Correctness of the successive squarings for the exponential. | [DyJet](../lean/DyadicSeries/DyJet.lean) | `MO94143.Dyadic.Correction.jet_exp` |
| Soundness of the simultaneous recurrence for the four endpoint quantities. | [DyJet](../lean/DyadicSeries/DyJet.lean) | `MO94143.Dyadic.Correction.jet_run` |
| The endpoint algorithm computes the value and derivative of H. | [DyEnclose](../lean/DyadicSeries/DyEnclose.lean) | `MO94143.Dyadic.Correction.endpoint_values` |
| Total margin for the interpolation and truncation tests. | [DyEnclose](../lean/DyadicSeries/DyEnclose.lean) | `MO94143.Dyadic.Correction.width_error` |
| Soundness of a two-sided fixed-point comparison. | [DyEnclose](../lean/DyadicSeries/DyEnclose.lean) | `MO94143.Dyadic.Correction.within_box` |
| Passing all four coefficient tests bounds F on the closed interval. | [DyEnclose](../lean/DyadicSeries/DyEnclose.lean) | `MO94143.Dyadic.Correction.coefficient_test` |
| A successful subdivision test covers every point of the original interval. | [DyCover](../lean/DyadicSeries/DyCover.lean) | `MO94143.Dyadic.Correction.accept_sound` |
| The subdivision has 173 leaves and maximum depth 27. | [DyCover](../lean/DyadicSeries/DyCover.lean) | `MO94143.Dyadic.Correction.subdivision_size` |
| Kernel check of the Hermite bounds on all 173 intervals. | [DyCover](../lean/DyadicSeries/DyCover.lean) | `MO94143.Dyadic.Correction.subdivision_ok` |
| Allowance for rounding a decimal coordinate down to the dyadic grid. | [DyPoints](../lean/DyadicSeries/DyPoints.lean) | `MO94143.Dyadic.Correction.coordinate_error` |
| Soundness of a singleton test with truncation error. | [DyPoints](../lean/DyadicSeries/DyPoints.lean) | `MO94143.Dyadic.Correction.probe_sound` |
| Kernel checks for the lower and upper witnesses. | [DyPoints](../lean/DyadicSeries/DyPoints.lean) | `MO94143.Dyadic.Correction.probe_tests` |
| Occupied prefix as a finite intersection. | [DyOccupancy](../lean/DyadicSeries/DyOccupancy.lean) | `MO94143.Dyadic.Correction.occupied_iff` |
| Measurability of each occupied prefix. | [DyOccupancy](../lean/DyadicSeries/DyOccupancy.lean) | `MO94143.Dyadic.Correction.occupied_meas` |
| Independence gives the product of occupied probabilities. | [DyOccupancy](../lean/DyadicSeries/DyOccupancy.lean) | `MO94143.Dyadic.Correction.occupied_prob` |
| The sum of indicators is the first empty index. | [DyOccupancy](../lean/DyadicSeries/DyOccupancy.lean) | `MO94143.Dyadic.Correction.first_index` |
| An empty position exists almost surely. | [DyOccupancy](../lean/DyadicSeries/DyOccupancy.lean) | `MO94143.Dyadic.Correction.empty_ae` |
| Expectation by summing prefix probabilities. | [DyOccupancy](../lean/DyadicSeries/DyOccupancy.lean) | `MO94143.Dyadic.Correction.first_expectation` |
| Occupied prefix probabilities in the Poisson model. | [DyLaws](../lean/DyadicSeries/DyLaws.lean) | `MO94143.Dyadic.Correction.poisson_tail` |
| Occupied prefix probabilities with separate binomial trials. | [DyLaws](../lean/DyadicSeries/DyLaws.lean) | `MO94143.Dyadic.Correction.binomial_tail` |
| Integrability and identification of the first empty index. | [DyLaws](../lean/DyadicSeries/DyLaws.lean) | `MO94143.Dyadic.Correction.first_law` |
| A single cell can contain the full sample with positive probability. | [DyDependence](../lean/DyadicSeries/DyDependence.lean) | `MO94143.Dyadic.Correction.full_cell` |

## What the checks establish

The first-empty-site assertions in Section 2 assume count variables with the specified laws and independence. For a single shared nonempty sample the first two counts cannot be independent. The first correction holds for every positive integer, and the scaled limit holds along the rounded ray for each positive real phase. The estimates use positive exponents even though convergence in Theorem 1.1 also covers zero and negative integers.

The Hermite proof verifies the analytic error, the 173 intervals and the two witnesses. It uses integer bounds in Lean. The Python computation is run independently. The proof of the 131-interval bound uses a different subdivision and different witnesses. These arguments prove the stated bounds without asserting that the implementations agree step by step.
