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
