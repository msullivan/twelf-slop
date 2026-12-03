# Runtime acceptance tape emitter

The acceptance tape compiler forbids a moving transition at the marked
cell. For a fixed table and control state, its local predicate is a CNF
over the marker and two symbol bits. A state selector adds the same
control literal to each clause of that predicate.

- `computability/cook-levin-emit-accept-block.elf` builds a fixed
  seven-stack program from a local CNF and a guard sign pattern.
  `ce-guarded-block-run` checks its run with a unary variable offset,
  prepared runtime guard registers, and an arbitrary packed suffix. It
  returns the shifted and guarded clauses and the exact number of bits
  prepended.
- `computability/cook-levin-emit-accept-widen.elf` proves that adding
  unused variables after the local ones leaves the generated program
  identical. `ce-accept-widen-plan` transports the program certificate
  to the wider CNF.
- `computability/cook-levin-emit-accept-slice.elf` checks the loop for
  a contiguous tape slice. The offset register starts one past the
  final cell and the width register supplies the cell count. Each
  iteration subtracts three from the offset and emits one guarded copy of
  the predicate. The loop processes cells in reverse order so that
  the output lists clauses in increasing cell order. `ce-accept-slice-run`
  returns the packed fragment and its exact length, finishes at the
  slice base, drains the width register, and preserves the guard bank.
- `computability/cook-levin-emit-accept-geometry.elf` connects the loop
  to `cl-stop-tape`. `ce-accept-tape-build` produces a stopping-tape
  compiler certificate with a widening witness for each cell.
  `ce-accept-tape-slice` translates that certificate, at a given
  tableau offset, to a slice certified to enumerate exactly its clauses and returns the
  one-past-last offset as the base plus the tape bit width.
- `computability/cook-levin-emit-accept-state.elf` composes the above.
  `ce-accept-state-build` depends only on the table and state.
  `ce-accept-state-run` checks the packet against the shifted
  `cl-stop-tape` CNF and the negative literal for the supplied control
  bit. It takes the offset, width, and guard registers at runtime.

Load these five files in the order above after
`computability/cook-levin-emit-guarded-frame.elf`. The slice theorem
checks the final tape predicate for one state with prepared registers.
The length is a packed output bit count. It excludes the existing
suffix and counts the clause prefixes and literal encodings.
