# Indexed multitape-to-single-tape compilation

`mt-table T` abbreviates `it-table it-stays/allowed T 3 S` with an
inferred row count `S`. The register compiler, tape extension, and
sequential linking build these sized tables directly. As in the shared
model, state labels past the end of the table stop at their original
address. [Indexed machine model](indexed-tm.md)

## Direct flattening over arbitrary finite alphabets

`mf-compile-build` takes an indexed multitape machine over any nonempty
alphabet, with either motion policy. It emits a stay-free one-tape
machine over `2A+7` symbols for source alphabet size `A`. A marked
segment records each source tape, with ordinary and head-marked codes
for each source symbol. The decoder, initializer, and readout use the
same thirteen-symbol layout at `A=3`.

The planner emits one reader for each branch node in the source
transition tree. Each reader scans one segment and chooses one of the
node's `A` children. The selected leaf determines a rewind and a
sequence of per-tape edits. A segment grows when a source head moves
past its explicit cells. The assembler emits `2A+12` rows per control
unit. A four-symbol row on one tape with four stop leaves generates
seven units including its entry and the shared halt.
[Planner](../computability/multitape-finite-plan.elf) ·
[Assembler](../computability/multitape-finite-assembly.elf)

`mf-halts-forward` and `mf-halts-reflect` relate halting in both
directions from an encoded launch. The final tape encodes every source
tape and head position. `mp-finite-compile-build` applies the existing
single-tape alphabet compiler to get a ternary target. Its preservation
and reflection theorems transfer the final tape encoding through that
second pass. [Compiler and halting proofs](../computability/multitape-finite-alphabet.elf)

## Ternary specialization and runtime

`mp-ternary-compile-build` uses the same compiler at source alphabet
size three. Its encoding judgments expose the original physical tape
format to the literal-input initializer and final readout.
`mc-mp-ternary-upper` and `mc-mp-ternary-observed-upper` give the same
polynomial bound in terms of source arity, initial tape footprint, and
source moves for the compiled execution and any observed execution
from the encoded start.
[Encoding witnesses](../computability/multitape-marked-tick.elf) ·
[Ternary entry point](../computability/multitape-to-turing-build.elf) ·
[Runtime proofs](../computability/multitape-cost-ternary.elf)

`sources.cfg` loads the planner and marked-word encoding before the
native control and counted reader and editor. Assembly and tick
simulation precede the halting proofs. The alphabet compiler's
correctness proof loads before the ternary compositions.
[Signature order](../sources.cfg)
