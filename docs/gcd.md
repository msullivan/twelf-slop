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

## Bézout's identity

[math/bezout.elf](../math/bezout.elf) proves `nat-gcd-bezout`. Given any
Euclidean run returning `G` on `A` and `B`, it constructs natural
coefficient magnitudes `U` and `V` and one of these equations.

- `G + V * B = U * A`
- `G + U * A = V * B`

Equivalently, `G` is a signed integer linear combination of `A` and `B`.
The two sign cases give the whole identity using only natural addition and
multiplication. At a Euclidean step `A = R + Q * B`, the proof scales this
equation by the coefficient of `R` and adds the resulting quotient term to
both sides of the recursive identity. `nat-bezout-witness` combines the gcd
algorithm and coefficient construction to produce both witnesses on all
closed inputs. Load this file after [gcd.elf](../math/gcd.elf).

## Euclid's lemma

[math/prime-product.elf](../math/prime-product.elf) extends the gcd and
Bézout development. `nat-prime-factor` proves that every divisor of a
prime is either one or the prime itself. A trial-division certificate
rules out proper factors of size at least two.

`nat-prime-product` proves that if a prime `P` divides `A * B`, then
`P` divides `A` or `P` divides `B`, returning the corresponding
multiplication witness. The gcd of `A` and `P` is either `P` or one.
In the latter case, scaling the Bézout equation for `A` and `P` by
`B` expresses `B` as the difference of two multiples of `P`. Load
this file after [bezout.elf](../math/bezout.elf).
