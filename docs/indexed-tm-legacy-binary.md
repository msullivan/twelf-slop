# Indexed ternary-to-binary compilation

`it-legacy-binary-compile-build` accepts the transition vector of an indexed
ternary single-tape machine that uses `fin/z` as blank and has only
left, right, and stop actions. The input `it-ternary-no-stay` certifies
those actions in every table row. The result contains the target state
count, an indexed binary single-tape machine, and a compilation
certificate. [Compiler and theorems](../computability/indexed-tm-legacy-compile-binary.elf)

The construction decodes the source to the existing ternary model,
applies the checked two-cell compiler, and embeds the resulting binary
machine in the indexed model. The binary table has a leading explicit
stop row. Its remaining rows are the translated physical rows in order.
A physical address past the end of the table maps to the stop row.
`it-legacy-binary-state-count` proves that a source with `S` states has exactly
`10S + 1` indexed binary states.
Both bridges preserve the exact recorded tape and each tick, including
the stopping tick. [Source bridge](../computability/indexed-tm-ternary.elf) ·
[Target bridge](../computability/indexed-tm-legacy-binary.elf)

- `it-legacy-binary-entry-build` constructs the indexed binary entry from an
  indexed source configuration. The underlying block codes for blank,
  zero, and one are `00`, `01`, and `10`, with the head on the first
  bit of the current block.
- `it-legacy-binary-halt-forward` takes a compiled entry and an indexed
  source halt. It returns an indexed binary halt, the final block
  encoding, and the exact clock witness.
- `it-legacy-binary-halt-reflect` takes a compiled entry and an indexed binary
  halt. It returns the source halt, the final encoding, and the same
  clock witness for the observed binary run.

The clock witness is `b2-overhead`. It accounts for four binary moves
for each source move and the stop handler at the end. The existing
`b2-overhead-bound` theorem bounds the binary tick count by four times
the source tick count. The checked two-state example writes a one,
moves right, and stops. It has two source ticks and seven binary ticks,
and the reflected source halt recovers its exact indexed endpoint.
[Legacy clock theorem](../computability/binary-single-tape-correct.elf)

Load the following signatures after the indexed machine and its
determinism proofs, ternary determinism, and the legacy fixed-width
compiler and its table-size proof in `binary-single-tape-size.elf`.

1. `computability/indexed-tm-ternary.elf`
2. `computability/indexed-tm-legacy-binary.elf`
3. `computability/indexed-tm-ternary-run.elf`
4. `computability/indexed-tm-legacy-binary-run.elf`
5. `computability/indexed-tm-legacy-compile-binary.elf`
