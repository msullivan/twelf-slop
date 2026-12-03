# Verifying packed CNF with a bit certificate

The input is the standalone packed CNF word from
[the SAT tableau development](cook-levin.md). The certificate supplies
one bit per declared variable in order of the zero-based indices. The
arity header uses a run of 1 bits followed by 0. Formula and clause
lists use 1 for a cons and 0 for the end. Literals use a sign bit and a
unary variable index followed by 0.

`logic/sat-packed-verifier.elf` defines the verifier on these two bit
streams. It checks the certificate length against the arity header,
then scans each literal, clause and formula. Reading a unary index
advances the assignment cursor to the designated bit. The traversal
counts both advancing and returning the cursor. Each other input
bit is visited once. The acceptance rule requires consumption of the
whole packed word.

`logic/sat-packed-verifier-correct.elf` proves that a successful
traversal parses the packed formula and computes the existing CNF
evaluation. `sv-verification-sound` turns a true evaluation into a
model of the standalone word. `sv-verification-complete` turns a model
into an accepting binary certificate.

`logic/sat-packed-verifier-bound.elf` proves that every completed
verification, including one that evaluates to false, has a certificate
of length at most the packed input length and charges at most twice
that length in cursor visits. `sv-packed-np-witness` combines the model
translation with these bounds. The singleton clause v0 accepts
certificate 1 and rejects certificate 0 in nine visits.

`logic/sat-packed-verifier-input.elf` also gives total raw header and
literal decoders. They distinguish malformed input from valid
decodings and are complete on the corresponding scan proofs.

The total raw evaluator in `logic/sat-packed-verifier-total.elf`
rejects malformed words, wrong certificate lengths, out-of-range
variables, trailing input, and false assignments. Its clause and
formula parsers use the body length as a depth bound.
`sv-judge-complete` proves this bound cannot run out on an accepting
traversal, and `sv-judge-sound` derives satisfiability from a true
result. The checked examples include a missing arity delimiter and
both shorter and longer certificates.

`logic/sat-packed-verifier-runtime-input.elf`,
`logic/sat-packed-verifier-runtime.elf`, and
`logic/sat-packed-verifier-polynomial.elf` count the raw evaluator's
cursor moves, tag dispatches, and body-length pass even on a rejecting
execution. `sv-judge-runtime` bounds total work by the fixed cubic
polynomial `sv-judge-poly` in the packed word length alone.
`sv-packed-clocked-witness` gives a short accepting certificate for
every model together with that bound. Native Turing table ticks have
a separate cost model.

## Native scanner subroutines

`computability/sat-packed-native-index.elf` and
`computability/sat-packed-native-index-run.elf` implement unary variable
lookup as a deterministic two-tape table. On a valid scan, the formula
head remains on the suffix, the entire certificate tape including the
head position is restored, and the final control state records the
looked-up bit. The run uses exactly one more moving tick than the
abstract scan, followed by its stop tick.

`computability/sat-packed-native-header.elf` verifies a separate
native two-tape arity scanner with the same two additional ticks. It
leaves the formula head on the body and restores the certificate
head. Both native scanners use an explicit blank to the left of the
certificate.

## Native verifier table

`computability/sat-packed-native-control.elf` defines a fixed
two-tape controller with arity checking, indexed assignment reads,
Boolean accumulators for clauses and formulas, and distinct accepting
and rejecting terminal states. The lookup, scans, and formula files
link individual controller transitions to the native table.

`sv-controller-run` in `computability/sat-packed-native-verifier.elf`
realizes every completed streaming traversal in that table and proves
a tick bound of four times the packed word length plus two, including
the final stop tick. The final state records the Boolean value, and the
certificate tape returns to its original contents and head position.
`sv-native-packed-witness` constructs a binary certificate and an
accepting native run for every model of the standalone packed word.
The checker runs the singleton positive-literal example through the
native table.

`computability/sat-packed-native-stop.elf` proves that malformed header,
literal, clause and formula scans reach a native rejecting halt. The
reflection file extends this to every false raw evaluator execution,
including trailing input and complete false evaluations.
`sv-native-packed-sound` uses the total evaluator and deterministic
native halting to show that any native accepting run on raw formula
and certificate tapes yields a model. These results give a verifier
with the linear acceptance deadline and a certificate no longer than
the packed word. The paired theorems `sv-native-clocked-complete` and
`sv-native-clocked-sound` identify the resulting native language with
standalone packed satisfiability. Soundness runs the proof-producing
evaluator in `logic/sat-packed-verifier-evidence.elf` internally, so
callers provide only the clocked acceptance witness. The cubic bound
for every raw evaluator execution counts abstract cursor work.

`computability/multitape-clock.elf` defines a total fuel evaluator for
any native multitape table. Its fuel counts every moving tick and the
final stop tick. `computability/sat-packed-native-clock.elf` applies
it to arbitrary raw packed words and guesses under the same linear
deadline. The checker runs the singleton example to acceptance and
a truncated header to rejection. The fuel evaluator also returns a
timeout when the deadline is exhausted.
