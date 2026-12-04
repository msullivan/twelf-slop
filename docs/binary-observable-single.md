# Observable acceptance on the ternary single tape

The observable verifier places its marker on the first of three tapes. The
single-tape compiler encodes those three tapes in order. For each binary
machine, source entry and accepting address, `bms-program-build` fixes one
ternary table and entry before the input and certificate are known.

`bms-split-launch` gives an exact initial encoding with the isolated blank
marker followed by the original data and choice tapes. The launch is split
across those source tapes. The resulting native tape already contains their
guarded binary encoding.

The halt observation is a physical read at index 21 in the right stack,
where index 0 refers to the immediate neighbor of the root guard. The
remainder of the root block contains 13 bits. The marker-head block begins
with its guard. Its bit at index 7 distinguishes the marked one from the
marked blank. `bms-output-read` checks this position from the actual
`mp-ternary-output` witness, and `bms-stack-read-unique` proves the read is
single-valued. Ordinary data and certificate cells occur after the first
lane and may vary freely.

A certificate of length at most `P(n)+1` gives starting footprint at most
`n+P(n)+4`. Accepting source executions use at most `P(n)+2` moving
multitape steps, including the marker write. Applying the existing compiler
envelope at arity three gives the fixed polynomial `bms-split-clock P F`,
where `F` is the compiler factor. `bms-split-forward` supplies an actual
counted ternary halt within this polynomial whose physical read is one.
`bms-physical-back` takes an exact split encoding, any actual ternary halt
from it with a one at that position, and the literal bounded certificate.
It reconstructs accepting binary replay on that same certificate.
For the converse on a supplied actual run, `bms-physical-forward` takes
accepting replay and any halt starting from the exact encoding and proves
that the same physical cell is one.
For any actual halt from the exact encoding, `bms-observe` classifies the
same cell as zero with rejection or one with native acceptance.

Load these files after `binary-nondeterministic-single-split.elf` and
`binary-nondeterministic-marker-runs.elf`, in this order:

1. `computability/binary-nondeterministic-marker-single.elf`
2. `computability/binary-nondeterministic-marker-readout.elf`
3. `computability/binary-nondeterministic-marker-single-runs.elf`

## Native readout postlude

Load `computability/binary-nondeterministic-marker-postlude.elf` after
these three files and the counted sequencing library. `bmr-build` fixes
the reader table. `bmr-postlude` starts it at state zero on the actual
simulator halt tape. It walks right 22 cells, takes one left step to its
branch-specific stop state, then stops. The observed bit remains
immediately right of the final head. The standalone halt takes 24 ticks
and exits at state 23 for zero or state 24 for one.

`bmr-linked-build` and `bmr-linked-run` append the reader to a supplied
native phase, retaining its start address and adding 25 ticks in total.
`bmr-clock-bound` extends any bound for that phase by the same constant.
The linked lemma takes the simulator's actual halt and its observed
physical bit, so it can be used with a front end that prepares the exact
split launch.

## Clock for every bounded certificate

Load `computability/binary-nondeterministic-marker-total-clock.elf` after
the split run proof and the native verifier's stopping cases.
`bma-native-run` simulates every finite literal replay, including exhaustion
and early stops with unused choices. The two-tape run takes at most one
moving tick per supplied choice. `bma-split-run` allows one more moving tick
for the marker, then applies the same ternary clock `bms-split-clock P F` to
every certificate of length at most `P(n)+1`. Its result provides an actual
counted ternary halt and the physical acceptance or rejection bit.
`bma-encoded-run` gives the same bound and observation starting from a
caller-supplied exact encoding, including encodings with exterior padding.
The resulting execution is indexed by that starting tape.

The fixed raw controller links the native initializer, marked
simulator, and marker reader into one ternary table. For every
literal certificate within the policy's bound, it halts on the
canonical combined tape and leaves the simulator's binary marker
beside the final head. Its exact linked clock adds initialization,
simulation, 24 marker-reader ticks, and four handoff ticks. A physical
one at any actual halt recovers an accepting replay for those same
literal words.
[binary-nondeterministic-raw-controller.elf](../computability/binary-nondeterministic-raw-controller.elf)

