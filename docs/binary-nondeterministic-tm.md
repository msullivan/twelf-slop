# Binary nondeterministic single-tape machines

A machine has two finite transition tables over the usual ternary
single tape. At each tick, a binary choice selects the corresponding
table's action at the current state and scanned symbol. A missing row
behaves as it does in the deterministic model and stops. Acceptance
requires a halt at the designated accepting state.
[binary-nondeterministic-tm.elf](../computability/binary-nondeterministic-tm.elf)

A literal choice word lists the selected bits in execution order,
including the bit selecting the final stop. The total replay function
distinguishes an exact halt, running out of choices before a stop, and
stopping while choices remain. For a fixed configuration and choice
word, two replay derivations have the same result.

The certificate theorems recover the exact chosen ticks from a
successful replay, and record the exact trace of any nondeterministic
halting run. A run with `k` moves has a trace of `k+1` bits. Under
a moving bound `B(n)`, an accepting run on the canonical binary tape
exists exactly when a literal choice certificate of length at most
`B(n)+1` replays to that accepting state and consumes its entire word.
[binary-nondeterministic-certificates.elf](../computability/binary-nondeterministic-certificates.elf)

The fixed two-tape verifier puts the original machine tape on lane zero
and a literal choice word with an explicit final blank on lane one.
Its launch state is the original address plus two. Each source move
updates the original tape and advances the choice tape by one bit.
The branch bit selecting the designated source stop moves the machine
to state one, where it checks that the next cell on the choice tape
is blank. A successful run with `k` source moves has exactly
`k+1` native moves followed by one stopping tick.
[binary-nondeterministic-native-forward.elf](../computability/binary-nondeterministic-native-forward.elf)

The reflection theorem checks the reverse implication on the actual
native halt. Exhausting the choice tape stops at a simulation row, and
unused choices after a designated source stop go to the rejecting state.
A halt at the native accepting state therefore recovers the entire
literal trace. Its moving count equals the number of consumed choice
bits.
[binary-nondeterministic-native-reflect.elf](../computability/binary-nondeterministic-native-reflect.elf)

