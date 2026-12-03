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
