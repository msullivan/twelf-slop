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

Load `register-mt-correct.elf` and `register-mt-pr.elf` next.
`rg-encode-config +Map +Source -Encoding` constructs an `rg-config`
relating a source label and store to a generic multitape configuration.
The following relations are total in closed worlds.

| Judgment | Inputs | Outputs |
| --- | --- | --- |
| `rg-forward` | Compiler, source halting derivation, input encoding | Output encoding and generic halting derivation |
| `rg-reflect` | Compiler, input encoding, generic halting derivation | Source halting derivation, output encoding, final generic configuration equality |
| `rg-pr-machine` | Partial-recursive function | State map and `mt-table rg-three` |
| `rg-pr-forward` | Compiled function, evaluation, input bank, input encoding | Packed result, correct final encoding, generic halting derivation |
| `rg-pr-reflect` | Compiled function, input bank, input encoding, generic halting derivation | Evaluation, result register, correct final encoding and configuration equality |

The checked `rg-example` query runs successor on zero through the generic
table and reflects the resulting halt back to the evaluation judgment.

Load `register-mt-to-turing.elf` after both `register-mt-pr.elf` and
`multitape-to-turing.elf`. It composes the staged compiler with the
arbitrary-arity compiler at arity three using the closed-world total
`rg-ternary-machine +Function -Table`. The target is the existing
`tm-table`. The closed-world total `rg-ternary-encode` builds an
initial `tm-config` from the staged compiler witness and source store.
`rg-ternary-preserve` turns an evaluation on a packed input into an
encoded result and a `tm-halts` derivation. `rg-ternary-reflect` turns
any `tm-halts` derivation from that input encoding into an evaluation,
a result register, and a final configuration encoding for the result.
Both directions are total in closed worlds.
