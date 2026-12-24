# Sharp logarithmic bounds and oscillations in a dyadic product series

**Chen Yanxi** · Manuscript dated 16 December 2026 · Revised 22 December 2026 · 10 pages

[Read the paper](output/pdf/DyadicSeries.pdf) · [TeX](paper/main.tex) · [Theorem map](docs/theorem-map.md) · [Lean proofs](lean/Solution.lean) · [Verification record](verification/README.md) · [Releases](https://github.com/yxchen-leo/dyadic-series/releases)

For an integer $s$, let

$$
S(s)=\sum_{k\ge0}\prod_{j=1}^k (1-(1-2^{-j})^s).
$$

The empty product is one. The series converges absolutely for every integer $s$. For every positive integer $s$, the difference $S(s)-\log_2 s$ is strictly larger than $c+1/(10s)$, where $c=0.62949466975834344088\ldots$ is the best additive constant. This constant is both the infimum and the limit inferior of the offset. Its limit superior is $0.62951249321033706246\ldots$, so the offset oscillates. The paper also gives a periodic first correction.

[Original question, MO94143](https://mathoverflow.net/questions/94143/useful-lower-bound-on-an-infinite-sum) · [Proof outline](docs/proof-outline.md) · [History](HISTORY.md)

## Formal proof and scope

The general lower bound, both limiting extrema and the full interval of limit points are proved in Lean. The first correction explains why multiplying the residual by the exponent still leaves an oscillation. If $D(s)=S(s)-\log_2 s$, then for each positive integer $s$,

$$
\left| D(s)-F(s)-\frac{G(s)}{s} \right| \le \frac{633}{s^2}.
$$

The functions $F$ and $G$ are continuous on the positive real axis and unchanged by doubling. The [uniform estimate](lean/DyadicSeries/DyComparison.lean) implies the bound with 640 in Theorem 1.2. Along the two sequences in Corollary 4.1, $s(D(s)-F(s))$ tends to two different values.

The [independent specification](lean/Challenge.lean) has 27 proof obligations. The [solution](lean/Solution.lean) and its imports contain no placeholders. The [statement map](formalization.yaml) also lists 198 supporting theorems. In particular, Lean verifies all six rows of the table and two separate calculations of the limiting extrema. One uses 131 intervals and the other uses Hermite interpolation on 173 intervals. The [Python programs](computations/README.md) supply independent checks, including 17 finite examples.

## Original problem and related records

The [MathOverflow question](https://mathoverflow.net/questions/94143/useful-lower-bound-on-an-infinite-sum) asks for useful lower bounds for arbitrary integers. The [Left to Solve statement](https://github.com/lefttosolve2/open-math-agents/blob/37f96a4f7249374ead37e516187574b024a998bd/statements/mo-94143.lean#L19) asks for an identity and summability only at $s=1$. The latter is proved separately in `DyadicSeriesClaim.catalogueExample`. It places no constraint on any other exponent. See the [discussion of the discrepancy](https://github.com/lefttosolve2/open-math-agents/issues/162214).

[Palomar v2](https://palomar-registry.org/entry?id=PALOMAR-2026-12-19-000033&version=2) records 27 statements at [commit `69b9f897`](https://github.com/yxchen-leo/dyadic-series/tree/69b9f897b959ec947283026964d0e8c249cfefe3). Their names match the [comparison list](lean/comparator.json) in this repository. [Palomar v1](https://palomar-registry.org/entry?id=PALOMAR-2026-12-19-000033&version=1) records four statements at an earlier commit. See the [public entry](https://palomar-registry.org/entry?id=PALOMAR-2026-12-19-000033) for the current record.

## Reproduce the results

With Git, Python 3.10 or later, elan and either Tectonic or XeLaTeX, run the following from the repository root.

```sh
cd lean
lake exe cache get
cd ..
python scripts/verify_all.py
```

To run just the exact computations, use `python scripts/check_computations.py`. For individual checks, an offline Mathlib checkout or the source package, see the [reproduction guide](docs/reproducibility.md). A PDF build leaves the checked-in manuscript unchanged.

## Attribution and citation

This manuscript and its accompanying formalization used OpenAI Codex (GPT-6) extensively. OpenAI Codex (`gpt-6.3-astra`) assisted with the additional proofs, checks and revision. [Contributions and sources](docs/contributions.md) describes the roles of earlier contributors, the source history and AI assistance. This repository makes no claim of priority or peer review.

For the paper use the [BibTeX entry](citation.bib). The [citation file](CITATION.cff) also identifies the software version. [History](HISTORY.md) records the changes in this edition.

## Rights

The software, including the Lean code, computations, verification scripts and workflow, is distributed under the [Apache License, Version 2.0](LICENSE). The manuscript, its TeX sources and the PDF are © 2026 Chen Yanxi. **All rights reserved for the manuscript.** See [NOTICE](NOTICE) for the boundary and the upstream notices.
