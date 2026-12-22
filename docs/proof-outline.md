# Proof outline

[Read the manuscript](../output/pdf/DyadicSeries.pdf) · [Original question](https://mathoverflow.net/questions/94143/useful-lower-bound-on-an-infinite-sum) · [Declaration index](theorem-map.md)

For an integer $s$, let

$$
S(s)=\sum_{k\ge0}\prod_{j=1}^k (1-(1-2^{-j})^s).
$$

The empty product is one. The series converges absolutely for every integer $s$. For every positive integer $s$, the difference $S(s)-\log_2 s$ is strictly larger than $c+1/(10s)$, where $c=0.62949466975834344088\ldots$ is the best additive constant. This constant is both the infimum and the limit inferior of the offset. Its limit superior is $0.62951249321033706246\ldots$, so the offset oscillates. The paper also gives a periodic first correction.

## Argument

1. Introduce an exponential product and sum the differences along successive doublings. The normalized offset tends to a continuous function on each dyadic phase.

2. For integer inputs compare the product factors one at a time. A term near the dyadic scale of the parameter gives a strict lower margin. Subsequences with a fixed limiting phase force the best constant.

3. Keep the first term in the expansion of each factor difference. The four error estimates sum to 633. This identifies the periodic correction and controls the error uniformly over all positive integer exponents.
4. Bound the two extreme values by Hermite interpolation. A separate power series argument gives the same enclosures.

## Source sections

- [1. The best uniform bound](../paper/sections/01-bounds.tex)
- [2. The exponential products](../paper/sections/02-doubling.tex)
- [3. Comparison with the original series](../paper/sections/03-comparison.tex)
- [4. The first correction term](../paper/sections/04-first-correction.tex)
- [5. Enclosing the extreme values of the periodic function](../paper/sections/05-extrema.tex)
- [6. Formal verification and provenance](../paper/sections/06-verification.tex)

## Checking the result

The Lean proof covers the Hermite calculation on 173 dyadic intervals and a second argument with 131 intervals. It gives strict bounds for the two correction values at phases 1 and 3/2, verifies the six table rows and proves both limiting assertions. The independent finite tests use 17 positive integers.

The [replication programs](../computations/README.md) document their inputs and methods. See [reproduction](reproducibility.md) for the checks on the Lean development and manuscript.
