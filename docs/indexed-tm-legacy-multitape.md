# Erasing bounds from indexed ternary multitape machines

The reverse bridge applies to indexed ternary machines whose designated
blank is `fin/z`. `irm-table-build` decodes the table vector to a legacy
`mt-table T` and returns an `irm-table` correspondence.
`irm-table-length` certifies one legacy row per vector entry. Every
finite state, including a transition target, becomes its natural
ordinal. With zero states the table is empty and there is no indexed
configuration. `irm-config-build` returns a related legacy configuration
and preserves all explicit tape cells, including blanks.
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
`indexed-tm-legacy-multitape-correct.elf` after
[`indexed-tm-multitape-correct.elf`](indexed-tm-multitape.md), which supplies
the exact tape-edit correspondence used here.
