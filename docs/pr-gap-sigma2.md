# Constructive Σ₂ completeness of the witnessed-gap index set

## Membership

[The membership theorems](../computability/pr-gap-sigma2-membership.elf)
use the fixed primitive-recursive Kleene witness test from the
totality development. At a valid unary program code (e), the
following conditions have checked conversions in both directions:

- There is a scalar input (x) at which every evaluation of
  the encoded program is refuted.
- There is a scalar input (x) at which every proposed witness
  (w) is rejected by the fixed test (T(w,e,x)).

The conversions preserve (x). The rejection certificate
refutes any proposed zero result. For primitive-recursive
tests it also gives an actual positive evaluation at every
requested (w). A witnessed gap carries its missing scalar.
The separately defined refutation of pointwise totality acts
on a proposed family of terminating evaluations.

Load `pr-gap-sigma2-membership.elf` after
`pr-totality-pi2.elf`. All checked theorems use the empty LF context.

## Hardness

[The reduction](../computability/pr-gap-sigma2.elf) reuses the
primitive-recursive map that specializes minimization of a
ternary test (P(w,e,x)) at the parameter (e). If some scalar
(x) rejects every witness, the image code denotes a unary
program with a gap at (x). Conversely, for a
primitive-recursive (P), a gap of any program encoded by an
actual output of the map gives a scalar where (P) rejects every
witness. The proof uses code injectivity to identify the image
program and preserves the particular missing input.

A witnessed gap refutes pointwise totality by applying the
proposed family of evaluations at the recorded scalar.
Likewise, a specific input with universal rejection refutes a
universal supply of accepted witnesses for the same test.

Load `pr-gap-sigma2.elf` after `pr-gap-sigma2-membership.elf`.
