# Lean development

Lean 4.35.0 is fixed by [lean-toolchain](lean-toolchain). [lakefile.toml](lakefile.toml) pins Mathlib to [56a0058](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679). [lake-manifest.json](lake-manifest.json) records the dependency revisions.

## Entry points

- [Challenge.lean](Challenge.lean) imports Mathlib only and states 10 questions. Each deliberate `sorry` marks one proof obligation.
- [Solution.lean](Solution.lean) imports [DyadicSeries.lean](DyadicSeries.lean) and proves the same 10 statements using the development. It never imports the challenge.
- [comparator.json](comparator.json) names the 10 statements. It leaves no definition open for replacement. [audit.json](audit.json) adds 30 theorems and lists all 9 modules in build order.

The question and answer intentionally have matching names in separate environments. Import `DyadicSeries` to use the library or `Solution` to use the paper-facing declarations. Importing both question and answer in one environment would duplicate the declarations.

## Check locally

Run `lake exe cache get` and `lake build` here. The question module produces 10 expected placeholder warnings. From the repository root run `python scripts/check_lean.py` to reconstruct the modules in fresh storage, compare the theorem statements and replay the exported dependencies. See the [reproduction guide](../docs/reproducibility.md) for the trust assumptions and the optional Linux command.

## Module order

| Module | Direct imports |
| --- | --- |
| [Challenge](Challenge.lean) | `Mathlib` |
| [DyadicSeries.Series](DyadicSeries/Series.lean) | `Mathlib` |
| [DyadicSeries.ProfileSpec](DyadicSeries/ProfileSpec.lean) | `Mathlib` |
| [DyadicSeries.AllIntegers](DyadicSeries/AllIntegers.lean) | `DyadicSeries.Series` |
| [DyadicSeries.DyadicProfile](DyadicSeries/DyadicProfile.lean) | `DyadicSeries.Series`, `DyadicSeries.ProfileSpec` |
| [DyadicSeries.ProfileDigits](DyadicSeries/ProfileDigits.lean) | `DyadicSeries.DyadicProfile` |
| [DyadicSeries.Refinements](DyadicSeries/Refinements.lean) | `DyadicSeries.AllIntegers`, `DyadicSeries.DyadicProfile` |
| [DyadicSeries](DyadicSeries.lean) | `DyadicSeries.AllIntegers`, `DyadicSeries.ProfileDigits`, `DyadicSeries.Refinements` |
| [Solution](Solution.lean) | `DyadicSeries` |

[ProfileSpec](DyadicSeries/ProfileSpec.lean) defines the series and continuous functions on the solution side. The standalone challenge supplies its own definitions for comparison. [Refinements](DyadicSeries/Refinements.lean) proves the full interval of limits, the bound with constant 26 and the worked example. The coarser estimate with constant 1032 is still used in the earlier convergence argument.
