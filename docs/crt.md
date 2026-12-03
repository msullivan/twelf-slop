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

## Finite families

[math/crt-list.elf](../math/crt-list.elf) extends the theorem to any
finite list of positive moduli with pairwise coprimality certificates.
Each list entry stores a modulus predecessor and a residue.

- `nat-crt-list-solve` computes the product and the canonical solution.
  It returns a strict range proof and a congruence certificate for every
  entry.
- `nat-crt-list-unique` proves congruence of arbitrary solutions modulo
  the list product. `nat-crt-list-bounded-unique` gives equality when
  both solutions lie below the product.

The recursion combines the tail solution with the head residue using
the two-modulus solver. Coprimality of the head with each tail modulus
implies coprimality with their product. For the latter implication,
`nat-crt-coprime-mul` rules out any prime divisor of a nonunit gcd by
Euclid's lemma. The empty list has product one and canonical solution
zero. Load after [crt.elf](../math/crt.elf) and
[factorization-unique.elf](../math/factorization-unique.elf).

## Checked entry point

[math/crt-decision.elf](../math/crt-decision.elf) computes the pairwise
coprimality certificates itself. `nat-crt-list-compute` takes any finite
list of positive moduli and natural residues. It returns either a
canonical solution or a witness that locates two moduli with nonunit
gcd. A separate total theorem proves that such a witness contradicts a
pairwise coprimality certificate. The failure result concerns the
coprimality precondition of this solver.

The example queries check the canonical solution 5 for the moduli 2, 3
and 1 with residues 1, 2 and 5. They also check rejection of a list with
moduli 2 and 4. Load after [crt-list.elf](../math/crt-list.elf).

## Modular inverses

[math/crt-inverse.elf](../math/crt-inverse.elf) gives a constructive
invertibility theorem. For positive `A` and `M` with gcd one,
`nat-crt-inverse-bounded` computes the unique inverse of `A` modulo
`M` in the range from zero through `M-1`. It solves the simultaneous
congruences zero modulo `A` and one modulo `M`, then divides the
canonical solution by `A`. `nat-crt-inverse-implies-coprime` proves the
converse, and `nat-crt-inverse-unique` gives uniqueness modulo `M` for
all representatives. A bounded uniqueness theorem yields equality.

The total entry point `nat-crt-invert` computes the gcd itself and
returns either a bounded inverse or the computed nonunit gcd. A
negative theorem checks that a nonunit gcd rules out inverses. The
example queries check that 3 is its own inverse modulo 5, and that
modulus one gives canonical inverse zero. Load after
[crt-decision.elf](../math/crt-decision.elf).

## Arbitrary pairs of positive moduli

[math/crt-general.elf](../math/crt-general.elf) applies to all positive
modulus pairs. The compatibility criterion is that the requested
residues agree modulo the gcd. `nat-crt-general-compatible` derives
this condition from any solution. `nat-crt-general-solve` constructs
a canonical solution from a compatibility certificate.

The construction divides both moduli and both residues by the gcd.
The reduced moduli are coprime, and the division remainders of the
residues agree. The two-modulus coprime solver works on the quotients.
The proof then scales the result by the gcd, adds the common remainder,
and normalizes modulo the least common multiple.

`nat-crt-lcm-compute` constructs the positive least common multiple
for any two positive moduli. `nat-crt-lcm-multiples` proves it is a
common multiple, and `nat-crt-lcm-least` proves it divides every common
multiple. The file proves uniqueness of solutions modulo this period
and equality of solutions in the canonical range.

The raw-input theorem `nat-crt-general-compute` calculates both
remainders modulo the computed gcd. It returns either the canonical
solution with its congruence and bound certificates or a witness
that identifies two distinct remainders. The refutation theorem
`nat-crt-incompatible-refute` proves that the latter case admits no
solution. The example queries check the solution 9 for the moduli
4 and 6 with residues 1 and 3, and refute the residues 1 and 2.
Load after [crt-inverse.elf](../math/crt-inverse.elf).

## Arbitrary finite systems

[math/crt-general-list.elf](../math/crt-general-list.elf) folds the
general two-modulus solver over a list of any positive moduli.
`nat-crt-list-general-compute` is total on closed lists. A success
returns a bounded solution, the period, and all congruence witnesses.
A failure gives a conflict whose checked refutation rules out a
solution of the entire system.

`nat-crt-list-period-multiples` and `nat-crt-list-period-least` show
that the period is a common multiple of all the moduli and divides
every common multiple. If a solution exists, then any two solutions
are congruent modulo the period, and every natural congruent to a
solution modulo the period is itself a solution.
`nat-crt-list-period-bounded-unique` states uniqueness below the period.

The example queries solve the system with moduli 2, 4 and 6 and residues
1, 1 and 3, obtaining 9. Changing the first residue to zero gives
a checked conflict. Load after [crt-general.elf](../math/crt-general.elf).

## Modular arithmetic algorithms

[math/crt-modular.elf](../math/crt-modular.elf) proves that addition
and multiplication respect congruence, and that a common coprime
multiplier can be cancelled modulo a positive modulus. It also
implements two modular exponentiation algorithms.

- `nat-crt-powmod-witness` reduces after each multiplication, taking
  a unary exponent.
- `nat-crt-binary-powmod-witness` implements square-and-multiply
  on a binary exponent. It uses one squaring per bit and one additional
  multiplication per set bit, with reduction after each operation.

The correctness theorems show that each result lies below the modulus
and is congruent to ordinary natural exponentiation. The agreement
theorem checks that both algorithms return the same canonical value
when the binary exponent denotes the unary exponent. Queries check
that 2 to the fifth power and 2 to the thirteenth power both have
remainder 2 modulo 5. Load after [crt-general.elf](../math/crt-general.elf).
