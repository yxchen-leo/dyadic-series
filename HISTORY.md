# Version history

## Repository release v1.2.0 · 22 December 2026

- Formalize the periodic first correction and the two distinct scaled limits. The four error bounds sum to 633, improving the convenient constant 640.
- Prove the product representation and the independent count models, and show why counts from a shared sample need a different argument.
- Check the six table rows, the derivative and truncation estimates and both Hermite witnesses in Lean. Retain the earlier proof with a different subdivision.
- Expand the comparison from 10 to 27 targets and the audit from 40 to 225 results. Accept an empty axiom list only for an explicit report of no axioms.

## Repository release v1.1.0 · 20 December 2026

- Prove the complete interval of subsequential limits, the infimum formula, the comparison bound with constant 26 in Proposition 3.2 and the doubling limit. Check the case at zero and the separate Left to Solve example.
- Expand the independent comparison from 4 to 10 targets. The 30 other audited results include the telescoping proof of the upper estimate.
- Revise the manuscript and give the pointwise calculation behind the table in Section 4. Separate the paper proof of the first correction from the Lean proof of Theorem 1.1.
- Restore the public comment date, distinguish the original question from the catalogue statement and credit the earlier estimates.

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
