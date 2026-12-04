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

[The quantified equivalence](../computability/pr-totality-pi2.elf)
uses pointwise certificates for both properties. A certificate
of (orall x,exists w,P(w,e,x)=0) produces totality evidence
for the image of (m(e)). In the reverse direction, any unary
program encoded by an actual output of (m(e)) gives the
universal witness property if it is pointwise total. Code
injectivity identifies such a program with the specialization
constructed by the compiler.

For each input (x), the forward conversion uses the witness at
(x) and totality of the primitive-recursive test to establish
termination of its minimization. The reverse conversion reads the
first accepted witness from a terminating minimization derivation.
Every totality certificate in this development supplies an actual
evaluation at every requested input. Every universal witness
certificate supplies an actual accepted witness at every requested
input. The scope is valid unary codes and zero sets of
primitive-recursive ternary tests.

Load `pr-totality-pi2-hardness.elf` and
`pr-totality-pi2.elf` after `pr-totality-pi2-membership.elf`
in that order.