The polynomial comparison uses separate canonical binary tapes for
input and certificate. The existential certificate length and the
native moving time are each bounded by `B(n)+1`. The forward theorem
constructs both witnesses from original acceptance within `B(n))
moves. The reverse theorem recovers the original bound from the actual
native moving count. This comparison ends at a two-tape verifier.
[binary-nondeterministic-native-certificates.elf](../computability/binary-nondeterministic-native-certificates.elf)

The single-tape simulation fixes one ternary table and entry for the
deterministic verifier. Its split-launch encoder takes the two native
tapes and produces their exact compiler representation. The forward
theorem executes that representation with a polynomial bound that
includes the final stopping tick. The reverse theorem recovers the exact
literal branch word from a certified reflected accepting halt.
[binary-nondeterministic-single-split.elf](../computability/binary-nondeterministic-single-split.elf)

This interface retains the observation of the source halt. The generic
multitape compiler's final tape encoding contains the source tapes and
erases the source control state, so acceptance in this interface uses
the reflected state. The split-launch encoder is a checked construction
of an LF witness. It supplies the encoded input to the ternary simulator.

`bsp-initialize` starts a fixed native splitter with the combined
Cook–Levin tape on lane zero and a blank lane one. It walks over the
input, copies the certificate to lane one while erasing its original
cells, restores the separator, and rewinds both tapes. Its outputs
encode the original binary input and certificate on separate tapes,
with a checked relation to the canonical tapes accounting for the
explicit blanks left by the sweeps. For input length `n` and
certificate length `k`, it uses exactly `2n+3k+7` moves followed by
one stop.
[binary-nondeterministic-input-splitter.elf](../computability/binary-nondeterministic-input-splitter.elf)

The blank-padding simulation preserves both directions of multitape
halting and its exact moving count. The combined-launch theorems use
it to run the branch verifier on the splitter's physically emitted
tapes and recover exact branch replay from an accepting verifier halt
on those tapes. The proof carries two native runs with an exact tape
handoff. The splitter uses `2n+3k+7` moves and the verifier uses `k`
moves for a successful `k`-bit choice word.
[multitape-blank-padding.elf](../computability/multitape-blank-padding.elf)
[binary-nondeterministic-split-handoff.elf](../computability/binary-nondeterministic-split-handoff.elf)

The single-tape front end can also locate the separator and the right
boundary directly from the canonical combined launch. It leaves the
data and certificate untouched and reaches the right boundary in
exactly `n+k+2` moving ticks, including when either segment is empty.
The resulting tape positions are inputs to a potential in-place
encoder.
[binary-nondeterministic-single-front.elf](../computability/binary-nondeterministic-single-front.elf)

The framed binary writer executes the existing variable-length native
encoding loop with an arbitrary suffix beyond its raw delimiter.
Its output records the new marked context, one erased blank per
consumed bit, and the unchanged suffix. It uses the original exact
loop budget. This is a writer subroutine for the combined launch.

The frame-crossing lemmas execute supplied eastward and westward
sweep rows across an intervening binary segment. They preserve both
delimiters and restore the input in its original order after a westward
return. Each pass takes `n+1` moves for a segment of length `n`.

The framed round has an extra east sweep and four return sweeps for
the four digit and head cases of the encoder. The checked east sweep
and trim stage preserves the original input while shortening a
positive certificate buffer by one bit. The count is
`(n+1)+(2k+2)` moves from the left delimiter of the framed input.

A complete framed round compiles four guarded writers, trims one
certificate bit, restores the input, and adds the matching encoded
data or head block. It accounts for the sweep across the growing
encoded prefix, the certificate trim, both traversals of the original
input, and the block writer and handoffs.
[binary-nondeterministic-single-round.elf](../computability/binary-nondeterministic-single-round.elf)

Iterating the framed round yields the complete marked certificate
context with the original input still available to encode. The
path's count is the sum of the individual round budgets.
[binary-nondeterministic-single-loop.elf](../computability/binary-nondeterministic-single-loop.elf)

The fixed raw bootstrap materializes a terminating blank for the
certificate, chooses its empty or nonempty writer, and returns to the
left boundary. For input length `n` and certificate length `k`, it
uses exactly `2n+2k+7` moves and preserves the original bit sequences.
[binary-nondeterministic-single-bootstrap.elf](../computability/binary-nondeterministic-single-bootstrap.elf)

After certificate encoding, the handoff scans the existing encoded
prefix to inspect the raw input's first cell. It restores that
prefix and selects the corresponding input writer, preserving all
bits. A prefix of width `W` costs exactly `2W+6` moves.
[binary-nondeterministic-single-input-handoff.elf](../computability/binary-nondeterministic-single-input-handoff.elf)

The complete certificate stage has a fixed table and runs directly
from the canonical combined tape. Its exact output context holds the
same marked certificate segment as the multitape compiler's split
launch, followed by the unchanged raw input and erased certificate
buffer. The clock includes its bootstrap, stream writer and framed
loop.
[binary-nondeterministic-single-cert-stage.elf](../computability/binary-nondeterministic-single-cert-stage.elf)

The linked initializer runs as one fixed ternary single-tape machine
from the canonical combined launch. It encodes the two original
literal words as separate tapes in the simulator representation, with
a prepended blank acceptance lane. The result includes the exact
native halting clock across all stages and the compiler's marking
witness for that tape.
[binary-nondeterministic-single-launch.elf](../computability/binary-nondeterministic-single-launch.elf)

The initializer clock has a fixed polynomial envelope in any common
bound on the two word lengths. It counts one guarded block per marked
cell, prices each framed round at the maximum growing prefix width,
and accounts for the fixed marker and root writes. Substituting the
certificate policy gives a fixed polynomial in the original data
length for every permitted certificate.
[binary-nondeterministic-single-clock-bound.elf](../computability/binary-nondeterministic-single-clock-bound.elf)

## Physical two-symbol source tapes

`binary-alphabet-nondeterministic-embedding.elf` and
`binary-alphabet-nondeterministic.elf` define a version with exactly two tape
symbols, where zero is also the exterior blank. Each step selects one of two
actual binary table rows. The adapter lets both ternary zero and ternary blank
represent physical zero, duplicates the corresponding read action, and uses
ternary blank for physical zero writes.

`bna-halts-forward` and `bna-halts-back` transport a halting branch trace in
both directions. They preserve the literal choice word, including its final
stop choice, and leave the move count and state addresses unchanged.
`bna-literal-accept-forward` and `bna-literal-accept-back` give both directions
for polynomially bounded acceptance, measured against the length of the
literal physical payload. On launch the head is at the first payload bit or
at zero for an empty payload. A physical input protocol that needs to
distinguish trailing payload zeros from exterior zeros can use the paired
wire representation from the binary reducer as its literal payload.

`binary-alphabet-nondeterministic-frame.elf` constructs the canonical launch
for that paired protocol. The same physical tape satisfies both the source
machine's literal launch interface and the binary reducer's logical word
decoder. Its explicit payload has twice the logical length. The first two
zero cells after that payload supply the terminator, including an implicit
exterior zero where needed.

## Actual binary Cook–Levin reduction

`binary-alphabet-nondeterministic-sat.elf` constructs a physical two-symbol
reduction table for a physical nondeterministic source and an arbitrary
polynomial moving cutoff. For logical input W, the source reads the paired
payload E. The reduction table reads a binary frame encoding E because its
simulated reduction expects E as its literal input. The source cutoff is
evaluated at the length of E. A separate polynomial bounds the reducer in
the length of its own physical input frame.

`bna-sat-word` produces an actual halt and its indexed packed SAT word.
`bna-sat-forward` and `bna-sat-back` prove both directions of acceptance
equivalence. `bna-sat-output` exposes the physical tape, packed-word decode,
exact tick count, and bound.

`binary-alphabet-nondeterministic-sat-traces.elf` retains the exact tableau
from that actual reduction and pairs each bounded physical branch-choice
word with a literal satisfying-model word. The correspondence is total in
both directions, and both words determine each other uniquely. The final
stop bit belongs to the branch word, so identical actions from the two
branch tables still count as separate choices.

`binary-alphabet-nondeterministic-count.elf` builds the source count
independently of SAT. At a configuration it counts each branch bit's
accepting suffixes and sums the two counts. A stop contributes one at the
accepting state, while a move consumes one unit of the moving cutoff.
The ranking theorems enumerate exactly the bounded accepting branch words,
once each. The concrete zero-fuel example counts two distinct stops at the
accepting entry when both branch tables are empty.

`binary-alphabet-nondeterministic-sat-count.elf` turns the exact trace
bijection into numerical equality. `bna-sat-counted-output` returns the
physical reduction result and both exhaustive censuses at one natural count.
The source census starts on the canonical paired launch and uses the source
moving cutoff. The assignment census uses the exact formula encoded in the
halt tape's packed word. Either branch bit can count as the final stop, even
when the two bits select identical actions.

## Shared physical input

The paired source representation treats the second terminal zero as
exterior tape. The binary compiler materializes that zero. The padding
theorems in `binary-alphabet-nondeterministic-padding.elf` and
`binary-alphabet-nondeterministic-count-padding.elf` carry exact branch
words, moving counts and accepting-path censuses in both directions across
such exterior-zero changes.

`bna-shared-input-build` constructs a single concrete tape with the
compiler's block encoding and the padded physical source launch. It
certifies its exact length, two cells per logical input bit plus two terminal
zeros. The timed linker and clock in the two `shared-link` and
`shared-clock` signatures compose a padded native expansion with its
consumer without changing the packed word. Their envelope is four times the
sum of both phase envelopes and one handoff tick, all evaluated at the
measured physical length.

The unconditional shared-frame interface is in
`binary-alphabet-nondeterministic-shared-standard.elf`.
`bna-standard-program-build` fixes the binary table before seeing its
input. `bna-standard-word` runs it from the same concrete tape as the
two-symbol nondeterministic source and returns the exact packed SAT output
and common count. The first phase expands the logical word on the simulated
ternary tape. The second phase uses the verified literal reducer. The
polynomial clock includes both phases, their actual handoff, and binary
simulation.

`bna-shared-sat-forward` and `bna-shared-sat-back` give the two directions
for bounded source acceptance on that very physical launch tape.
`bna-standard-input` decodes the common initial tape back to the logical
word. `bna-standard-output` exposes the binary halt with its exact count of
machine ticks and clock at the measured input frame length. The shared
source cutoff is still evaluated at the payload length, counting two cells
per logical bit and excluding the terminal zeros.
