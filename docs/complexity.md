# Multitape simulation costs

[The footprint judgments](../computability/multitape-cost-footprint.elf)
count the explicitly represented cells of a source configuration.
Each tape contributes its left stack, right stack, and scanned cell.
Explicit blanks contribute to this count. Implicit blanks beyond the
stored boundary contribute when a move materializes them.

- `mc-move-size` bounds one tape's growth by one cell per write and
  motion, including stay.
- `mc-tick-size` bounds a moving tick of an `N`-tape machine by at
  most `N` additional cells in total.
- `mc-halts-size` constructs a checked proof that the final footprint
  of any halting derivation with `M` moving ticks is at most the
  initial footprint plus `M * N`. The stop leaves the footprint
  unchanged.

These bounds hold for every finite arity and all initial tape
representations. The judgments use Twelf's empty-world totality
checker. Load the footprint signature after `multitape.elf` and
`graph-finite.elf`, alongside their prerequisites. The second
dependency supplies arithmetic monotonicity and transitivity.

The compiler's complete running-time bound requires quantitative
bounds on the lengths of its native scan, edit, insertion, and
rewind paths in terms of the current footprint.

## Execution counts

[The time judgments](../computability/multitape-cost-time.elf) count a
moving path by its number of transitions, and a halting run by those
transitions and the final stop. Joining a moving prefix to a halting
suffix adds their exact counts.

`mc-ternary-time-lower` proves that a halting run for a compiled
ternary machine takes at least as many ticks as the corresponding
source execution, counting the final stop on both sides. The proof
follows the compiled path for each source move and uses the explicit
initial transition in each simulation fragment. Native halting time
uniqueness transfers the bound to any halting derivation from the
compiled initial configuration.

Load the time signature after the footprint signature and
`multitape-to-turing.elf`.

## Native segment operations

[The scan proof](../computability/multitape-cost-scan.elf) counts
exactly one rightward move per cell through the segment separator
and one stop at the selected exit. `mc-scan-segment-time` applies
this formula to every halting derivation from the encoded starting
configuration. The proof uses uniqueness of the enlarged-alphabet
machine's halting time, which is also checked in the time signature.

[The insertion proof](../computability/multitape-cost-insert.elf)
gives the exact cost `2 * K + 3` for a suffix of `K` stored cells.
The carry and rewind each traverse the suffix once. The remaining
three ticks handle the exterior blank, restore the anchor, and
stop. `mc-insert-observed-time` applies the count to any halt of
the insertion macro on that input.

Load these signatures after the time signature. The scan signature
uses the marked-segment scan table, and the insertion signature
uses the marked-word insertion table.

## Marked representation size

[The word-width proofs](../computability/multitape-cost-word.elf)
relate the compiler's relative segment encodings to their source
footprints. With source footprint `S`, arity `N`, and an
arbitrary encoded suffix of width `T`, the assembled word has
exact width `S + N + T`. There is one separator per tape. The
split relation for a traversed segment proves that the width of the
prefix and the width of the untouched suffix add to the whole.

Load the word-width signature after the scan and insertion
signatures. It uses the `mw-segments` relation in the verified
multitape compiler.

## Assembled read phase

[The linking proofs](../computability/multitape-cost-link.elf)
show that relocation preserves the tick count, and that the bridges
into and out of a local table each take exactly two ticks. The local
table's stop is replaced by its exit bridge.

[The read-sweep proof](../computability/multitape-cost-read.elf)
applies these results inside the assembled simulator. For a source
footprint of `S` explicit cells on `N` tapes, the linked path from
the first reader to the selected action leaf takes exactly
`S + 5*N` moves. Each tape contributes one separator and four
bridge moves. This counts the whole read phase and leaves the
subsequent execution of the selected action separate.

Load the linking and read signatures in that order after the word-width
signature.

## Rewind and final stop

[The rewind proof](../computability/multitape-cost-rewind.elf) gives
exactly `K + 3` moving ticks to rewind across a traversed prefix of
width `K` and re-enter at the root marker. The three ticks beyond
the prefix length handle the marker and the guard transfer.

[The source stop proof](../computability/multitape-cost-stop.elf)
constructs the actual final native halt and certifies its exact time.
A missing source state is compiled to the common stop and costs one
tick. An explicit stop in a found row costs `2*S + 6*N + 5` ticks
for source footprint `S` on `N` tapes. That count includes entry,
the full read phase, rewind, and the final stop.

Load the rewind and stop signatures after the linked read proof.

## Local edit time

[The edit proof](../computability/multitape-cost-edit.elf) constructs
the native halt for each motion and counts its ticks exactly. Let
`P` be the width of the emitted segment, including its separator.
Staying costs `P + 1` ticks and shifting to an existing cell costs
`P + 3`. Extending at the right edge costs `P + 2*K + 5`.
Extending at the left edge costs `P + 2*K + 3`. In the extension
cases `K` is the width of the marked word strictly after the old
head cell and includes the remaining segments and the end cell.

Load the edit proof after the scanner, insertion, word-width, and
linking signatures.

[The linked edit sweep](../computability/multitape-cost-edit-sweep.elf)
relocates each edit into the assembled machine and counts the two
bridges at its boundaries. The linked edit costs three more ticks than
its isolated run. The sweep's exact budget records the input suffix,
emitted width, and cost for each edit, and adds their running times.

## Exact simulation time

[The moving tick proof](../computability/multitape-cost-move.elf)
counts entry, read, both rewinds, re-entry for editing, and the
edit sweep in the actual compiled machine. Its budget connects
the exact rewind widths to the before and after footprints.

[The run proof](../computability/multitape-cost-run.elf) composes
these moving paths with the exact stop proof. `mc-mp-native-time`
produces a native halting execution and an exact elapsed tick
count for any halting source run, together with the component
budgets and the source move count.

## Polynomial upper bound

[The upper-bound proof](../computability/multitape-cost-bound.elf)
bounds the time for every source tick at a common footprint ceiling.
For `N` tapes and ceiling `P`, `mc-tick-cap` gives the cap

```text
B(N, P) = 3*P + 8*N + 8 + N*(3*P + 3*N + 12).
```

An edit sees only the current segment and the remaining suffix. Its
emitted width is at most that input suffix's width plus one, and an
edge insertion walks across its suffix in both directions. The proof
uses these bounds for each linked edit and adds both rewinds,
the read sweep, and the two entry ticks. The same cap covers the
final stop.

If the source starts with explicit footprint `S` and makes `T`
moving ticks, `mc-mp-native-upper` constructs a halting
expanded-alphabet execution taking at most `(T + 1) * B(N, S + N*T)`
ticks, including the stop. For any fixed arity this is
`O((T + 1) * (S + T + 1))`.

[The ternary corollary](../computability/multitape-cost-ternary.elf)
composes that bound with the finite-alphabet encoder's
[linear time overhead](alphabet-cost.md). The intermediate
alphabet has 12 symbols, so the ternary run costs at most
`150 * (T + 1) * B(N, S + N*T)` ticks. The proof constructs
a ternary execution and uses deterministic elapsed time to
give the same bound for any observed halting execution
from that encoding.
