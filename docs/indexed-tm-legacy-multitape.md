# Erasing bounds from indexed ternary multitape machines

The reverse bridge applies to indexed ternary machines whose designated
blank is `fin/z`. `irm-table-build` decodes the table vector to a legacy
`mt-table T` and returns an `irm-table` correspondence.
`irm-table-length` certifies one legacy row per vector entry. Every
finite state, including a transition target, becomes its natural
ordinal. With zero states the table is empty and there is no indexed
configuration. `irm-config-build` keeps the same tape vector, including
all explicit blanks, and changes only the state representation.
[Table and configuration erasure](../computability/indexed-tm-legacy-multitape.elf)

| Closed-world total judgment | Inputs | Result |
| --- | --- | --- |
| `irm-tick-erase` | Table correspondence, configuration correspondence, indexed tick | Legacy tick and corresponding outcome |
| `irm-tick-lift` | Table correspondence, configuration correspondence, legacy tick | Indexed tick and corresponding outcome |
| `irm-halts-erase` | Table correspondence, initial configuration correspondence, indexed halt derivation | Corresponding legacy final configuration and halt derivation, with an equal tick count |
| `irm-halts-lift` | Table correspondence, initial configuration correspondence, legacy halt derivation | Corresponding indexed final configuration and halt derivation, with an equal tick count |

The counted correspondence includes the final stopping tick. The
example crosses an implicit tape boundary with explicit stored blanks
and halts in two ticks in both models.
[Execution correspondence](../computability/indexed-tm-legacy-multitape-correct.elf)

Load `indexed-tm-legacy-multitape.elf` and then
`indexed-tm-legacy-multitape-correct.elf` after the multitape assembly
aliases and `tm-assemble-correct.elf`. The erasure uses the shared scan
and tape-edit proofs, the assembler's row-count relation, and its
shared tick-count witness.

## Indexed multitape to indexed single-tape compilation

`irm-sttm-build` takes the table of a ternary indexed machine with
blank `fin/z` and emits a ternary `it-sttm (nat/s L) 3` for a computed
`L`. It decodes the indexed table, reuses the existing marked-word
multitape compiler, and assembles the resulting simulator as an indexed
machine with one tape. `irm-sttm-encode` builds a target configuration
for any source configuration.

`irm-sttm-preserve` turns an indexed multitape halt into an indexed
single-tape halt. `irm-sttm-reflect` recovers the source halt from a
target halt on an encoded input. Both return a correspondence between
the actual final configurations that relates the entire source tape
vector to the end of the single-tape execution.
[Indexed compiler and correctness](../computability/indexed-tm-flatten-ternary.elf)

Load `indexed-tm-flatten-ternary.elf` after the two erasure files,
`multitape-to-turing-build.elf`, and the [shared assembler](tm-assembler.md).