The raw controller's exported policy clock combines the proved
initializer envelope, the marked simulator bound and its fixed
readout allowance. For each permitted literal certificate, a checked
native execution returns an evaluation of that polynomial on the
original input length and a bound on the actual joined ticks.
[binary-nondeterministic-raw-controller-clock.elf](../computability/binary-nondeterministic-raw-controller-clock.elf)

The assembled controller has fixed designated rejecting and
accepting state addresses. The relocation proof preserves the
postlude's two distinct adjacent exits and identifies the actual
final state with the physical result bit.
[binary-nondeterministic-raw-controller-exits.elf](../computability/binary-nondeterministic-raw-controller-exits.elf)

At exact policy length, the designated-exit interface used by
Cook–Levin agrees in both directions with accepting replay on the
same certificate. The forward theorem constructs a native run to
the fixed accepting address and supplies its polynomial moving-tick
bound. The reverse theorem recovers the original literal words and
replay from any witness accepted at that address.
[binary-nondeterministic-raw-controller-cook-levin.elf](../computability/binary-nondeterministic-raw-controller-cook-levin.elf)

The normalized compilation accepts arbitrary source certificates of
length at most its original policy. Its Cook–Levin verifier reads
exactly `P(n)+1` padded bits and has a fixed designated exit and
polynomial clock. Both directions recover the original bounded
literal certificate and accepting binary-machine replay.
[binary-nondeterministic-raw-controller-normalized.elf](../computability/binary-nondeterministic-raw-controller-normalized.elf)

The composed Cook–Levin reduction is a fixed polynomial-time
ternary single-tape program. Its native halt writes the ordinary
packed SAT word on the same tape. That exact word is satisfiable
if and only if the original bounded binary-literal machine has
an accepting replay. The result also exposes the actual halting
run, ordinary output witness, and evaluated reduction clock.
[binary-nondeterministic-raw-controller-sat.elf](../computability/binary-nondeterministic-raw-controller-sat.elf)

The final language interface takes the original binary machine's
polynomial moving-time bound. The certificate policy adds one bit
for the stopping transition. Both directions refer directly to
`bn-accepts` on the original literal input and packed SAT on the
ordinary word actually written by the reducer.
[binary-nondeterministic-raw-controller-language.elf](../computability/binary-nondeterministic-raw-controller-language.elf)

## Deterministic polynomial time embeds into binary nondeterministic time

A total literal single-tape polynomial-time decider compiles to a
fixed binary nondeterministic recognizer with its adapted native table
in both choice arms. The adapter reads the original scanned zero or
one and routes to distinct rejecting and accepting exits. Its handoff
also works at an implicit blank to the right, materializing just that
blank and preserving the scanned answer. The adapter adds three
stop-inclusive ticks, so the binary moving-time bound is the original
stop-inclusive polynomial plus two. The forward theorem constructs an
accepting run, and the reverse theorem uses deterministic halting
uniqueness to recover the corresponding original accepting decision.
[poly-time-binary-np.elf](../computability/poly-time-binary-np.elf)

The fixed complement adapter returns to the original answer cell
after flipping its bit. It preserves literal input conventions and
adds exactly four stop-inclusive ticks, including the padded handoff.
The pointwise decision theorem works from a total checked source
decider, and reflection identifies every actual complemented decision
at the same word with the opposite source answer.
[poly-time-complement.elf](../computability/poly-time-complement.elf)

Literal polynomial-time deciders are closed under deterministic
polynomial-time reduction preimages. One fixed native table runs
the transducer and then decides its actual intermediate word. It
preserves the target decision even for an empty intermediate word
and carries the standard composed clock plus one handoff tick.
The reverse theorem recovers the exact emitted intermediate word
and the matching target decision from any actual combined answer.
[poly-time-reduction-preimage.elf](../computability/poly-time-reduction-preimage.elf)

## Conditional collapse from a literal SAT decider

A total literal polynomial-time decider for packed SAT, with
soundness and completeness for the packed SAT language, supplies a
fixed literal polynomial-time decider for every bounded binary
nondeterministic machine in this development. The composition uses
the actual single-tape Cook–Levin output, interprets its trailing
blanks as padding, and runs the SAT decider on that same physical
tape. The output length is bounded from the measured native time and
initial footprint. Forward acceptance, reflection, and pointwise
total decisions are checked.
[poly-time-sat-collapse.elf](../computability/poly-time-sat-collapse.elf)
[poly-time-sat-collapse-output.elf](../computability/poly-time-sat-collapse-output.elf)
