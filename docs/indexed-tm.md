# Length-indexed Turing machines

`it-machine H T S A` has `T` tapes, `S` transition rows, and `A`
tape symbols. `it-sttm H S A` abbreviates the one-tape instance.
The motion index `H` selects `it-stays/allowed` or `it-stays/forbidden`.
States and jump targets are natural numbers. A label beyond the
table stops at that label without changing the tape. Symbols have
type `fin A`, with zero as blank.

`it-table H T A S` is a vector of `S` transition rows. Each row has
one level per tape and a vector of `A` branches at each level.
The symbols under the heads select a leaf, which either stops or gives
a next state and a vector of writes and motions. Each head can move
left or right. Only `it-stays/allowed` permits a stationary write.
A tape stores the scanned symbol between two `fin-list A` lists of
cells in nearest-first order. Moving past the stored cells reads zero,
so execution is defined over nonempty alphabets.

The binary, ternary, and multitape table names abbreviate specializations
of this vector. They use the same interpreter and retain exact numeric
labels. `it-tick-build` constructs the next outcome of any configuration,
and `it-tick-unique` proves that outcome is unique.
[Core signatures](../computability/indexed-tm.elf) ·
[Determinism](../computability/indexed-tm-determinism.elf) ·
[Transition witnesses](../computability/indexed-tm-tick-build.elf)

The [direct binary compiler](binary-single-tape.md) converts a ternary
one-tape machine to a binary one. The [lambda compiler](indexed-tm-lambda.md)
accepts any sized one-tape machine. Both preserve and reflect halting
with a final-configuration encoding.
[Indexed multitape-to-single-tape compilation](indexed-tm-legacy-multitape.md)
accepts arbitrary nonempty source alphabets. The direct simulator encodes
all source tapes as marked segments on one tape and follows the source
decision tree. Alphabet reduction to ternary runs afterward.

[Single-tape stay elimination](indexed-tm-stay-elimination.md) compiles
any nonempty alphabet to the left/right-only policy over the same
alphabet and preserves and reflects halting.
