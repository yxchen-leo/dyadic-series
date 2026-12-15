# Sharp bounds and oscillations in a dyadic product series

[Companion paper, v1.0.0](https://github.com/yxchen-leo/dyadic-series/blob/b7b3dd608f2795f9f49417e8384cd5c73475f283/output/pdf/DyadicSeries.pdf) · [Statement map](formalization.yaml) · [Challenge](lean/Challenge.lean) · [Solution](lean/Solution.lean)

For an integer $s$, let
$$
S(s)=\sum_{k\ge0}\prod_{j=1}^k (1-(1-2^{-j})^s).
$$
For every positive integer $s$, the difference $S(s)-\log_2 s$ is strictly larger than $c+1/(10s)$, where $c=0.62949466975834344088\ldots$ is the best additive constant. The offset oscillates. The paper determines its two limiting extrema and gives a periodic first correction.

## Scope

Summability and a lower bound for all integer parameters. For positive integers the formal proof gives a sharp constant, a strict margin, subsequential limits, nonconvergence and enclosures of width 10⁻²⁰ for the limit inferior and superior.

The original benchmark considered s = 1. The project addresses the general MathOverflow question. Lean uses the upper error bound 1032/s. The paper gives 26/s, states the full interval of limit points and analyzes the first correction. The Hermite computation uses a different subdivision from the formal proof.

## Reading the independent statements

The [Comparator configuration](lean/comparator.json) selects the following results, in this order.

The positive-parameter comparisons use functions on the natural numbers. Their limits are taken along the natural numbers at infinity.

- `DyadicSeriesClaim.all_integers`. The series is summable for every integer $s$, including zero and negative exponents. The factors have bases $1-2^{-j}>0$ and the empty product is one. For $s>0$ the lower bound here is $\log_2 s+1/2$. For $s\le0$ it is $1-4^{|s|}\sinh(|s|)$. At $s=0$ the sum is one.

- `DyadicSeriesClaim.best`. The natural-number version `series` is the sum above, and `offset` subtracts $\log s/\log 2$. Its lower limit at infinity is the greatest admissible constant in the uniform lower bound on $s\ge1$. The value of the totalized logarithm at zero plays no role.

- `DyadicSeriesClaim.improved`. For each positive integer the offset is strictly greater than its lower limit plus $1/(10s)$.

- `DyadicSeriesClaim.fluctuation`. Put $a=0.62949466975834344088$ and $b=0.62951249321033706246$. The lower limit lies in $(a,a+10^{-20})$ and the upper limit in $(b,b+10^{-20})$. In particular, the sequence converges to no real number.

The challenge states 4 proof obligations. Its placeholders are intentional. The solution imports the proof modules separately. Only `propext`, `Classical.choice` and `Quot.sound` are permitted. They express propositional extensionality, classical choice and soundness of quotients. The [statement map](formalization.yaml) records the correspondence with the paper, assumptions and items outside the formal proof.

## Verification

Use Lean 4.35.0 with the checked-in Lake manifest. Run the following from the directory containing `lakefile.toml`.

```sh
lake exe cache get
lake build Solution
lake build Challenge
```

## Sources and contributions

[Original question or sequence](https://mathoverflow.net/questions/94143/useful-lower-bound-on-an-infinite-sum) · [Earlier public record](https://github.com/lefttosolve2/open-math-agents/issues/162214#issuecomment-7689097047)

Hedonist asked the question. fedja suggested the base-two logarithm. sturdy4days gave general bounds in the earlier problem discussion. The periodic profile is related to probabilistic counting by Flajolet and Martin.

The probabilistic interpretation of the exponential comparison series goes back to [Flajolet and Martin](https://doi.org/10.1016/0022-0000(85)90041-8). [Flajolet, Gourdon and Dumas](https://doi.org/10.1016/0304-3975(95)00002-E) give background on harmonic sums. The question here is the best uniform offset for the original integer products and the size of their small oscillation.

The repository separates the initial estimate, the extension to all integers, the profile and the rigorous extrema. The accompanying paper also analyzes the next periodic term and provides an independent Hermite computation.

The linked paper and the code in this repository were developed together. The code reorganizes and extends the earlier development in the same account. It retains the external contributions and ports the earlier work to the stated toolchain. Priority for the result as a whole has not been established.

See also the [earlier standalone formalization](https://github.com/yxchen-leo/open-math-agents/tree/1e0b00a27e579d9b6144ba2142f3ad33ee980043/research/mo-94143) and the [detailed attribution](https://github.com/yxchen-leo/dyadic-series/blob/b7b3dd608f2795f9f49417e8384cd5c73475f283/docs/contributions.md).

OpenAI Codex (GPT-6) was used extensively in the research, proof development, formalization, computation, verification and writing. The human author and responsible maintainer is Chen Yanxi. The reported checking comprised machine verification and a Codex review of the statements against the manuscript. No independent human review or endorsement is claimed.

## License

The files in this snapshot are distributed under [Apache-2.0](LICENSE). See the [notice](NOTICE) and the [upstream notice](lean/UPSTREAM-NOTICE.txt). The separately linked paper is outside this distribution.
