# Updating an indexed transition table

`it-table-update-build` takes a table vector of length `N`, a
`fin N` address, and a replacement row. It returns the new table and
its update derivation. The number of rows and the full state bound
stay the same.

| Closed-world total judgment | Result |
| --- | --- |
| `it-table-update-at` | Constructs a lookup of the replacement at the updated address |
| `it-table-update-exact` | Proves every lookup at the updated address returns the replacement |
| `it-table-update-away` | Carries an original lookup at a distinct address into the updated table |
| `it-table-update-away-reflect` | Carries an updated lookup at a distinct address back to the original table |

The one-tape example replaces the second stop row with a move to the
first state. The new tick writes a blank and moves right. The first
state retains its stopping behavior. Both lookup directions at the
unchanged state are checked in the example.
[Update and lookup proofs](../computability/indexed-tm-table-update.elf)

Load `indexed-tm-table-update.elf` after `indexed-tm.elf`,
`indexed-tm-determinism.elf`, and `indexed-tm-tick-build.elf`.
