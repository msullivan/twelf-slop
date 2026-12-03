# Complement of complete real-time end-marked pushdown machines

The source machine has a finite control and a finite logical stack alphabet. Every control and exposed stack symbol or bottom has a command for each binary digit and one move for the end marker. Each input bit consumes one step. At a regular symbol, a reading step replaces the top by at most two symbols. At the permanent bottom it can keep the stack empty or push one symbol. The end move chooses a control from the current control and exposed top. Its acceptance bit depends only on that control, and its logical stack can still be nonempty.

`rt-run-build` computes the complete finite run of any raw binary word followed by its implicit end marker. `rt-run-unique` proves equality of the full run derivations, including intermediate configurations and the final logical stack. `rt-complement-build` flips the finite vector of acceptance bits. The machines have identical runs. `rt-complement-forward` and `rt-complement-back` transport evaluations in both directions with opposite acceptance bits.

## Embedding in the binary PDA model

`rb-compile` builds a finite machine in the [native PDA model](pda-cfg.md). The translation stores a reserved bottom marker and shifts the logical symbols and controls. Reading commands perform the same logical updates above the bottom. If the source state selected by an end move is marked accepting, the native machine can take a quiet transition into a dedicated drain phase. That phase pops all remaining symbols, including the bottom, without consuming any input. Therefore an accepting native run takes the transition at the actual end of the raw input. The native table can enable a quiet drain entry and a reading command together. Determinism and real-time execution are properties of the source model.

`rb-language-preserve` converts an accepting evaluation into a native PDA run. `rb-language-reflect` reconstructs an accepting source evaluation from any native acceptance on the same binary word. `rb-complement-pair-build` compiles the original and complement to two native PDAs, and `rb-complement-pair-decide` produces an accepting run on exactly one side and an explicit rejection certificate for the other. `rb-rejection-conflict` checks the contradiction with any alleged acceptance on the rejected side.

## Files in load order

- `pda-realtime.elf`, `pda-realtime-run.elf`, `pda-realtime-unique.elf`, and `pda-realtime-complement.elf` define the complete model, prove exact unique execution, and construct the complement. Load after `pda-deterministic-trace.elf`.
- `pda-realtime-embed-cells.elf`, `pda-realtime-embed-table.elf`, `pda-realtime-embed-occurrences.elf`, `pda-realtime-embed-stack.elf`, `pda-realtime-embed-select.elf`, `pda-realtime-embed-forward.elf`, `pda-realtime-embed-origin.elf`, and `pda-realtime-embed-back.elf` prove the exact native embedding.
- `pda-realtime-native-complement.elf` constructs and decides the pair of complementary native PDAs.
- `pda-realtime-complement-examples.elf` checks a source whose final stack is nonempty when it accepts `0`. Its native complement accepts `01` and the empty word, and the examples check reflection on both sides.
