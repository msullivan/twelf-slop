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
