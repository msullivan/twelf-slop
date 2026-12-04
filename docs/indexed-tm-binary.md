# Direct indexed ternary-to-binary compilation

The compiler takes `it-sttm S 3` and constructs `it-sttm M 2` with
`M = 10*S`. It maps the source machine's designated blank to `00`
and the remaining symbols in increasing order to `01` and `10`.
The binary blank is zero. Every source state has one ten-row block
whose entry reads the first bit and dispatches on the second bit.
The remaining rows implement a stop, a write in place, or a write
and move one source cell in either direction. Each return to a
source-state entry uses its bounded address in the binary table.

| Closed-world total judgment | Result |
| --- | --- |
| `ib-compile-build` | Given a ternary machine, constructs a binary machine and a compilation witness. |
| `ib-compile-input` | Given that compiler witness and a source configuration, constructs its block-aligned binary launch. |
| `ib-preserve` | Given the compiler witness, an encoded input, and a source halt, constructs a binary halt and a witness relating the final tapes. |
| `ib-reflect` | Given the compiler witness, an encoded input, and a binary halt, constructs the source halt and relates its final tape to the observed binary endpoint. |

The final encoding relates the observed binary state to the source
state's dedicated stop row. Reflection computes the macro for the
next source tick, removes its moving prefix from the binary halt,
and uses determinism to relate the actual binary endpoint to that
macro. A moving source tick consumes a nonempty binary prefix, so
the remaining binary halt derivation is strictly smaller.

Load `computability/indexed-tm-binary-layout.elf`,
`computability/indexed-tm-binary-tape.elf`,
`computability/indexed-tm-binary-block.elf`,
`computability/indexed-tm-binary-execution.elf`,
`computability/indexed-tm-binary-simulation.elf`, and
`computability/indexed-tm-binary-run.elf` in that order after the
indexed model, tick construction, determinism, and finite-path lemmas.
The checked run example uses a nonzero source blank and executes
right, left, stationary write, and stop before reflecting the result
back to its exact final ternary configuration.
