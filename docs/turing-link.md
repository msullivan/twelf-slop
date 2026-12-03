# Linking finite Turing transition tables

[computability/turing-link.elf](../computability/turing-link.elf) constructs
a single table from two tables. `tm-link-build` leaves the first table
unchanged and shifts all jump targets in the second table by the number
of rows in the first. A configuration of the second table is relocated
by adding that same offset to its state and keeping its tape.

Twelf checks the following preservation properties.

- `tm-link-lookup-left` and `tm-link-tick-left` preserve all lookups and
  ticks whose state is in the first segment.
- `tm-link-lookup-right`, `tm-link-tick-stop-right`, and
  `tm-link-tick-next-right` preserve lookups and ticks in the second
  segment under relocation. The result includes implicit stops caused
  by missing rows, since the second table is the last segment.
- `tm-link-path-left` lifts every finite path whose step source states
  stay inside the first segment. The endpoint may lie outside that
  segment. This allows a caller to link a module that jumps out of its
  local table at an exit.
- `tm-link-path-right` and `tm-link-halts-right` relocate entire finite
  paths and halting derivations in the second segment. Tape contents
  and head position are preserved at every step.

Load this file after [math/nat.elf](../math/nat.elf) and
[computability/turing.elf](../computability/turing.elf).
