# Compiling indexed ternary multitape machines

`asm-reindex-unpack` erases the length index from an indexed multitape
table to obtain an `mt-table T` with the same rows. Both views use
the same configuration and tape data. The shared tick and halting
correspondence preserves the exact numeric endpoint and tick count.
[Table reindexing and proof load order](tm-assembler.md)

## Indexed multitape to indexed single-tape compilation

`irm-sttm-build` takes the table of a ternary indexed machine whose blank
is `fin/z` and emits a ternary `it-sttm L 3` for the output table's actual
length `L`. It removes the input table's length index, runs the
marked-word multitape compiler, and reindexes the resulting
single-tape table by its length.

`irm-sttm-encode` builds a target configuration for any source
configuration. `irm-sttm-preserve` and `irm-sttm-reflect` relate the
halts in both directions. Their output witness relates the complete
final source tape vector to the actual final single tape.
[Indexed compiler and correctness](../computability/indexed-tm-flatten-ternary.elf)

Load `indexed-tm-flatten-ternary.elf` after
`tm-reindex-correct.elf` and `multitape-to-turing-build.elf`.
