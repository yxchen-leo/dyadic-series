# Sharp logarithmic bounds and oscillations in a dyadic product series

**Chen Yanxi** · Lean 4.35.0 · [Release v1.2.0](https://github.com/yxchen-leo/dyadic-series/releases/tag/v1.2.0) · [Manuscript](https://github.com/yxchen-leo/dyadic-series/blob/6d84a0524a741422f195ccb4a64033b326021306/output/pdf/DyadicSeries.pdf) · [Complete development](https://github.com/yxchen-leo/dyadic-series/tree/6d84a0524a741422f195ccb4a64033b326021306)

[Statement file](lean/Challenge.lean) · [Solutions](lean/Solution.lean) · [Comparator](lean/comparator.json) · [Metadata](formalization.yaml) · [Paper correspondence](https://github.com/yxchen-leo/dyadic-series/blob/6d84a0524a741422f195ccb4a64033b326021306/docs/theorem-map.md)

We determine the sharp additive constant and the full interval of limit points of the offset in a dyadic product series. We give a periodic first correction and a uniform error bound of 633 divided by the square of the exponent. Two independent calculations in Lean enclose the extrema of the leading profile.

For an integer $s$, let

$$
S(s)=\sum_{k\ge 0}\prod_{j=1}^k (1-(1-2^{-j})^s).
$$

The empty product is one. [The original question](https://mathoverflow.net/questions/94143/useful-lower-bound-on-an-infinite-sum) asks for lower bounds over all integers. The [Left to Solve statement](https://github.com/lefttosolve2/open-math-agents/blob/37f96a4f7249374ead37e516187574b024a998bd/statements/mo-94143.lean#L19) concerns only $s=1$. The formalization treats that example separately. It gives absolute convergence and lower bounds for all integer exponents. See also the [earlier estimates](https://github.com/lefttosolve2/open-math-agents/issues/162214).

For positive integers $s$, put $D(s)=S(s)-\log_2 s$. A continuous function $F$ on the positive reals, invariant under doubling, satisfies $1/(10s)<D(s)-F(s)\le 26/s$. Its range on $[1,2]$ gives precisely the subsequential limits of $D$. The lower endpoint is the best uniform lower bound on $D$. Both endpoints are enclosed to width $10^{-20}$.

The first correction explains why an oscillation persists after rescaling. For all positive integers $s$,

$$
\left|D(s)-F(s)-\frac{G(s)}{s}\right|\le\frac{633}{s^2}.
$$

The function $G$ is continuous, positive and invariant under doubling. Along $s=2^k$ and $s=3\cdot 2^k$, the scaled residual $s(D(s)-F(s))$ tends to $G(1)$ and $G(3/2)$ respectively, with $G(3/2)<G(1)$. The count models require independent counts at different sites. With just one nonempty shared sample, even the first two cell counts are dependent.

The 27 statements retain all four from [version 1](https://palomar-registry.org/entry?id=PALOMAR-2026-12-19-000033&version=1). They include the comparison, the full interval of subsequential limits, the count models, the correction and its limits, the six numerical examples and the 173-interval Hermite calculation. A separate calculation with 131 intervals also proves the enclosures.

## Compared statements

- `DyadicSeriesClaim.all_integers`. Theorem 1.1, all-integer summability and explicit lower bounds, including the initial positive bound in Section 6.
- `DyadicSeriesClaim.best`. Theorem 1.1, the largest uniform constant.
- `DyadicSeriesClaim.improved`. Theorem 1.1, improvement by the strict inverse-size margin.
- `DyadicSeriesClaim.fluctuation`. Theorem 1.1, both numerical enclosures and nonconvergence.
- `DyadicSeriesClaim.catalogueExample`. Section 1, the identity and summability at s = 1 in the Left to Solve statement.
- `DyadicSeriesClaim.zero`. Theorem 1.1, exact value at zero.
- `DyadicSeriesClaim.infimum`. Theorem 1.1, infimum of the offset over positive integers.
- `DyadicSeriesClaim.profile`. Section 2, continuity on the positive reals, invariance under doubling and (2.2).
- `DyadicSeriesClaim.comparison`. Proposition 3.2, both inequalities with upper constant 26.
- `DyadicSeriesClaim.limitPoints`. Theorem 1.1, both directions of the assertion about subsequential limits.
- `MO94143.Dyadic.Correction.product_profile`. Equation (2.3), the product representation of the periodic profile.
- `MO94143.Dyadic.Correction.grid_bound`. Equation (3.1) in the original direction of indexing, including the integral.
- `MO94143.Dyadic.Correction.logarithm_bounds`. All four inequalities of equation (3.2).
- `MO94143.Dyadic.Correction.delta_bounds`. Positivity and upper bound for a single change at any admissible scale.
- `MO94143.Dyadic.Correction.replacement`. Lemma 3.1, replacing the exponential factors one at a time.
- `MO94143.Dyadic.Correction.first_correction`. Theorem 1.2 with the series formula, continuity, positivity, period and error.
- `MO94143.Dyadic.Correction.sharper_error`. The uniform remainder in the first correction with constant 633.
- `MO94143.Dyadic.Correction.rounded_limit`. The scaled residual along any positive rounded dyadic ray.
- `MO94143.Dyadic.Correction.two_limits`. Corollary 4.1, two distinct limits of the scaled residual.
- `MO94143.Dyadic.Correction.no_scaled_limit`. The full sequence of scaled residuals cannot converge.
- `MO94143.Dyadic.Correction.table_rows`. Section 4, both strict bounds in all six rows.
- `MO94143.Dyadic.Correction.truncation_bounds`. Lemma 5.1 with explicit slack in both uniform bounds.
- `MO94143.Dyadic.Correction.hermite_range`. The strict global decimal bounds from the Hermite subdivision.
- `MO94143.Dyadic.Correction.hermite_witnesses`. Section 5, both witnesses at the paper's exact dyadic coordinates.
- `MO94143.Dyadic.Correction.shared_sample`. The first two cell counts of one nonempty shared sample are dependent.
- `MO94143.Dyadic.Correction.poisson_model`. Expected first empty index and initial run length for independent Poisson counts.
- `MO94143.Dyadic.Correction.binomial_model`. Expected first empty index for independent binomial counts.

MO94143 concerns arbitrary integer exponents. The Left to Solve statement asks for a summability and product identity at exponent one. The original domain and the catalogue example are both covered. We bound the remainder by 633/s², which gives the stated 640/s². One Lean proof uses 131 intervals. The other proves the Hermite bound on the 173 intervals in the paper. Its arithmetic is independent of the Python code. Neither program equivalence nor every intermediate estimate in the exposition is claimed.

## Verification

The only allowed axioms are `Classical.choice`, `Quot.sound` and `propext`. The independent statement file imports no proof modules. Its 27 placeholders specify the questions. The solution supplies the proofs. The configuration, sources of the proofs and pinned dependencies are identical to those in the linked release.

From the repository root, with Git and elan installed, run the following commands. The final command uses Linux with bubblewrap and user namespaces enabled.

```sh
cd lean
lake exe cache get
lake build Challenge Solution
lake comparator --config comparator.json
```

For additional axiom reports and portable replay, use the [verification instructions](https://github.com/yxchen-leo/dyadic-series/blob/6d84a0524a741422f195ccb4a64033b326021306/docs/reproducibility.md) in the source release. The [workflow](.github/workflows/palomar.yml) calls the full Palomar mechanical preflight.

## Authorship and use

Chen Yanxi is the author and maintainer. OpenAI Codex assisted extensively in research, proof development, writing and validation. [Contributions](https://github.com/yxchen-leo/dyadic-series/blob/6d84a0524a741422f195ccb4a64033b326021306/docs/contributions.md) and [formalization.yaml](formalization.yaml) record the sources, earlier results and model attribution. Independent peer review is unconfirmed and priority is unknown.

The contents of this branch are distributed under [Apache-2.0](LICENSE). See [NOTICE](NOTICE) for attribution. The manuscript retains its separate copyright.
