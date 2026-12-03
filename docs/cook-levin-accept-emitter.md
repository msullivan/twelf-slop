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

## Full acceptance row

- `computability/cook-levin-emit-accept-select.elf` decomposes relocated
  guards and composes shifts of tape predicates through the control
  prefix and then through the tableau prefix.
- `computability/cook-levin-emit-accept-bank.elf` proves how the state
  packets advance the runtime offset, cell count, and control index
  banks to their next registers.
- `computability/cook-levin-emit-accept-row.elf` builds the fixed program
  for all states. It executes the last state first, consuming each
  state's three registers and ordering the output by increasing state
  and cell. It preserves any register suffixes below the consumed frames.
- `computability/cook-levin-emit-accept-link.elf` proves
  `ce-accept-row-emission`. For every tape width, row layout, and
  placement, this theorem supplies compiled `cl-accept-compile` clauses,
  relocation witnesses, the matching input banks, a native run, and an
  exact packed bit count. The generated code is fixed by the table and
  control width. The native run starts from the prepared banks.

Load these four files in the order above after
`computability/cook-levin-emit-accept-state.elf`. This stage prepares the
input banks as LF witnesses. A runtime driver must supply their contents.

## Runtime parameters

Load `computability/cook-levin-emit-accept-parameters.elf` immediately
before the link file. The stronger `ce-accept-row-emission-geometry`
theorem identifies the packed offsets as copies of the same one-past-tape
index, the packed counts as copies of the tape cell count, and the
guards as consecutive indices beginning at the final row's first
control column.

Load `computability/cook-levin-emit-accept-duplicate.elf` and
`computability/cook-levin-emit-accept-prepare.elf` after the parameters
file. Their three-stack programs generate these exact banks from single
runtime input registers, using two empty scratch stacks for each bank.

Load `computability/cook-levin-emit-accept-lanes.elf` after
`register-inert-placement.elf` and the initializer files. It places the
three initializers in the emitter's seven lanes, reusing its two scratch
banks. Load `computability/cook-levin-emit-accept-runtime.elf` last.
`ce-accept-program-build` generates a single fixed program, and
`ce-accept-program-run` checks the full native run from three single
unary registers containing the tape endpoint, tape width, and first
control column. It consumes those registers, preserves their tails,
and prepends the exact relocated acceptance CNF with its packed bit count.

## Execution metering lemmas

After the runtime files, load `cook-levin-emit-accept-cost-loop.elf` and
`cook-levin-emit-accept-cost-literal.elf`. The first requires
`cook-levin-emit-open-meter-literal.elf`. The scan theorem counts exactly
one loop iteration per leading unary one in the selected bank. Its
meter bounds the weighted structured ticks by five times the ceiling
plus five. The literal and guard-literal lemmas meter the corresponding
fixed writers. These counts measure execution, independently of the
packed output size certified by the acceptance semantics.

Load `cook-levin-emit-accept-cost-clause.elf`,
`cook-levin-emit-accept-cost-block.elf`,
`cook-levin-emit-accept-cost-slice.elf`, and
`cook-levin-emit-accept-cost-row.elf` in that order after the literal
meter. A local cell packet has a static affine coefficient (U).
`ce-accept-slice-meter` bounds the weighted structured ticks for
(W) cells by ((N+1)(2+W(U+18))), where (N) bounds the tableau
arity. `ce-accept-row-meter` composes these slice bounds with the
state frame cleanup. The budget evaluator starts at one unit and
adds (19+W(U+18)) per state. The computed unit total is multiplied
by (N+1), where (N) also bounds the one-past-tape index. These
meters concern the row writer after its banks have been prepared.

Load `cook-levin-emit-accept-cost-prepare.elf` and
`cook-levin-emit-accept-cost-complete.elf` after the row meter.
`ce-accept-program-meter-at-arity` gives the exact structured count
and a polynomial tick bound for the complete seven-bank program,
including preparation from the three input registers. Its only
numerical ceiling hypothesis is that (N) bounds the destination arity.
The checked bound is (N+1) times the sum of the fixed preparation
coefficient, the row units described above, and one sequence unit.
For two or more states, the repeat bank initializer uses (1+42(K-1))
units and the guard bank initializer uses (1+46(K-1)). Each uses one
unit for one state and nine for zero states.

## Fourteen-bank controller

Load `cook-levin-emit-accept-host.elf` after the full-cost files and
`cook-levin-emit-motion-banks.elf`. The fixed host adapter copies
the persistent stride and cell count into the acceptance lanes and
constructs the zero control-column register. `ce-accept-host-run`
starts and ends at the transition controller's baseline, except for
the packed output lane. It emits `cl-accept-compile` at offset zero
and preserves all four persistent stride, offset, time, and cell
count banks as well as the nil reader scratch.

Load `cook-levin-emit-accept-host-cost.elf` after the host adapter.
`ce-accept-host-meter` proves that the two geometry copies, delimiter
setup, reset, and sequencing add at most (30(N+1)) weighted ticks
to the seven-bank polynomial bound. Ordered inert placement preserves
both exact structured counts. A ceiling on the final row arity suffices
for this entire host stage.

Load `cook-levin-emit-accept-polynomial.elf` last for the closed
quadratic bound. `ce-accept-host-quadratic-meter` bounds the same exact
weighted structured count by
((N+1)(N A + S + 19K + 32)), where (A) is the sum of the
fixed per-cell coefficients, (S) is the fixed bank preparation
coefficient, and (K) is the fixed number of control columns.
`ce-accept-host-budget-build` computes (A) and (S) from the host
program. The quadratic form uses the checked fact that the runtime
cell count is at most (N).
