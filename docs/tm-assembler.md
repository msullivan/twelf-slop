# Adding a length index to existing Turing tables

The legacy list view and the sized vector view share the same transition
spine, configuration type, and tick interpreter. `asm-reindex-build`
takes a legacy table with `N` rows and produces a sized table with
exactly `N` rows. On a legacy single-head instruction it puts the
symbol and motion into a one-element edit vector. It keeps the state
labels verbatim. In either view a missing row halts at that label.

`asm-reindex-unpack` forgets the size of a many-head table while keeping
the rows unchanged. `asm-reindex-tick-forward` and
`asm-reindex-tick-reflect` transfer one tick with the identical outcome.
`asm-reindex-halts-forward` and `asm-reindex-halts-reflect` preserve
the exact final configuration and tick count, including the stop.
[Table conversion](../computability/tm-reindex.elf) ·
[Execution correspondence](../computability/tm-reindex-correct.elf)
