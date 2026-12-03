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
