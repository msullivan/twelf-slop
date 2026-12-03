# Constructive Π₂ completeness of unary totality

## A fixed witness predicate

[Π₂ membership](../computability/pr-totality-pi2-membership.elf)
constructs a fixed primitive-recursive test (T(w,e,x)). For a
valid unary code (e), an accepted witness (w), meaning
(T(w,e,x)=0), gives an evaluation of the encoded program at (x).
An evaluation also produces such a witness. The test packs the
scalar argument into a singleton tuple and calls the checked
Kleene witness predicate. In particular, every totality
certificate gives an accepted witness at every scalar input.

Load `pr-totality-pi2-membership.elf` after
`pr-totality-unrecognizable.elf`. Theorems use the empty LF context.

## Hardness under primitive-recursive many-one maps

[The uniform compiler](../computability/pr-totality-pi2-hardness.elf)
takes a valid ternary test code and a numeric parameter (e). It
forms the numeric code for minimization and uses the existing
numeric specializer to fix (e). Fixing the test code in this
compiler gives a unary primitive-recursive map (m). For each
(e), its result is a valid unary program code.

The two pointwise directions convert evaluations of the compiled
program and accepted witnesses for the original test at the
same parameter and scalar input. Load
`pr-totality-pi2-hardness.elf` after `pr-totality-pi2-membership.elf`.
