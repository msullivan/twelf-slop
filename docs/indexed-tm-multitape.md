# Indexing ternary multitape machines

Legacy `mt-table T` is the ternary multitape specialization of the
shared table syntax. `asm-reindex-build` converts an `S`-row table to
`it-table T 3 S`. Package the result with `tm-symbol/blank` to get
`it-machine T S 3`. The table has exactly the original rows. State
labels are naturals, so a jump beyond the end still stops at its
original address. [Shared table reindexing](tm-assembler.md)

Both views use the same configurations. `asm-reindex-halts-forward`
and `asm-reindex-halts-reflect` preserve the exact initial and final
state labels, the complete tape vectors, and the count of moving and
stopping ticks. The checked example moves to missing label two and
halts there with the written blank stored explicitly.
[Reindexing correctness and example](../computability/tm-reindex-correct.elf)

`asm-reindex-unpack` removes the length index of a many-head table
without changing its rows. The [indexed multitape compiler](indexed-tm-legacy-multitape.md)
uses this interface before running the marked-word single-tape
compiler.
