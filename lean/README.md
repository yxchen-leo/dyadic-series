# Lean development

Lean 4.35.0 is fixed by [lean-toolchain](lean-toolchain). [lakefile.toml](lakefile.toml) pins Mathlib to [56a0058](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679). [lake-manifest.json](lake-manifest.json) records the dependency revisions.

## Entry points

- [Challenge](Challenge.lean) imports only Mathlib. Its 27 placeholders specify the statements to compare.
- [Solution](Solution.lean) imports the proofs and presents the first ten results in the paper's notation. The other seventeen statements are proved in the imported modules.
- [Configuration](comparator.json) fixes the 27 targets. [Audit](audit.json) lists 198 further results and all 43 modules in build order.

Import `Solution` to use the entire development or `DyadicSeries` for the original leading estimates alone. The question and solution use matching names and are compiled separately.

## Check locally

Run `lake exe cache get` and `lake build` here. The question module produces 27 expected placeholder warnings. From the repository root run `python scripts/check_lean.py` to reconstruct the modules in fresh storage, compare the theorem statements and replay the exported dependencies. See the [reproduction guide](../docs/reproducibility.md) for the trust assumptions and the optional Linux command.

## Module order

| Module | Direct imports |
| --- | --- |
| [Challenge](Challenge.lean) | `Mathlib` |
| [DyadicSeries.ProfileSpec](DyadicSeries/ProfileSpec.lean) | `Mathlib` |
| [DyadicSeries.Series](DyadicSeries/Series.lean) | `DyadicSeries.ProfileSpec` |
| [DyadicSeries.AllIntegers](DyadicSeries/AllIntegers.lean) | `DyadicSeries.Series` |
| [DyadicSeries.DyadicProfile](DyadicSeries/DyadicProfile.lean) | `DyadicSeries.Series`, `DyadicSeries.ProfileSpec` |
| [DyadicSeries.ProfileDigits](DyadicSeries/ProfileDigits.lean) | `DyadicSeries.DyadicProfile` |
| [DyadicSeries.Refinements](DyadicSeries/Refinements.lean) | `DyadicSeries.AllIntegers`, `DyadicSeries.DyadicProfile` |
| [DyadicSeries](DyadicSeries.lean) | `DyadicSeries.AllIntegers`, `DyadicSeries.ProfileDigits`, `DyadicSeries.Refinements` |
| [DyadicSeries.DyMoment](DyadicSeries/DyMoment.lean) | `DyadicSeries.ProfileSpec`, `Mathlib.Analysis.SpecialFunctions.Gamma.Basic`, `Mathlib.Topology.Algebra.InfiniteSum.NatInt`, `Mathlib.Tactic.FieldSimp`, `Mathlib.Tactic.Linarith`, `Mathlib.Tactic.Positivity`, `Mathlib.Tactic.Ring` |
| [DyadicSeries.DyProduct](DyadicSeries/DyProduct.lean) | `DyadicSeries.DyMoment`, `Mathlib.Analysis.Normed.Module.MultipliableUniformlyOn`, `Mathlib.Tactic.FunProp` |
| [DyadicSeries.DySingle](DyadicSeries/DySingle.lean) | `DyadicSeries.DyMoment`, `Mathlib.Analysis.Calculus.MeanValue`, `Mathlib.Analysis.SpecialFunctions.Log.Deriv` |
| [DyadicSeries.DyCoefficient](DyadicSeries/DyCoefficient.lean) | `DyadicSeries`, `DyadicSeries.DySingle`, `DyadicSeries.DyProduct` |
| [DyadicSeries.DyReplace](DyadicSeries/DyReplace.lean) | `DyadicSeries.DyCoefficient` |
| [DyadicSeries.DyPrefix](DyadicSeries/DyPrefix.lean) | `DyadicSeries.DyReplace` |
| [DyadicSeries.DySmall](DyadicSeries/DySmall.lean) | `DyadicSeries.DyPrefix` |
| [DyadicSeries.DyLarge](DyadicSeries/DyLarge.lean) | `DyadicSeries.DySmall` |
| [DyadicSeries.DyCut](DyadicSeries/DyCut.lean) | `DyadicSeries.DyLarge` |
| [DyadicSeries.DySegment](DyadicSeries/DySegment.lean) | `DyadicSeries.DyCut` |
| [DyadicSeries.DyCalc](DyadicSeries/DyCalc.lean) | `DyadicSeries.DySegment` |
| [DyadicSeries.DyValues](DyadicSeries/DyValues.lean) | `DyadicSeries.DyCalc` |
| [DyadicSeries.DyLimits](DyadicSeries/DyLimits.lean) | `DyadicSeries.DyValues` |
| [DyadicSeries.DyProfile](DyadicSeries/DyProfile.lean) | `DyadicSeries.DySegment` |
| [DyadicSeries.DyTruncate](DyadicSeries/DyTruncate.lean) | `DyadicSeries.DyProfile`, `Mathlib.Analysis.Complex.ExponentialBounds` |
| [DyadicSeries.DyAccuracy](DyadicSeries/DyAccuracy.lean) | `DyadicSeries.DyTruncate` |
| [DyadicSeries.DyBell](DyadicSeries/DyBell.lean) | `DyadicSeries.DyAccuracy`, `Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas`, `Mathlib.Analysis.SpecialFunctions.ExpDeriv`, `Mathlib.Tactic.IntervalCases` |
| [DyadicSeries.DyLeaf](DyadicSeries/DyLeaf.lean) | `DyadicSeries.DyBell` |
| [DyadicSeries.DyFourth](DyadicSeries/DyFourth.lean) | `DyadicSeries.DyLeaf`, `Mathlib.Analysis.Calculus.IteratedDeriv.WithinZpow`, `Mathlib.Analysis.SpecialFunctions.Log.Deriv` |
| [DyadicSeries.DyTable](DyadicSeries/DyTable.lean) | `DyadicSeries.DyLimits`, `DyadicSeries.DyAccuracy` |
| [DyadicSeries.DyTest](DyadicSeries/DyTest.lean) | `DyadicSeries.DyTable` |
| [DyadicSeries.DyRows](DyadicSeries/DyRows.lean) | `DyadicSeries.DyTest` |
| [DyadicSeries.DyRolle](DyadicSeries/DyRolle.lean) | `DyadicSeries.DyFourth`, `Mathlib.Analysis.Calculus.LocalExtr.Rolle` |
| [DyadicSeries.DyQuartic](DyadicSeries/DyQuartic.lean) | `DyadicSeries.DyRolle` |
| [DyadicSeries.DyHermite](DyadicSeries/DyHermite.lean) | `DyadicSeries.DyQuartic` |
| [DyadicSeries.DyBernstein](DyadicSeries/DyBernstein.lean) | `DyadicSeries.DyHermite` |
| [DyadicSeries.DyJet](DyadicSeries/DyJet.lean) | `DyadicSeries.DyBernstein`, `DyadicSeries.DyRows` |
| [DyadicSeries.DyEnclose](DyadicSeries/DyEnclose.lean) | `DyadicSeries.DyJet` |
| [DyadicSeries.DyCover](DyadicSeries/DyCover.lean) | `DyadicSeries.DyEnclose` |
| [DyadicSeries.DyPoints](DyadicSeries/DyPoints.lean) | `DyadicSeries.DyCover` |
| [DyadicSeries.DyOccupancy](DyadicSeries/DyOccupancy.lean) | `DyadicSeries.DyCoefficient`, `Mathlib.Probability.Independence.Basic`, `Mathlib.MeasureTheory.Integral.DominatedConvergence` |
| [DyadicSeries.DyLaws](DyadicSeries/DyLaws.lean) | `DyadicSeries.DyOccupancy`, `Mathlib.Probability.Distributions.Poisson.Basic`, `Mathlib.Probability.Distributions.Binomial`, `Mathlib.Probability.HasLaw` |
| [DyadicSeries.DyDependence](DyadicSeries/DyDependence.lean) | `DyadicSeries.DyLaws` |
| [DyadicSeries.DyComparison](DyadicSeries/DyComparison.lean) | `DyadicSeries.DyLarge` |
| [Solution](Solution.lean) | `DyadicSeries`, `DyadicSeries.DyPoints`, `DyadicSeries.DyDependence`, `DyadicSeries.DyComparison` |

[ProfileSpec](DyadicSeries/ProfileSpec.lean) keeps the definitions for the series, profiles, counting models and numerical estimates together on the solution side. The standalone challenge supplies its own definitions for comparison. [Refinements](DyadicSeries/Refinements.lean) proves the full interval of limits, the bound with constant 26 and the worked example. The coarser estimate with constant 1032 is still used in the earlier convergence argument.

The correction is in `MO94143.Dyadic.Correction`. Start at [the comparison](DyadicSeries/DyComparison.lean), [the limiting values](DyadicSeries/DyLimits.lean), [the Hermite witnesses](DyadicSeries/DyPoints.lean) or [the probability calculations](DyadicSeries/DyLaws.lean). The [theorem map](../docs/theorem-map.md) gives the exact names.
