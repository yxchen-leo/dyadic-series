"""Certified extremal values for the periodic correction in MO 94143.

Python 3.9+ standard library. Run with python finite.py.
All intervals are closed. Each endpoint is an integer in units of 2**-160.
Only integer arithmetic is used. See the paper for the analytic estimates.
"""
from functools import lru_cache

D = 1 << 160
UNIT = (D, D)
K, R = 13, 5
PLACES = 20
SCALE = 10 ** PLACES
LOW = 62949466975834344088
HIGH = 62951249321033706247


def check(condition, msg):
    if not condition:
        raise ArithmeticError(msg)


def up(a, b):
    return -((-a) // b)


def plus(a, b):
    return a[0] + b[0], a[1] + b[1]


def minus(a, b):
    return a[0] - b[1], a[1] - b[0]


def mulpos(a, b):
    check(a[0] >= 0 and b[0] >= 0, "mulpos expects positive intervals")
    return a[0] * b[0] // D, up(a[1] * b[1], D)


def divint(a, n):
    check(n > 0, "invalid integer divisor")
    return a[0] // n, up(a[1], n)


def divpos(a, b):
    check(a[0] >= 0 and b[0] > 0, "invalid interval quotient")
    return a[0] * D // b[1], up(a[1] * D, b[0])


def dyad(a, j):
    if j < 0:
        return divint(a, 1 << (-j))
    return a[0] << j, a[1] << j


def log_interval(x):
    # 2 atanh((x-1)/(x+1)), x in [1,2]. The omitted terms total
    # at most 3 (1/3)^81. x here and below is in units of 1/D.
    check(D <= x <= 2 * D, "log argument outside [1,2]")
    q = divpos((x-D, x-D), (x+D, x+D))
    q2 = mulpos(q, q)
    a = (0, 0)
    for j in range(40):
        a = plus(a, divint(q, 2*j+1))
        q = mulpos(q, q2)
    return 2*a[0], 2*a[1] + up(D, 3**80)


LOG2 = log_interval(2 * D)


def neg_exp_small(x):
    # Consecutive alternating Taylor sums through degrees 11 and 12.
    t = dyad((x, x), -K)
    check(0 <= t[0] <= t[1] <= D, "invalid small argument")
    term = p = UNIT
    for j in range(1, 12):
        term = divint(mulpos(term, t), j)
        p = minus(p, term) if j % 2 else plus(p, term)
    return p[0], p[1] + divint(mulpos(term, t), 12)[1]


@lru_cache(maxsize=None)
def value_and_slope(x):
    # Truncated function H = sum_{j=-K}^R p_j - R - log_2 x.
    # p_j = product_{ell=j}^R (1-exp(-2^ell x)).
    e = [neg_exp_small(x)]
    for _ in range(K + R):
        e.append(mulpos(e[-1], e[-1]))
    value = (-R*D, -R*D)
    slope = dp = (0, 0)
    p = UNIT
    for j in range(R, -K - 1, -1):
        z = e[j+K]
        a = minus(UNIT, z)
        dp = plus(mulpos(a, dp), mulpos(dyad(z, j), p))
        p = mulpos(a, p)
        value = plus(value, p)
        slope = plus(slope, dp)
    value = minus(value, divpos(log_interval(x), LOG2))
    slope = minus(slope, divpos(UNIT, mulpos((x, x), LOG2)))
    return value, slope


def scaled_slope(w, d):
    # w is a nonnegative dyadic width in units of 1/D, d can have either sign.
    return w*d[0] // (3*D), up(w*d[1], 3*D)


def enclose(a, b):
    # Cubic endpoint Hermite interpolation on [a,b]. Its Bernstein
    # coefficients enclose the interpolant by the convex hull property.
    fa, da = value_and_slope(a)
    fb, db = value_and_slope(b)
    w = b - a
    coeffs = (fa, plus(fa, scaled_slope(w, da)),
              minus(fb, scaled_slope(w, db)), fb)
    # |H^(4)| <= 21000, 21000/384 < 55. Add the uniform truncation error.
    err = up(55*w**4, D**3) + up(D, 10**24)
    return min(c[0] for c in coeffs)-err, max(c[1] for c in coeffs)+err


def certificate():
    value_and_slope.cache_clear()
    stack = [(D, 2*D, 0)]
    leaves = deepest = covered = 0
    while stack:
        a, b, depth = stack.pop()
        l, u = enclose(a, b)
        if LOW*D < l*SCALE and u*SCALE < HIGH*D:
            covered += b-a
            leaves += 1
            deepest = max(depth, deepest)
            continue
        check(depth < 60, "unresolved interval")
        m = (a+b)//2
        stack.extend([(a, m, depth+1), (m, b, depth+1)])
    check(covered == D, "incomplete dyadic cover")
    # Rational near-minimizer and near-maximizer, rounded down to dyadics.
    xm = 16393337362476138 * D // 10**16
    xp = 11591839018252066 * D // 10**16
    check(enclose(xm, xm)[1]*SCALE < (LOW+1)*D, "minimum witness failed")
    check(enclose(xp, xp)[0]*SCALE > (HIGH-1)*D, "maximum witness failed")
    print(f"PASS: {leaves} dyadic intervals, maximum depth {deepest}")
    print(f"0.{LOW} < min < 0.{LOW+1}")
    print(f"0.{HIGH-1} < max < 0.{HIGH}")


def series(s):
    """Enclose S by integer powers, with tail at most s*2**(-80)."""
    total = prod = UNIT
    for j in range(1, 81):
        n = ((1 << j) - 1)**s * D
        d = 1 << (j*s)
        factor = D-up(n, d), D-n//d
        prod = mulpos(prod, factor)
        total = plus(total, prod)
    return total[0], total[1] + (s << 80)


def correction(x):
    """Enclose the bilateral series G(x), x in [1, 2] on the grid."""
    # Start at the dyadic scale -50. Rounding is outward throughout.
    check(x % (1 << 50) == 0, "initial point not on grid")
    e = neg_exp_small(x >> (50-K))
    b = (D, D+(x >> 50))
    rows = {}
    for i in range(-50, 6):
        if i >= -21:
            rows[i] = e, b
        b = plus(UNIT, mulpos(minus(UNIT, e), b))
        e = mulpos(e, e)
    # For h>=6 the sum of missing defects is at most 2**(-63).
    q = (D-(D >> 63), D)
    total = (0, 0)
    for i in range(5, -22, -1):
        e, b = rows[i]
        y = dyad((x, x), i)
        term = mulpos(mulpos(y, y), mulpos(mulpos(e, q), b))
        total = plus(total, divint(term, 2))
        q = mulpos(q, minus(UNIT, e))
    # For i<=-22 use y**2, for i>=6 use exp(-y/2).
    return total[0], total[1] + (D >> 41) + (D >> 31)


def truncate(row):
    scale = 10**7
    n = row[0]*scale//D
    check(n*D < row[0]*scale <= row[1]*scale < (n+1)*D, "decimal bracket")
    return f"{n//scale}.{n%scale:07d}"


def samples():
    cases = (1, 2, 3, 5, 8, 15, 16, 31, 32, 64, 96, 255, 384, 512, 1000, 1024, 2048)
    residual = 0
    for s in cases:
        n = s.bit_length()-1
        x = (s*D) >> n
        log = plus((n*D, n*D), divpos(log_interval(x), LOG2))
        diff = minus(minus(series(s), log), enclose(x, x))
        scaled = (s*diff[0], s*diff[1])
        check(10*scaled[0] > D and scaled[1] <= 26*D, "comparison failed")
        g = correction(x)
        check(g[0] > 0, "correction is not positive")
        if s in (8, 32, 96, 384, 512, 2048):
            print(s, truncate(scaled), truncate(g))
        left, right = minus(scaled, g)
        residual = max(residual, s*max(abs(left), abs(right)))
    check(residual <= 640*D, "second-order estimate failed")
    print(f"First correction: {len(cases)} examples, ceiling of largest error bound")
    print(f"for s^2 |S(s)-log2(s)-F(s)-G(s)/s| = {up(residual, D)}")


if __name__ == "__main__":
    certificate()
    samples()
