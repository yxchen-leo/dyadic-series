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

3. Control the extrema with outward rounding. The paper uses Hermite interpolation, while the formal proof uses power series with a bound on the remainder. Expanding the factor differences one order further gives the periodic correction in the paper.

## Source sections

- [1. The best uniform bound](../paper/sections/01-bounds.tex)
- [2. The exponential products](../paper/sections/02-doubling.tex)
- [3. Comparison with the original series](../paper/sections/03-comparison.tex)
- [4. The first correction term](../paper/sections/04-first-correction.tex)
- [5. Enclosing the extreme values of the periodic function](../paper/sections/05-extrema.tex)
- [6. Formal verification and provenance](../paper/sections/06-verification.tex)

## Checking the result

The paper computation covers 173 dyadic subintervals, checks the two witnesses and proves distinct correction values at phases 1 and 3/2. The formal proof performs its own 131-leaf comparison.

Lean proves all conclusions of Theorem 1.1 for the stated integer domains, including the full interval of subsequential limits. It also proves (2.2) and both inequalities of Proposition 3.2. The example at s = 1 has a separate proof.

The periodic correction in Theorem 1.2 and the two scaled limits in Corollary 4.1 have proofs in Section 4. The [exact computations](../computations/README.md) enclose two values of the correction and test 17 finite examples. The uniform remainder estimate is analytic. This part is outside the Lean proof.

The [replication programs](../computations/README.md) document their inputs and methods. See [reproduction](reproducibility.md) for the checks on the Lean development and manuscript.
