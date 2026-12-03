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
incompatible arities cannot be formed. Evaluation is partial. In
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

See the [partial-recursive-to-Turing-machine compiler](pr-to-tm.md)
and the [Turing-machine-to-partial-recursive development](tm-to-pr.md)
for the machine translations and the scope of their correctness results.
[The numeric lambda evaluator](lambda-machine.md) handles every closed
de Bruijn term on its natural program code and returns a code for the
resulting closure. The register backend for general partial-recursive
programs and the common numeric calling convention have separate proofs
and scopes documented with their implementations.
