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

## Arbitrary nonempty source alphabets

`mp-finite-compile-build` accepts `it-machine H T S A` for any
positive alphabet size `A` and either stay policy `H`. It produces
`it-sttm it-stays/forbidden R 3` for the constructed row count `R`.

The first stage represents each source tape by `A` synchronized
ternary tracks. A blank is all blanks and every nonblank symbol has
one asserted track. A source write changes that code on its group of
tracks, and each track head follows the source head's motion. The
track machine has `A*T` tapes and the same `S` state rows. Its
execution on encoded configurations matches each source tick,
including jumps to missing rows. The second stage uses the ternary
flattening compiler above. The track compiler tabulates all
`3^(A*T)` scanned tuples per state. Existing ternary clients use the
direct flattening compiler and skip this tabulation.

`mp-finite-encode` builds the simulator's initial configuration.
`mp-finite-preserve` and `mp-finite-reflect` transfer halting in both
directions. The final witness relates the complete source configuration
to the simulator's actual endpoint by the two encodings.
[Symbol and scan encoding](../computability/multitape-track-symbols.elf) ·
[Tape and edit encoding](../computability/multitape-alphabet-tracks.elf) ·
[Composed theorem](../computability/multitape-finite-alphabet.elf)

The load order is `multitape-track-symbols.elf`,
`multitape-alphabet-tracks.elf`, `multitape-track-lookup.elf`,
`multitape-track-compile.elf`, and `multitape-track-correct.elf`.
Load the composed theorem after those files and
`multitape-to-turing-build.elf`. A checked four-symbol example in the
track stage writes a blank, jumps to a missing row, and reflects the
resulting halt.
