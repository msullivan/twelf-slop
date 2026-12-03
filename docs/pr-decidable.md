# Recognizability, its complement, and decidability

[Witness specialization](../computability/pr-decidable-witness.elf)
constructs a binary primitive-recursive test for every unary
partial-recursive recognizer. The test fixes the recognizer's
numeric code and packs the candidate as a singleton argument
tuple. The two checked directions convert a terminating recognizer
application into an accepted witness and an accepted witness into
a terminating recognizer application on the same candidate.

Load `computability/pr-decidable-witness.elf` after the normal-form
and enumeration signatures. All checked theorems use the empty
LF context.
