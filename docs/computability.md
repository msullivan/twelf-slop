# Computability

## Untyped lambda calculus

[lambda.elf](../computability/lambda.elf) defines weak, left-to-right
call-by-value reduction for the untyped lambda calculus. Terms use LF
binding to represent lambda abstraction, so the beta rule uses LF
substitution. Values are lambda abstractions.

Twelf checks these results in the empty world, where the terms under
consideration are closed.

- `ul-eval-value` proves that every big-step evaluator result is a value.
- `ul-eval-sound` turns a big-step derivation into a finite small-step
  reduction ending at the same term.
- `ul-eval-complete` takes a finite reduction and evidence that its final
  term is a value and recovers a big-step derivation. Its key lemma,
  `ul-expand-eval`, prepends an individual step to a big-step computation.

[lambda-determinism.elf](../computability/lambda-determinism.elf) checks
`ul-eval-unique`, which equates the results of any two big-step derivations
for the same closed term.

## Turing machines

[turing.elf](../computability/turing.elf) defines a deterministic,
single-tape machine with a two-way infinite tape. The alphabet consists
of blank, zero and one. A finite table gives three actions per numbered
state. An action can halt, or write a symbol, move the head by one cell,
and enter another state. Access beyond either end of the stored tape
reads a blank. The whole configuration is available at halt.

- `tm-lookup`, `tm-pop`, `tm-shift`, `tm-act` and `tm-tick` are
  Twelf-checked total operations. Each clause selects a disjoint case.
- `tm-run` is total for a given fuel bound, table and initial
  configuration. Fuel zero times out, and each further tick may halt or
  advance the machine.
- `tm-run-sound` proves that a successful bounded run witnesses a
  finite halt in the unbounded semantics. `tm-run-complete` constructs
  enough fuel for any finite halting derivation.

## Partial recursive functions

[partial-recursive.elf](../computability/partial-recursive.elf) defines
zero, successor, projection, composition, primitive recursion and
unbounded minimization. Function codes, tuples and projection indices
carry arities, so an out-of-bounds projection or a composition with
incompatible arities cannot be formed. Projection indices use the
shared [finite index type](../math/fin.elf). Evaluation is partial. In
particular a minimization proof must show that every earlier candidate
has a positive result before it can accept a candidate with result zero.

- `pr-get` is total for a valid index and tuple. `pr-get-unique` proves
  that two projection derivations return the same number.
- `pr-eval-unique`, `pr-eval-fns-unique` and `pr-search-unique` prove
  uniqueness of the result whenever evaluations terminate. Their mutual
  induction decreases on the first derivation. The mixed minimization
  cases contradict uniqueness for the candidate already tested.

## Partial recursive functions compiled to lambda calculus

[pr-to-lambda.elf](../computability/pr-to-lambda.elf) compiles every
partial recursive function code into a pure untyped lambda term. A
compiled function takes a tuple encoded with Church pairs, and
numbers are represented by Scott numerals. A call-by-value fixed-point
combinator implements primitive recursion and unbounded minimization.
The two branches of each numeral test are delayed under lambdas, so the
unselected branch does not run.

- `pr-compile` and `pr-compile-fns` are total on function codes and
  tuples of function codes. `pr-encode-nat` and `pr-encode-args` are
  total on source numbers and input tuples.
- `pr-compile-sound` and `pr-compile-fns-sound` turn a terminating
  source derivation into a target evaluation with the encoded source
  result. `pr-compile-search-sound` covers each candidate of a
  minimization derivation.
- `pr-compile-index-sound` verifies the pair traversals used by
  projections.

[pr-lambda-reflection.elf](../computability/pr-lambda-reflection.elf)
checks the converse. `pr-compile-reflect` takes any terminating target
evaluation on a canonically encoded input tuple and constructs a source
evaluation whose result encodes the exact target value. The mutually
recursive proofs `pr-compile-fns-reflect` and
`pr-compile-search-reflect` recover evaluations of strict composition
arguments and minimization searches, respectively. The induction measure
is the target evaluation derivation. Inversion of the fixed-point,
pair, and numeral-test wrappers yields strictly smaller derivations for
the recursive calls.

