# Direct indexed ternary-to-binary compilation

The compiler takes `it-sttm S 3` and constructs `it-sttm M 2` with
`M = 10*S`. It maps the source machine's designated blank to `00`
and the remaining symbols in increasing order to `01` and `10`.
The binary blank is zero. Every source state has one ten-row block
whose entry reads the first bit and dispatches on the second bit.
The remaining rows implement a stop, a write in place, or a write
and move one source cell in either direction. A source label `q`
launches at binary address `10*q`. This formula also applies to jumps
to missing rows, which stop immediately in both machines.

| Closed-world total judgment | Result |
| --- | --- |
| `ib-compile-build` | Given a ternary machine, constructs a binary machine and a compilation witness. |
| `ib-compile-input` | Given that compiler witness and a source configuration, constructs its block-aligned binary launch. |
| `ib-preserve` | Given the compiler witness, an encoded input, and a source halt, constructs a binary halt and a witness relating the final tapes. |
| `ib-reflect` | Given the compiler witness, an encoded input, and a binary halt, constructs the source halt and relates its final tape to the observed binary endpoint. |

The final encoding records the exact two-cell tape representation
and the stopping address. An explicit stop at source label `q < S`
reaches binary row `10*q + 3`. A missing source row at `q ≥ S`
stops directly at `10*q`, which is beyond the binary table.
Reflection computes the macro for the next source tick, removes its
moving prefix from the binary halt, and uses determinism to relate the
actual binary endpoint to that macro. A moving source tick consumes a
nonempty binary prefix, so the reflected suffix is strictly smaller.

Load `computability/indexed-tm-binary-layout.elf`,
`computability/indexed-tm-binary-tape.elf`,
`computability/indexed-tm-binary-block.elf`,
`computability/indexed-tm-binary-execution.elf`,
`computability/indexed-tm-binary-simulation.elf`, and
`computability/indexed-tm-binary-run.elf` in that order after the
indexed model, tick construction, determinism, and finite-path lemmas.
The checked run example uses a nonzero source blank and executes
right, left, stationary write, and stop before reflecting the result
back to its exact final ternary configuration. A second checked
example starts at source label 2 in a two-row machine. It verifies
the corresponding immediate binary halt at label 20 and reflects it
without a tape change.
