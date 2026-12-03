# Three-stack compilation to generic multitape tables

The staged register compiler emits a generic `mt-table` at arity three.
Load `computability/register-mt-rows.elf` and then
`computability/register-mt-compile.elf` after
`computability/register-lower-table.elf`,
`computability/register-lower-tape-common.elf`, and
`computability/multitape.elf`.

The closed-world total relation `rg-compile +Source -Map -Table` takes a
finite `rl-table` and produces a map from source labels to numeric states
and a finite `mt-table rg-three`. Stack-table rows receive three
consecutive states in preorder. State zero loops on a failed pop.
State one stops at a missing source address. The compiler materializes a
complete ternary decision tree for every row. Each leaf is an ordinary
`mt-action/stop` or `mt-action/go` with a vector of three edits.
