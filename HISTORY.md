# Version history

## Repository release v1.0.1 · 18 December 2026

Specify the empty product, absolute convergence on the integers and the distinct limiting extrema of the offset. Distinguish the paper and Lean error bounds. The manuscript and proof sources are unchanged from the 18 December layout update.

## Typesetting update · 18 December 2026

- The 8-page PDF leaves at least one inch of clear space on each side, including above the running title and below the page number. The abstract, notes, running heads and references use 10-point type.
- Balanced the two lines of the title.
- Added a [page margin check](scripts/check_pdf.py) and refreshed the [verification record](verification/README.md) and source archive digest.
- The manuscript date, mathematical text, numbering, Lean sources and licenses are unchanged.

## 1.0.0 · 16 December 2026

First repository edition of *Sharp logarithmic bounds and oscillations in a dyadic product series*.

- Included the article, its TeX sources, bibliography and PDF.
- Reorganized the [standalone version](https://github.com/yxchen-leo/open-math-agents/tree/1e0b00a27e579d9b6144ba2142f3ad33ee980043/research/mo-94143) for Lean 4.35.0 with pinned Mathlib dependencies.
- Separated 4 independently stated proof obligations from the proofs. The [theorem map](docs/theorem-map.md) locates 22 audited declarations.
- Added reproducible computations, source packaging, theorem comparison, kernel replay and a GitHub workflow.

The repository separates the initial estimate, the extension to all integers, the profile and the rigorous extrema. The accompanying paper also analyzes the next periodic term and provides an independent Hermite computation.

See the [earlier statement discussion](https://github.com/lefttosolve2/open-math-agents/issues/162214#issuecomment-7689097047) and the [record of contributions](docs/contributions.md).
