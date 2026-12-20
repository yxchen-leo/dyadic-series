# Sharp logarithmic bounds and oscillations in a dyadic product series

**Chen Yanxi** · Lean 4.35.0 · [Release v1.1.0](https://github.com/yxchen-leo/dyadic-series/releases/tag/v1.1.0) · [Manuscript](https://github.com/yxchen-leo/dyadic-series/blob/d3596e68cbb03e5270e7c70a2394f421c518ca2f/output/pdf/DyadicSeries.pdf) · [Complete development](https://github.com/yxchen-leo/dyadic-series/tree/d3596e68cbb03e5270e7c70a2394f421c518ca2f)

[Statement file](lean/Challenge.lean) · [Solutions](lean/Solution.lean) · [Comparator](lean/comparator.json) · [Metadata](formalization.yaml) · [Paper correspondence](https://github.com/yxchen-leo/dyadic-series/blob/d3596e68cbb03e5270e7c70a2394f421c518ca2f/docs/theorem-map.md)

A sharp logarithmic lower bound for the dyadic product series in MO94143. Lean proves summability and bounds at all integer exponents. At positive exponents the results give the best constant, a strict inverse-size margin, the full interval of subsequential limits and rigorous enclosures of both endpoints.

For integer $s$ let $S(s)$ be the sum for $k\ge0$ of the products of $1-(1-2^{-j})^s$ over $1\le j\le k$. The empty product is one. [The question](https://mathoverflow.net/questions/94143/useful-lower-bound-on-an-infinite-sum) asks for lower bounds. The [formal statement](https://github.com/lefttosolve2/open-math-agents/blob/37f96a4f7249374ead37e516187574b024a998bd/statements/mo-94143.lean#L19) asks only about $s=1$. The proof of that example is separate from the general estimates. See [the earlier estimates](https://github.com/lefttosolve2/open-math-agents/issues/162214).

For $s>0$ the offset $D(s)=S(s)-\log_2 s$ differs from a continuous function $F$ invariant under doubling by more than $1/(10s)$ and at most $26/s$. The range of $F$ on $[1,2]$ is precisely the set of subsequential limits of $D$. Its lower endpoint is the greatest uniform lower bound for $D$. Both endpoints are enclosed to width $10^{-20}$. At $s=0$ the sum is one. At $s=-m<0$ the sum is bounded below by $1-4^m\sinh m$.

The four results in [version 1](https://palomar-registry.org/entry?id=PALOMAR-2026-12-19-000033&version=1) are retained. This revision adds the worked example, the value at zero, the infimum formula, continuity and the doubling limit, the two-sided estimate in Proposition 3.2, and the characterization by increasing subsequences. The first correction in Theorem 1.2 and Corollary 4.1 remains outside the Lean proof.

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

MO94143 asks for useful lower bounds for arbitrary integer exponents. The Left to Solve statement covers the product identity and summability at s = 1 only. The estimates here answer the general question. Theorems about the first correction and the auxiliary product and interpolation arguments are outside this formalization. The proof of the extreme values uses a separate subdivision.

## Verification

The only allowed axioms are `Classical.choice`, `Quot.sound` and `propext`. The independent statement file imports no proof modules. Its 10 placeholders specify the questions. The solution supplies the proofs. The configuration, sources of the proofs and pinned dependencies are identical to those in the linked release.

From the repository root, with Git and elan installed, run the following commands. The final command uses Linux with bubblewrap and user namespaces enabled.

```sh
cd lean
lake exe cache get
lake build Challenge Solution
lake comparator --config comparator.json
```

For additional axiom reports and portable replay, use the [verification instructions](https://github.com/yxchen-leo/dyadic-series/blob/d3596e68cbb03e5270e7c70a2394f421c518ca2f/docs/reproducibility.md) in the source release. The [workflow](.github/workflows/palomar.yml) calls the full Palomar mechanical preflight.

## Authorship and use

Chen Yanxi is the author and maintainer. OpenAI Codex assisted extensively in research, proof development, writing and validation. [Contributions](https://github.com/yxchen-leo/dyadic-series/blob/d3596e68cbb03e5270e7c70a2394f421c518ca2f/docs/contributions.md) and [formalization.yaml](formalization.yaml) record the sources, earlier results and model attribution. Independent peer review is unconfirmed and priority is unknown.

The contents of this branch are distributed under [Apache-2.0](LICENSE). See [NOTICE](NOTICE) for attribution. The manuscript retains its separate copyright.
