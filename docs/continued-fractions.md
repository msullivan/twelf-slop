# Continued fractions of positive rationals

A regular continued fraction is a nonempty sequence of natural quotients.
The first entry may be zero when a tail follows. Every tail entry is
positive, and the last entry of a sequence with a tail is at least two.
A positive integer is represented by a single positive entry. This
convention excludes the alternate trailing-one expansion.

- [math/continued-fraction.elf](../math/continued-fraction.elf) extracts
  the quotients from the Euclidean gcd derivation, including the final
  exact division. `nat-cf-positive-witness` constructs the sequence and
  verifies its canonical form. `nat-cf-trace-unique` proves uniqueness
  for fixed numerator and denominator. Dividing within a tail starts with
  the previous divisor and a strictly smaller positive remainder, so
  every subsequent quotient is positive. If that division is exact,
  its quotient is at least two.
- The same file evaluates a sequence from right to left. The terminal
  entry `q` yields `q/1`. Prepending `q` to a tail valued at `X/Y`
  yields `(Y + q*X)/X`. `nat-cf-reconstruct-positive` produces positive
  evaluated numerator and denominator and a common positive multiplier
  that gives back both original operands exactly.
- [math/continued-fraction-equivalent.elf](../math/continued-fraction-equivalent.elf)
  proves that scaling both operands by a positive natural scales all
  remainders while keeping every quotient. Cross multiplying therefore
  makes the expansion independent of the input representation.
  `nat-cf-value-coprime` verifies that evaluation gives a relatively
  prime pair. `nat-cf-from-value` turns the evaluation of a canonical
  sequence back into its Euclidean quotient trace.
  `nat-cf-canonical-unique` then proves that any two canonical sequences
  evaluating to the same rational value are equal.
- [math/continued-fraction-rat.elf](../math/continued-fraction-rat.elf)
  connects the positive-natural trace to the existing `rat/frac`
  representation. `rat-cf-normalize` constructs a canonical sequence,
  its positive reduced evaluation, and a `rat-eq` derivation to the
  original fraction. `rat-cf-unique` compares expansions of equivalent
  positive fractions.

Checked examples expand both `7/5` and `14/10` to `[1; 2, 2]`, expand
`2/5` to `[0; 2, 2]`, and expand `1/1` to `[1]`. The normalization
query reconstructs `14/10` as `7/5`.

Load the first file after `gcd-complexity.elf`, the equivalence file after
the first file and `crt-general.elf`, and the rational connection after
the equivalence file and `rat.elf`.

## Convergents

[math/continued-fraction-convergents.elf](../math/continued-fraction-convergents.elf)
computes convergents by scanning quotients from left to right. If the
previous and current pairs are `(u, v)` and `(p, q)`, quotient `a` gives
the next pair `(u + a*p, v + a*q)`. The initial pairs are `(0, 1)` and
`(1, 0)`.

- `nat-cf-conv-agrees` verifies that both coordinates of the final
  convergent equal the coordinates from right-to-left evaluation.
  `nat-cf-conv-previous-value` verifies that, for a sequence with a
  tail, the preceding pair equals evaluation of the prefix formed
  by dropping the last quotient.
- `nat-cf-conv-det` checks that the determinant `p*v - u*q` of
  the final adjacent pair is either +1 or −1. The cross-product
  witnesses express these signs over naturals by making one product
  exactly the successor of the other. Every recurrence step flips
  the sign, starting from +1 for the seeds. The two new products
  share the same offset, `(a*p)*q = p*(a*q)`, and exchange the
  roles of the old products.
- `nat-cf-conv-certificate` returns the adjacent pair, its
  evaluation evidence, and the alternating determinant certificate
  for any closed quotient sequence. The queries check that
  `[1; 2]` ends with `1/1` and `3/2` with determinant +1 and that
  `[1; 2, 2]` ends with `3/2` and `7/5` with determinant −1.

Load the convergent module after `continued-fraction.elf` and
`crt-general.elf`.

## Exact distances and bracketing

[math/continued-fraction-brackets.elf](../math/continued-fraction-brackets.elf)
checks the exact distance between consecutive convergents `u/v` and
`p/q` with positive denominators. `nat-cf-adjacent-distance`
returns the positive rational `1/(v*q)` and identifies the higher
endpoint from the determinant sign. A gap certificate records the
difference of the cross products as its numerator and the product
of the endpoint denominators as its denominator.

For any proper prefix of length at least two of a canonical finite
sequence, `nat-cf-prefix-bracket` verifies the positive denominators
of the two consecutive convergents and the full value `N/D`. It
constructs the width and the exact positive errors on both sides.
If the remaining tail evaluates to `X/Y`, the proof first obtains
`N = X*p + Y*u` and `D = X*q + Y*v`. The error from `u/v` has
magnitude `X/(v*D)`, and the error from `p/q` has magnitude
`Y/(q*D)`. Both are strictly smaller than the width by positive
rational cross-product comparisons. The determinant sign alternates,
so the newest convergent is the upper endpoint for even prefix lengths
and the lower endpoint for odd prefix lengths.

`nat-cf-step-nested-window` verifies that any next positive quotient
places the new convergent strictly inside the old interval and flips
the determinant sign. The initial integer convergent is below any
proper continuation by `nat-cf-first-gap`. The final convergent
equals the full value by `nat-cf-conv-agrees`.

The queries bracket `7/5` between `1` and `3/2`, with the newest
convergent above the target, and `3/5` between `1/2` and `1`, with
the newest convergent below it. Each interval has width `1/2` and
the exact endpoint errors are `2/5` and `1/10` in the corresponding
order. Load the bracket module after `continued-fraction-convergents.elf`
and `continued-fraction-rat.elf`.
