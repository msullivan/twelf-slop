# Compiling indexed stack tables to multitape machines

For every arity `N`, the closed-world total judgment
`rg-compile +Arity +Source -Map -Table` takes an `rl-table N` and
produces a map from source labels to states and an ordinary `mt-table N`.
Source rows receive three consecutive states in preorder to hold the
phases of their instructions. State zero loops on an invalid pop, and
state one halts at an absent source address. Every emitted row is a
complete ternary decision tree with one level per tape and ordinary
`mt-action/stop` or `mt-action/go` leaves.

`rg-encode` takes an `rl-store N` and produces an `rg-encoded`
derivation for an `mt-tapes N` vector. Each tape stores one stack as
interleaved markers and payloads to the left of the head, with blank
padding to its right. The markers distinguish an empty stack from a
stack whose top symbol is blank. `rg-encode-config` adds the numeric
state associated with the source label.

| Closed-world total judgment | Inputs | Outputs |
| --- | --- | --- |
| `rg-compiled-lookup` | Compiler, source lookup, mapped state | The emitted instruction block |
| `rg-cells-forward` | Edit vector compilation, source edits, tape encoding | Three vectors of tape moves and the resulting tape encoding |
| `rg-cells-reflect` | Edit vector compilation, tape encoding, three vectors of tape moves | Source edits and resulting tape encoding |
| `rg-block-forward` | Emitted block, source action, tape encoding | Nonempty path of multitape ticks and final configuration encoding |
| `rg-block-reflect` | Emitted block, live instruction, sink row, tape encoding, multitape halting run | Source action, final configuration encoding for the block, strictly shorter halting suffix |
| `rg-sink-no-halt` | Emitted sink row, purported halting run from the sink | An inhabitant of the empty `rg-stuck` family |
| `rg-forward` | Compiler, source halting run, initial encoding | Final encoding and multitape halting run |
| `rg-reflect` | Compiler, initial encoding, multitape halting run | Source halting run, final encoding, equality with the observed multitape endpoint |

Load `register-mt-rows.elf`, `register-mt-compile.elf`,
`register-mt-lookup.elf`, `register-mt-tapes.elf`,
`register-mt-ticks.elf`, `register-mt-tests.elf`,
`register-mt-blocks.elf`, and `register-mt-correct.elf` in that order
after `register-lower-table-proof.elf`, `register-lower-tape-common.elf`,
`multitape.elf`, `multitape-marked-run.elf`, and `multitape-one.elf`.
The checked `rg-empty-roundtrip` and `rg-four-roundtrip` queries use
both halting directions for a zero-stack edit and a four-stack program.
The latter branches on the fourth stack and pushes and pops a blank
payload on the second stack.

## Partial-recursive composition

Load `register-mt-pr.elf` after the stack-to-tape proof and
`register-lower-table-pr.elf`. The partial-recursive compiler uses the
general compiler at `rl-three`, the arity chosen by the register
lowering. The `rg-example` query runs successor on zero and reflects
the result back to evaluation.

| Closed-world total judgment | Inputs | Outputs |
| --- | --- | --- |
| `rg-pr-machine` | Partial-recursive function | State map and `mt-table rl-three` |
| `rg-pr-forward` | Compiled function, evaluation, input bank, input encoding | Packed result, final encoding, multitape halting run |
| `rg-pr-reflect` | Compiled function, input bank, input encoding, multitape halting run | Evaluation, result register, final encoding, endpoint equality |

Load `register-mt-to-turing.elf` after `register-mt-pr.elf` and
`multitape-to-turing.elf` to compose both compiler stages. The
closed-world total `rg-ternary-machine` constructs the resulting
ordinary single-tape `tm-table`. The closed-world total
`rg-ternary-encode` encodes the input stack store for that machine.
`rg-ternary-preserve` constructs a halting run from a packed input and
evaluation derivation. `rg-ternary-reflect` recovers an evaluation,
result register, and final configuration encoding from a halting run.
Both directions are total in closed worlds.

## Exact instruction and native running costs

`rg-block-forward-counted` records the exact path length of each
compiled instruction. A jump uses one multitape move, a test uses two,
and an edit uses three. The existing uncosted theorem forgets these
witnesses. `rg-forward-counted` lifts the count to any halting stack
table run, giving the exact weighted sum and a bound of three moving
ticks per source instruction. The final multitape stop is separate.

`rg-forward-ternary-counted` composes that bound with the verified
marked-word simulator and alphabet lowering. From a halting stack run
with `S` source instructions, a stack encoding of initial footprint
`F`, and the two compiler witnesses, it constructs an ordinary
single-tape halt. Its `rg-native-envelope` uses the common source
ceiling `F + 3*S*N` for arity `N`, counts at most `3*S+1` multitape
ticks including stop, and applies the native simulation and alphabet
overheads. For fixed arity the envelope is polynomial in `F` and `S`.
The bound starts from the encoded initial tape.

Load [the exact stack run count](../computability/register-mt-cost.elf)
after `register-mt-correct.elf` and `multitape-cost-footprint.elf`.
Load [the ternary cost transfer](../computability/register-ternary-cost.elf)
after that signature and `multitape-cost-ternary.elf`.

## Structured programs

`rg-structured-forward` relates an `rl-run` to a compiled table run
with an arbitrary halting continuation and measures the added
prefix exactly. Sequence includes its inserted jump. A while test
counts whether it enters the body or exits. The complete table has
one additional root jump. `rg-structured-machine` gives this closed
table cost for any structured run, and `rg-structured-native` composes
the result with the polynomial single-tape envelope from an encoded
initial footprint.

Load [the structured clock](../computability/register-structured-cost.elf)
after `register-mt-cost.elf`, and
[the direct native transfer](../computability/register-structured-native-cost.elf)
after the structured clock and `register-ternary-cost.elf`.

## Unary work counters

`uc-layout` selects three distinct banks in any order and records all
other banks as preserved. `uc-add-run` takes a unary source, a
blank-terminated unary destination, and empty scratch. It returns a
structured program run for adding the source value to the destination,
with the source unchanged and scratch empty again. `uc-copy-run`
also supports pushing that many ones over an arbitrary destination
stack, so a zero-valued destination gives a copy.

For source value `v`, the drain and restore loops each have
`2v+1` structured steps and native weight `5v+2`. Sequencing
adds one step and one unit of weight. The standard structured
compiler adds the separate root jump when running a standalone
program. Load [the copier](../computability/register-unary-copy.elf)
after `register-structured-cost.elf`.
