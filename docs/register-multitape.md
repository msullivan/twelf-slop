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

Load `register-mt-lookup.elf` and `register-mt-tapes.elf` next.
The closed-world total `rg-compiled-lookup +Compiler +Source +State
-Block` connects a source lookup and its mapped numeric state to
the corresponding ordinary table rows. The closed-world total
`rg-encode +Store -Encoding` constructs an `rg-encoded` proof for
an `mt-tapes rg-three` vector. The encoding relates each stack to a
marker-and-payload tape with a blank-padded right side. The
closed-world total `rg-cell-forward` and `rg-cell-reflect` verify
the three component edits under that encoding using `mt-move`.

Load `register-mt-ticks.elf`, `register-mt-tests.elf`, and
`register-mt-blocks.elf` in that order. Their earlier prerequisites
include `multitape-one.elf`, `multitape-marked-run.elf`, and
`register-lower-table-proof.elf`.
The closed-world total `rg-block-forward` builds a nonempty
`rg-path` of ordinary `mt-tick` steps for any live source action.
The closed-world total `rg-block-reflect` consumes the corresponding
prefix of a generic halting run and returns the source action and a
strictly smaller suffix. Its invalid-pop cases use the checked
`rg-sink-no-halt` proof.
