# Polynomial time on one tape and many tapes

The development uses the deterministic tape models in [multitape.md](multitape.md)
and the natural-coefficient polynomial expressions from
[reductions.md](poly-reductions.md). One tick is one application of the
machine transition relation, including the final stop. The length of a
binary input is its bit count. A stored blank and a cell under a head each
contribute to the tape footprint.

## Polynomial simulation from an encoded input

`computability/poly-time-bound.elf` connects the exact bounds of the
multitape compiler to the polynomial syntax. At fixed arity `N`, with
initial footprint `S` and `M` moving multitape ticks, the native bound
is the polynomial

```text
F * (M + 1) * B(N, S + N*M)
B(N, C) = 3*C + 8*N + 8 + N*(3*C + 3*N + 12)
F = 10 * (12 + 3)
```

`pt-exact-envelope` builds an evaluation of the exact simulator cap.
`pt-run-envelope` replaces `S` and `M` by any polynomial envelopes in a
shared input length and proves that the resulting polynomial still bounds
the actual ternary run. Both use the observed run, whose tick count is
unique.

`computability/poly-time-language.elf` defines ordinary multitape inputs
starting at state zero. The first tape holds a binary word at the left
edge, followed by an explicit blank, and all other tapes initially have
one blank cell. `pt-source-input-size` proves that the start footprint
is exactly the binary input length plus the arity, including the empty
word. A decision is the bit under the first tape head at halt. Zero
rejects and one accepts.

`pt-encode-episode` builds a ternary halting execution from each certified
multitape decision and keeps the same answer. The ternary run starts from
the compiled encoding of the ordinary multitape input. Its final tape
codes the complete source tape vector, including the first head's answer.
The running-time certificate for this episode covers the simulator ticks.

## Size and construction helpers for the initial encoding

`computability/poly-time-input-size.elf` constructs the canonical
unpadded native input and evaluates its physical width exactly. For
a word of length `n` and arity `N`, the native tape has
`14 * (n + 2*N + 3)` represented cells, including the root, left
guard and segment delimiters. `pt-sized-input` supplies the encoding
relation used by the native compiler together with the exact
natural-coefficient polynomial value.

`computability/poly-time-initialize-primitives.elf` provides two timed
native subroutines for initialization. A compiled fixed emitter writes
a prescribed sequence of cells into the blank left region, taking one
tick per emitted cell. A directional binary sweep crosses a prefix of
bits up to an explicit blank, using one tick per crossed bit and
preserving the bits.

`computability/poly-time-initialize-trim.elf` supplies a native phase
that scans a nonempty binary buffer right of a blank pivot, erases its
rightmost bit, and moves back to the unchanged pivot with that bit
recorded in its control state. `computability/poly-time-initialize-buffer.elf`
packages that phase for an ordinary binary word and proves that
`pt-buffer-trim` uses exactly `2*n+2` moving ticks on an `n`-bit
buffer. The shorter word and all cells left of the pivot are preserved.
`computability/poly-time-initialize-round.elf` verifies that changing
the trim's continuation preserves its path and clock, and that a
reverse sweep restores the order of crossed cells while retaining a
new tail. `computability/poly-time-initialize-layout.elf` checks the
branch and sweep lookups that select an ordinary data code or a head
marker depending on whether any raw input remains.
`computability/poly-time-initialize-phase.elf` executes one whole
round up to the writer. It crosses the already encoded bits, shortens
the raw buffer by one bit, and returns to the boundary in the state
for that bit's writer. It preserves the existing encoded prefix and
accounts exactly for both cross-prefix sweeps, the trim and the
handoffs.

`computability/poly-time-initialize-block.elf` and
`computability/poly-time-initialize-writers.elf` compile and execute the
four guarded symbol writers with their continuation states. Each
writer emits exactly one 14-cell native block and uses two further
moves to hand control back at the same boundary.
`computability/poly-time-initialize-context.elf` tracks the existing
encoded blocks while the raw buffer changes.
`pt-raw-step` extends the encoded prefix by one correct block.
`pt-raw-loop`, in `computability/poly-time-initialize-loop.elf`, consumes
the remaining raw bits, proves the final native payload codes the
predicted marked word, and enters the supplied finalizer. The exact
tick count is recorded by a recurrence over the remaining word length
and current encoded width. `pt-loop-envelope` bounds that recurrence
quadratically for a fixed initial encoded width.

