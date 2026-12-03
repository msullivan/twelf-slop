# Determinism of Turing machine runs

[Turing machine determinism](../computability/turing-determinism.elf)
extends the transition system and bounded evaluator in
[turing.elf](../computability/turing.elf). It checks uniqueness in the empty
LF world, where the machine table, inputs, and derivations are closed.

- `tm-lookup-unique` proves that a table chooses a unique action for each
  state number and scanned symbol, including the implicit stop for a
  missing row.
- `tm-shift-unique` proves that moving the head with a given write
  symbol produces a unique tape. `tm-act-unique` lifts this to the
  application of a machine action.
- `tm-tick-unique` proves a unique outcome for each table and
  configuration. It follows that the same configuration cannot both
  halt and transition for a fixed table.
- `tm-halts-unique` proves that any two finite halting computations from
  the same starting configuration and table end in the same
  configuration. The inductive case aligns two next configurations by
  tick uniqueness before comparing the remaining runs.
- `tm-run-unique` proves a unique outcome for each fuel, table, and
  starting configuration. The outcome may be a timeout or a halt with
  its final configuration.

The proof compares the actual represented configurations, including
stored blank cells. Equality is witnessed by reflexivity of the LF
representations. It requires no quotient identifying alternative finite
representations of the infinite tape.

Load `math/nat.elf`, `computability/turing.elf`, then
`computability/turing-determinism.elf`.

## Exact halting fuel

`tm-halt-time` counts the ticks of any finite halting derivation,
including the final stop. In particular, a machine that halts
immediately needs one unit of fuel, since fuel zero always times out.

- `tm-fuel-sufficient` shows that every fuel at least the halting time
  runs to the same halt configuration.
- `tm-fuel-necessary` shows that any successful bounded run for that
  machine and input has fuel at least the halting time. Its proof
  uses tick uniqueness to rule out a stop/move disagreement and to
  align successor configurations.
- `tm-fuel-timeout-before` constructs the timeout outcome for every
  strictly smaller fuel. Bounded run uniqueness identifies any other
  derivation at that fuel with the timeout.
- `tm-halt-time-unique` shows that every finite halting derivation from
  the same table and input has the same tick count. A sufficient run
  at each count gives two bounds by necessity, and antisymmetry
  equates the counts.
