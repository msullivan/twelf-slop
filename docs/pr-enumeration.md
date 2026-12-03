# Enumerating semidecidable sets of naturals

[Finite-stage enumeration](../computability/pr-enumeration.elf)
treats a unary partial-recursive program as recognizing an input
exactly when some evaluation terminates. The stage program is
primitive-recursive. It reads a pair consisting of an input and a
witness for the normal-form test of the recognizer. A stage returns
zero for no emission, or (x+1) to emit (x).

The forward theorem constructs a stage from every terminating
recognizer derivation. The back theorem supplies a recognizer
derivation for every positive stage result on the input encoded
by that result. Thus the range of emitted numbers is exactly the
recognized set. A set of numeric program codes fits the same
interface, without a requirement that every input code be valid.

Load `computability/pr-enumeration.elf` after
`computability/pr-normal-form.elf`. The checked theorems use
the empty LF context.
