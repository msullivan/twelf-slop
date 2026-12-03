# Euclidean greatest common divisors

[math/gcd.elf](../math/gcd.elf) implements the Euclidean algorithm on Peano
naturals. The base case returns the first input when the second input is zero.
With a positive second input, division produces the remainder and the
algorithm recurs on the divisor and remainder.

- `nat-gcd-witness` proves existence for all pairs of closed naturals. The
  bounded implementation starts with fuel equal to the second argument.
  The remainder bound ensures that every recursive call needs one less unit
  of fuel.
- `nat-gcd-unique` proves that two runs on the same inputs return equal results.
- `nat-gcd-common` proves that the result divides both inputs.
- `nat-gcd-greatest` proves that every common divisor divides the result.
  Together these theorems characterize greatest common divisors in the
  divisibility order, including the convention that the gcd of zero and zero
  is zero.

The `nat-factor D N` judgment means that `N = Q * D` for some natural `Q`.
This definition allows zero to divide zero. `nat-factor-step` and
`nat-factor-unstep` establish the invariance of common factors through a
Euclidean step. The signature also includes a concrete check that the gcd of
six and four is two.

Load [nat.elf](../math/nat.elf), [prime.elf](../math/prime.elf),
[euclid.elf](../math/euclid.elf), and [gcd.elf](../math/gcd.elf) in that order.
