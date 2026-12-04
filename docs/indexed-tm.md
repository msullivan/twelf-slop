# Length-indexed Turing machines

`it-machine T S A` has `T` tapes, `S` transition rows, and `A`
tape symbols. `it-sttm S A` abbreviates the one-tape instance.
States and jump targets are natural numbers. A label beyond the
table stops at that label without changing the tape. Symbols have
type `fin A`, and each machine designates one of them as blank.

`it-table T A S` is a vector of `S` transition rows. Each row has
one level per tape and a vector of `A` branches at each level.
The symbols under the heads select a leaf, which either stops or gives
a next state and a vector of writes and motions. Each head can move
left or right or stay in place. A tape stores the scanned symbol between
two `fin-list A` lists of cells in nearest-first order. Moving past
the stored cells reads the designated blank.

The transition spine is shared with the legacy table names. Its cons
constructor increments the length index for a vector and leaves it at
zero for the legacy list view. Both use the same `asm-tick` interpreter
and retain exact numeric labels. `it-tick` wraps that interpreter for a
machine with a sized table and designated blank. `it-tick-build` and
`it-tick-unique` check that each configuration has a determined outcome.
[Core signatures](../computability/indexed-tm.elf) ·
[Determinism](../computability/indexed-tm-determinism.elf) ·
[Transition witnesses](../computability/indexed-tm-tick-build.elf)

The [direct binary compiler](indexed-tm-binary.md) converts a ternary
one-tape machine to a binary one. The [lambda compiler](indexed-tm-lambda.md)
accepts any sized one-tape machine. Both preserve and reflect halting
with a final-configuration encoding. The [multitape table conversion](indexed-tm-multitape.md)
connects the sized table view to existing multitape developments.
[Indexed multitape-to-single-tape compilation](indexed-tm-legacy-multitape.md)
covers ternary machines with zero as blank and encodes the complete
final source tape vector.
