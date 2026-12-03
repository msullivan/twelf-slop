# Native packed SAT certificates

The fixed clocked native verifier accepts a certificate word exactly
when that same word encodes a satisfying assignment. The reverse
theorem preserves the supplied bits and aligns the decoded header
and body with the specified CNF. Each satisfying assignment has
one encoding, and each accepted encoding has one assignment.
Thus the correspondence is between distinct literal certificate
words and distinct assignments, independently of the number of
proofs witnessing acceptance or clause truth.
[Native certificate correspondence](../computability/sat-packed-native-certificate.elf)

This concerns verification of an already serialized CNF. A
parsimonious Cook–Levin compiler additionally needs a proof relating
source computations to satisfying assignments of its emitted formula.
