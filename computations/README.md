# Exact computations

The Hermite calculation in Section 5 encloses the periodic function on [1,2] and checks two witnesses. It uses integers in units of 2^(-160), rounding both endpoints outwards. The companion formal proof uses a different recurrence and interval subdivision.

The second test uses 17 positive integers to check the error bounds by exact interval arithmetic. To compute S, after 80 terms beyond the empty product we use the tail bound s/2^80. For the series G we sum scales y = 2^i x, with x in [1,2] and -21 <= i <= 5. At the low end, omitted terms are bounded by y^2 with total below 2^(-41). At the high end, y >= 64 gives y^3 <= exp(y/2), so the terms sum to at most 2^(-31). The product defining Q starts with an interval for the omitted factors of indices 6 and higher. Their combined loss is bounded by the geometric sum 2^(-64)/(1-2^(-64)). The doubling calculation for B starts from 1 <= B(u) <= 1+u, where u = x/2^50. The lines with three fields give s, the scaled difference and G, with the last two truncated down at seven places. The two enclosures for G prove the nonconstancy assertion in Section 4. The sample test is separate from the analytic proof for every positive integer.

From the repository root, use a regular Python interpreter with assertions enabled.

```sh
python -B scripts/check_computations.py
```

The script runs `finite.py` from this directory and compares its entire output with `expected.txt`.