The finalizer emits the root and left guard and moves the head to the
root. The bootstrap prepares the blank work-tape segments, starts the
loop on nonempty words, and supplies a marked blank head on empty input.
`pt-initializer-run`, in `computability/poly-time-initialize.elf`, covers
the complete native initializer from ordinary binary input. It
produces the exact tape representation expected by the simulator,
with erased raw cells retained as blank padding. That padding is
allowed by the native codec. `pt-init-budget-schema-build` chooses a
fixed quadratic polynomial for the initializer, and
`pt-init-budget-use` bounds every witnessed run by it.

## Executable readout

`computability/poly-time-readout.elf` supplies a ternary table that
scans the exact tape left by the compiler. It walks the guarded one-hot
blocks until it encounters the first tape's head marker. It halts with
the correct raw bit under its head and preserves all tape contents.
`pt-readout` proves this for either decision, starting the reader at
state zero on the simulator's final tape. If the final explicit source
footprint is `Sfinal`, the readout takes at most
`14 * (Sfinal + N + 2)` ticks.

`computability/poly-time-readout-bound.elf` substitutes the growth
bound `Sfinal <= S + N*M` and gives one polynomial for the sum of the
simulator's and reader's ticks. `pt-encode-readout-episode` witnesses
both native runs with the same shared tape and preserves the raw
source decision.

The table and execution lemmas in `computability/poly-time-sequence-table.elf`
and `computability/poly-time-sequence-run.elf` bound the source states,
redirect stops, and execute a two-tick handoff that preserves the exact
tape. `computability/poly-time-linked.elf` uses that handoff to put the
simulator and reader into a single native table. `pt-linked-run` runs that
table from the encoded input, preserves the raw decision bit, and bounds
the complete execution by the sum of the simulator and readout budgets
plus one tick.

## From a raw-input single tape to many tapes

`computability/poly-time-embedding.elf` uses the embedding described in
[multitape-one.md](multitape-one.md). `pt-embed-timed` proves that each
moving single-tape tick corresponds to one moving multitape tick and
that the stop corresponds to the stop. `pt-embed-episode` starts from
the ordinary word and blank work tapes, preserves the decision and
retains the same polynomial at every positive multitape arity.

## Polynomial-time invariance on literal binary input

`computability/poly-time-raw.elf` links the literal-input initializer to
the simulator at its fixed compiled entry address, then runs the native
decision reader. The wrapper and outer handoff together take three
additional ticks beyond the initializer and linked simulator budgets.
`pt-raw-build` constructs a single table from a witnessed multitape
compilation. `pt-raw-invariance` preserves the accept or reject bit on
the same literal word and gives a fixed polynomial in that word's binary
length. This polynomial includes initialization, simulation, readout,
and all handoffs.

Together with the exact-cost reverse embedding, this gives both
directions for every positive finite arity. `pt-raw-change-arity` gives
the witnessed transformation between any two such arities.

## Decision certificates

`computability/poly-time-class.elf` defines `pt-single-p`, `pt-multi-p`
and `pt-encoded-p` as certificate families for a fixed machine and one
polynomial for all binary inputs. Their pointwise witnesses contain an
answer, a halting run and a bound. The total theorems `pt-embed-witness`
and `pt-raw-witness` map the ordinary-input witnesses at each word.
`pt-encode-witness` gives the separate encoding-only interface. The corresponding
episode theorems retain the answer in the result type.

`computability/poly-time-clocked.elf` gives an executable single-tape
polynomial clock on ordinary binary words. Its outcomes distinguish
a binary decision, a halt on blank, and a timeout. `pt-clock-complete`
and `pt-clock-sound` relate its bit outcomes to decision episodes. A
fixed program can certify decision of every word by a total Twelf
theorem over word inputs. `pt-clocked-all-words` demonstrates that
interface for the four-tick program accepting every binary word.

## Three-phase single-tape sequencing

`pt-three-phase-build` links three fixed native tables into one. The first
and third phases begin at their state zero and the middle phase can begin
at any specified state. `pt-three-phase-run` joins counted runs that agree
on the two handoff tapes, preserving the original input tape and final
output tape. Each handoff tape has an explicitly represented cell to the
right of its head. The linker uses this cell for a two-move handoff that
restores the exact tape before entering the next phase.

The linked run takes the sum of the three phase tick counts plus four.
Each handoff replaces a stop tick with two moves, and the middle phase's
entry wrapper contributes two more moves. `pt-three-phase-poly-bound`
adds the three component cost polynomials and four to bound the linked
execution. A checked example starts the middle phase at state two and
joins three one-tick runs in seven ticks.
[`poly-time-three-phase.elf`](../computability/poly-time-three-phase.elf)

Load the linker after `poly-time-raw-entry.elf` and
`poly-time-bound.elf`.
