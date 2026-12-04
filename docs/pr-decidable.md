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

## Dovetailing complementary recognizers

[The numeric dovetailer](../computability/pr-decidable-dovetail.elf)
tests both primitive-recursive witness predicates at each
candidate witness number. Unbounded minimization chooses the
first number accepted by either test. The resulting object
program returns one for the first recognizer and zero for the
second, and the corresponding answer certificate contains a
terminating evaluation of that source recognizer.

The exhaustiveness certificate supplies a terminating
application of at least one recognizer at every input.
It gives totality of the compiled decider. The disjointness
certificate refutes the existence of two terminating
applications on the same input. It makes a yes answer
exclude the second recognizer and a no answer exclude the
first. The two certificates give the constructive content
of taking the recognizable sets to be complements.

Load `pr-decidable-dovetail.elf` after
`pr-decidable-witness.elf`.

## The converse and exact answers

[The characterization](../computability/pr-decidable-characterization.elf)
shows that every actual dovetail evaluation returns a certified
Boolean, even on an input for which exhaustiveness was not
supplied. On inputs accepted by one side of a disjoint pair, the
decider returns exactly that side's Boolean.

Conversely, take any unary partial-recursive program with a
terminating Boolean answer at every input. The positive recognizer
terminates exactly when the program returns one. The negative
recognizer terminates exactly when it returns zero. The four
conversion theorems check both directions for both recognizers.
Determinism proves that the recognizers cannot both terminate on
one input. The assumed total Boolean answer supplies a terminating
application of one recognizer at each input. This covers
arbitrary numeric predicates, including predicates on numeric
program codes.

Load `pr-decidable-characterization.elf` after
`pr-decidable-dovetail.elf`.
