# Sharp logarithmic bounds and oscillations in a dyadic product series

**Chen Yanxi** · Manuscript dated 16 December 2026 · Typeset 18 December 2026 · 8 pages

[Read the paper](output/pdf/DyadicSeries.pdf) · [TeX](paper/main.tex) · [Theorem map](docs/theorem-map.md) · [Lean proofs](lean/Solution.lean) · [Verification record](verification/README.md) · [Releases](https://github.com/yxchen-leo/dyadic-series/releases)

For an integer $s$, let

$$
S(s)=\sum_{k\ge0}\prod_{j=1}^k (1-(1-2^{-j})^s).
$$

The empty product is one. The series converges absolutely for every integer $s$. For every positive integer $s$, the difference $S(s)-\log_2 s$ is strictly larger than $c+1/(10s)$, where $c=0.62949466975834344088\ldots$ is the best additive constant. This constant is both the infimum and the limit inferior of the offset. Its limit superior is $0.62951249321033706246\ldots$, so the offset oscillates. The paper also gives a periodic first correction.

[Original question, MO94143](https://mathoverflow.net/questions/94143/useful-lower-bound-on-an-infinite-sum) · [Proof outline](docs/proof-outline.md) · [History](HISTORY.md)

## Formal proof and scope

Lean proves summability and a lower bound for all integer parameters. For positive integers the formal proof gives a sharp constant, a strict margin, subsequential limits, nonconvergence and enclosures of width 10⁻²⁰ for the limit inferior and superior.

Lean uses the upper error bound $1032/s$. The paper gives $26/s$, states the full interval of limit points and analyzes the first correction. The Hermite computation uses a different subdivision from the formal proof.

The [Lean guide](lean/README.md) explains the separation between the [independent statements](lean/Challenge.lean) and their solutions. The [machine-readable map](formalization.yaml) records 4 main targets and 18 additional audited declarations. The proof modules contain no placeholders.

The paper computation covers 173 dyadic subintervals, checks the two witnesses and proves distinct correction values at phases 1 and 3/2. The formal proof performs its own 131-leaf comparison.

The question includes all integers. The value $s=1$ in the earlier platform statement is just one example. The discussion contains prior logarithmic estimates. This paper concentrates on the sharp offset and the periodic correction.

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

This manuscript and its accompanying formalization used OpenAI Codex (GPT-6) extensively. [Contributions and sources](docs/contributions.md) describes the roles of earlier contributors, the source history and AI assistance. This repository makes no claim of priority or peer review.

For the paper use the [BibTeX entry](citation.bib). The [citation file](CITATION.cff) also identifies the software version. [History](HISTORY.md) records the changes in this edition.

## Rights

The software, including the Lean code, computations, verification scripts and workflow, is distributed under the [Apache License, Version 2.0](LICENSE). The manuscript, its TeX sources and the PDF are © 2026 Chen Yanxi. **All rights reserved for the manuscript.** See [NOTICE](NOTICE) for the boundary and the upstream notices.
