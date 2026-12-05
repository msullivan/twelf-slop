# Indexed multitape to indexed single-tape compilation

`mp-ternary-compile-build` compiles a ternary indexed multitape table
with stays to a ternary indexed one-tape table whose moves are left and
right. Both tables carry their exact row counts. The compiler represents
the source tapes as marked segments and compiles the marked alphabet to
ternary.

`mp-ternary-encode` builds a target configuration from a source
configuration. `mp-ternary-preserve` and `mp-ternary-reflect` relate
halting in both directions. The final encoding relates the entire
source tape vector to the final single tape.
[Compiler construction](../computability/multitape-to-turing-build.elf) ·
[Encoding and correctness](../computability/multitape-to-turing.elf)

## Direct flattening over arbitrary finite alphabets

Both compilers share the decision-tree planner and the helpers for
placing indexed blocks. The ternary cost and readout proofs use the
original native symbol codes and table layout.

`mf-compile-build` accepts an indexed multitape machine over any
nonempty alphabet, with either source motion policy. It constructs
one stay-free tape over `2A+6` symbols for source alphabet size `A`.
The encoded tape stores each source tape as a marked segment. Each
source symbol has an ordinary and a head-marked code.

The planner emits one reader for each branch node already present
in the source decision tree. A reader scans one segment and selects
one of that node's `A` children. Once a leaf is selected, the
simulator rewinds and executes its per-tape edits. It grows a segment
when the corresponding source head moves past its explicit cells.
There are no extra physical tapes. The assembler emits `2A+11`
rows per control unit. A four-symbol, one-tape row with four stop
leaves generates exactly seven units including its entry and the
shared halt. [Planner](../computability/multitape-finite-plan.elf) ·
[Assembler](../computability/multitape-finite-assembly.elf)

`mf-halts-forward` and `mf-halts-reflect` give halting correspondence
for the marked machine from an encoded launch. The final tape encodes
every source tape and its head position. `mp-finite-compile-build`
then uses the existing finite-alphabet single-tape compiler to produce
a ternary machine. `mp-finite-preserve` and `mp-finite-reflect` transfer
halting and the final tape encoding through that second compilation.
[Native and ternary compiler theorems](../computability/multitape-finite-alphabet.elf)

`sources.cfg` loads the decision-tree planner and marked-word encoding
before the reader, editor, and control blocks, followed by assembly and
tick simulation. It loads the halting theorems after the single-tape
alphabet compiler's correctness proof. [Signature order](../sources.cfg)
