# Finite actions of prime period

The input is a finite endomap on (n) bounded ordinals and a certificate
that applying it (p) times fixes every ordinal, where (p) is prime.
The proof uses this global period certificate directly. Every orbit is
either a singleton fixed point or a class of exactly (p) points.

[cyclic-orbit-power.elf](../math/cyclic-orbit-power.elf) defines the action
and period certificate. [cyclic-orbit-modular.elf](../math/cyclic-orbit-modular.elf)
proves that powers depend on their exponent modulo the period. If a
positive exponent below (p) fixes a point, that exponent has a modular
inverse, so the one-step action fixes the point.
[cyclic-orbit-collision.elf](../math/cyclic-orbit-collision.elf) uses this
fact to show that two equal images at different bounded exponents force
the source to be fixed.

[cyclic-orbit-classes.elf](../math/cyclic-orbit-classes.elf) constructs
the duplicate-free singleton or full orbit.
[cyclic-orbit-membership.elf](../math/cyclic-orbit-membership.elf) proves
that the computed list contains exactly the points reached by bounded
powers. [cyclic-orbit-partition.elf](../math/cyclic-orbit-partition.elf)
partitions the canonical finite domain by removing whole orbits.
Its closure invariant ensures that any orbit of a surviving point lies
entirely in the surviving list.

[cyclic-orbit-tally.elf](../math/cyclic-orbit-tally.elf) and
[cyclic-orbit-fixed.elf](../math/cyclic-orbit-fixed.elf) expose the following
checked results.

| Theorem | Claim |
| --- | --- |
| `cop-partition-tally` | Returns a duplicate-free list of fixed points, a count (q) of moving orbits, and the exact split (n=f+qp). |
| `cop-fixed-cover-read` | Every fixed point of the original domain belongs to the computed fixed list. |
| `cop-fixed-count-exact` | Computes the complete fixed list and a certificate that its complement's size is divisible by (p). |
| `cop-fixed-count` | Returns the congruence (fequiv npmod p) together with the fixed list. |
| `cop-second-fixed` | If (pmid n), a supplied fixed point yields a different ordinal and a proof that it is fixed. |

[cyclic-orbit-example.elf](../math/cyclic-orbit-example.elf) checks a
four-point map that swaps two points and fixes two. It computes the
two-step period certificate, exhibits the second fixed point, checks
both fixed codes, and exhibits a counterexample to period one.
