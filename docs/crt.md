# Constructive Chinese remainder theorem

[math/crt.elf](../math/crt.elf) proves the two-modulus Chinese remainder
theorem for positive coprime Peano moduli. Each result takes a checked
`nat-gcd` witness with value one. The residues may be arbitrary naturals.

- `nat-crt-solve` constructs a simultaneous solution.
- `nat-crt-unique` proves that any two simultaneous solutions are congruent
  modulo the product.
- `nat-crt-solve-bounded` returns the product and a solution strictly below
  it. `nat-crt-bounded-unique` proves that any two solutions in that range
  are equal.

The congruence judgment records which of its two arguments is obtained by
adding a multiple of the modulus to the other. The file checks reflexivity,
symmetry, transitivity, and weakening to a divisor of the modulus.

To construct a solution, the proof uses the Bézout equation with its
positive multiple on the left. Suppose it is `K = U*A = 1 + V*B`. For
residues `R` and `S`, write `B = b+1`, set `T = b*R + S`, and take
`X = R + K*T`. The shift from `R` is divisible by `A`, and the expansion
`X = S + B*R + (V*B)*T` shows the congruence modulo `B`. For the other
Bézout sign the construction swaps the moduli and residues. Normalization
then divides the solution by the product and keeps its remainder.

For uniqueness, both moduli divide the same absolute difference between
solutions. The scaled Bézout identity combines these divisibility
certificates into a witness that the product divides the difference.
Inside the canonical range, only a zero difference is possible.

The example queries check the solution 8 to the residues 2 modulo 3 and
3 modulo 5, and the canonical solution 0 when both moduli are 1. Load
after [prime-product.elf](../math/prime-product.elf), with its Euclidean
arithmetic dependencies.
