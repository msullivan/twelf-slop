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