Together these results give termination equivalence and agreement on
numeric results for compiled partial recursive functions. Load
`lambda-determinism.elf` after `lambda.elf`, and
`pr-lambda-reflection.elf` after `pr-to-lambda.elf`.

## Translation coverage

The [Turing machine translation](tm-to-pr.md) compiles every table to a
partial-recursive function on encoded configurations. Twelf checks both
directions of the halting correspondence and agreement on the final
configuration. Composing it with the lambda compiler gives the same
correspondence directly for Turing machines and their compiled lambda terms.

The [direct Turing-to-lambda compiler](tm-lambda-direct.md) represents
the state, scanned symbol, and two tape stacks as lambda values.
Its halting theorem preserves and reflects the full final configuration.
The de Bruijn bridge constructs closed syntax for the compiled application
at any given initial configuration. The partial-recursive lambda evaluator
then returns a closure code quoting to the same final configuration.

The [numeric lambda evaluator](lambda-machine.md) handles every closed
de Bruijn term and returns a closure code. It also accepts a Peano input
through the Scott numeral convention. If every terminating application
of a program to a Scott numeral returns a canonical Scott numeral, the
specialized unary partial-recursive evaluator agrees on termination and
the decoded Peano result.

Every partial-recursive program compiles to the [register language](pr-register.md)
with agreement on termination and results.
The [earlier small compiler](pr-to-tm.md) also contains independently
verified composition and unary addition examples.

The [staged compiler](register-lowering.md) preserves and
reflects halting and results through finite stack transition tables
and generic multitape machines. The [stack-to-tape compiler](register-multitape.md)
works at any arity, with one tape per stack. Register lowering
instantiates it at three. The
[composed staged compiler](../computability/register-mt-to-turing.elf)
reaches the ternary single-tape model through that general compiler
and checks halting and results in both directions.

The [general multitape development](multitape.md) proves a separate
theorem for arbitrary finite tape counts. It compiles every multitape
table to a finite ternary single-tape table and preserves and reflects
halting with the full final tape vector encoded. The reverse direction
embeds a single tape in any positive tape count.

## Bit-cost random-access machine

[ram-word.elf](../computability/ram-word.elf) gives the RAM canonical
least-significant-bit-first natural numbers with a one-bit zero. It
checks reference value encoding and decoding, positive-word increment,
and bit-width measurement. [ram-memory.elf](../computability/ram-memory.elf)
provides a fixed register bank and finite sparse memory. An absent address
reads zero. A write replaces the first matching record or appends a
record, preserving the order of all other records.

[ram-machine.elf](../computability/ram-machine.elf) gives finite labeled
programs and bit-cost small steps for literals, register copies, addition,
truncated subtraction, multiplication, indirect loads and stores, jumps,
zero tests, and less-than tests. Each nonhalting step charges one unit for
control. Charges account for word widths, including address and value
widths for memory access and the product of the input widths for
multiplication. Register numbers and labels are static. Arithmetic
results are specified by natural-number relations on the binary
encodings. Finite runs retain both their step count and total charge.

[ram-examples.elf](../computability/ram-examples.elf) checks a halted
four-step store/load execution with cost 22 and multiplication of
two-bit operands 2 and 3 with cost 12.
[ram-space.elf](../computability/ram-space.elf) checks local width
properties of the cost rules and sparse updates.

[ram-memory-operations.elf](../computability/ram-memory-operations.elf)
constructs read and update derivations by scanning until the first matching
binary address or the end. For a run of S steps with charge T,
[ram-space.elf](../computability/ram-space.elf) bounds the width of every
final register value, memory address, and stored value by the initial
common width plus T. The same theorem applies to each finite prefix.
[ram-allocation.elf](../computability/ram-allocation.elf) bounds the number
of final records by the initial count plus S.
[ram-footprint.elf](../computability/ram-footprint.elf) checks the resulting
polynomial bit bounds. With common width W, R registers use at most R × W
payload bits, and M explicit records use at most M × (1 + 2W) bits when
counting one tag per record.
