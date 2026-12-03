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

The census splits an assignment frame on each free bit and evaluates
the resulting complete assignments. It returns a natural model
count and a finite range of that size. Each rank yields an accepted
native certificate, every accepted certificate yields a rank, and
the two uniqueness theorems identify the word at a rank and the rank
of a word. The count is unique for a fixed frame and formula. The
enumeration is exhaustive. Closed queries check four assignments
for the empty formula with two declared variables and one assignment
for a positive unit clause with one declared variable.
[Certificate census and ranks](../computability/sat-packed-native-census.elf)
