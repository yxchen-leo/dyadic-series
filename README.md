# Sharp logarithmic bounds and oscillations in a dyadic product series

**Chen Yanxi** · Manuscript dated 16 December 2026 · Revised 20 December 2026 · 10 pages

[Read the paper](output/pdf/DyadicSeries.pdf) · [TeX](paper/main.tex) · [Theorem map](docs/theorem-map.md) · [Lean proofs](lean/Solution.lean) · [Verification record](verification/README.md) · [Releases](https://github.com/yxchen-leo/dyadic-series/releases)

For an integer $s$, let

$$
S(s)=\sum_{k\ge0}\prod_{j=1}^k (1-(1-2^{-j})^s).
$$

The empty product is one. The series converges absolutely for every integer $s$. For every positive integer $s$, the difference $S(s)-\log_2 s$ is strictly larger than $c+1/(10s)$, where $c=0.62949466975834344088\ldots$ is the best additive constant. This constant is both the infimum and the limit inferior of the offset. Its limit superior is $0.62951249321033706246\ldots$, so the offset oscillates. The paper also gives a periodic first correction.

[Original question, MO94143](https://mathoverflow.net/questions/94143/useful-lower-bound-on-an-infinite-sum) · [Proof outline](docs/proof-outline.md) · [History](HISTORY.md)

## Formal proof and scope

Lean proves all conclusions of Theorem 1.1 for the stated integer domains, including the full interval of subsequential limits. It also proves (2.2) and both inequalities of Proposition 3.2. The example at s = 1 has a separate proof.

For $D(s)=S(s)-\log_2 s$ and the continuous function $F$ of equation (1.3), Lean verifies

$$
\frac{1}{10s} < D(s)-F(s) \le \frac{26}{s}.
$$

The [independent specification](lean/Challenge.lean) contains 10 proof obligations. The [solution](lean/Solution.lean) has no placeholders. The [machine-readable map](formalization.yaml) also identifies 30 further audited declarations. The independent Lean calculation of the extreme values uses 131 subintervals, while the Hermite calculation uses 173.

The periodic correction in Theorem 1.2 and the two scaled limits in Corollary 4.1 have proofs in Section 4. The [exact computations](computations/README.md) enclose two values of the correction and test 17 finite examples. The uniform remainder estimate is analytic. This part is outside the Lean proof.

## Original problem and related records

The [MathOverflow question](https://mathoverflow.net/questions/94143/useful-lower-bound-on-an-infinite-sum) asks for useful lower bounds for arbitrary integers. The [Left to Solve statement](https://github.com/lefttosolve2/open-math-agents/blob/37f96a4f7249374ead37e516187574b024a998bd/statements/mo-94143.lean#L19) asks for an identity and summability only at $s=1$. The latter is proved separately in `DyadicSeriesClaim.catalogueExample`. It places no constraint on any other exponent. See the [discussion of the discrepancy](https://github.com/lefttosolve2/open-math-agents/issues/162214).

[Palomar v1](https://palomar-registry.org/entry?id=PALOMAR-2026-12-19-000033&version=1) records four statements at an earlier commit. For any later version, check the [public entry](https://palomar-registry.org/entry?id=PALOMAR-2026-12-19-000033) against its source commit and theorem list.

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
