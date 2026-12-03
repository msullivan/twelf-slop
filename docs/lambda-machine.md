# A first-order evaluator for lambda calculus

[lambda-first-order.elf](../computability/lambda-first-order.elf) defines
weak left-to-right call-by-value evaluation using de Bruijn indices and
closures. Each term is indexed by the number of variables in scope, and
its runtime environment has the same length. An abstraction captures
its environment. Application runs that body in the captured environment
extended with the argument value.

`db-denote` interprets a de Bruijn term as an LF term. Under a lambda it
extends its translation environment with a freshly bound LF variable.
`db-quote` interprets a closure as an LF lambda, using the closed terms
obtained by recursively interpreting its captured environment.

`db-eval-sound` turns a closure evaluation into a higher-order
`ul-eval` derivation. `db-eval-reflect` recovers a closure evaluation
from any terminal `ul-eval` derivation for a term in the image of
`db-denote`. Both directions produce the corresponding quote of the
result, so they agree even for closures that capture free variables of
their abstraction bodies.

Load this file after `lambda.elf`, `lambda-determinism.elf`, and
`partial-recursive.elf`.

[lambda-machine.elf](../computability/lambda-machine.elf) presents the same
first-order evaluator as a continuation machine. Its states evaluate a
term, look up one de Bruijn index, or return a closure to a continuation.
Arguments and abstraction bodies have separate continuation frames.

- `db-next` is total on well-scoped machine states.
- `db-exec` records finite executions that halt with a closure.
- `db-machine-eval-sound` and `db-exec-reflect` establish both
  directions between closure evaluation with a continuation and
  machine execution. With the empty continuation, the machine halts
  exactly when the original de Bruijn term evaluates.

Load `lambda-machine.elf` after `lambda-first-order.elf`.

[lambda-pr-pairs.elf](../computability/lambda-pr-pairs.elf) extends the
pairing code used by the Turing machine development. Every positive
natural has a factorization as a power of two times an odd number.
`db-pr-number-witness` proves this by storing factorizations up to a
bound and using the smaller half at each even extension.
`db-pr-destruct` checks totality of both pair projections on all
natural inputs, taking both projections of zero to be zero. This
allows projections in the unselected branches of a strict numeric
conditional to terminate.

Load `lambda-pr-pairs.elf` after `tm-to-pr-code.elf`.

[lambda-pr-step.elf](../computability/lambda-pr-step.elf) assigns natural
codes to machine terms, environments, closures, continuations, states,
and actions. Its unary partial recursive program `db-pr-tick` decodes
a state, performs one transition, and returns a tagged halt value or
successor state. `db-pr-tick-correct` constructs both the machine
transition and a partial recursive evaluation of this program, with
an encoding witness for the common action. Its eight cases cover
evaluation, variable lookup, and return to a continuation.

The nested prime-power pairing is chosen for simple formal proofs.
Its natural codes can be very large even for small terms.

Load `lambda-pr-step.elf` after `lambda-machine.elf` and
`lambda-pr-pairs.elf`.

[lambda-to-pr.elf](../computability/lambda-to-pr.elf) connects the numeric
transition program to the [generic numeric runner](lambda-pr-run.md).
The runner searches for a finite step count at which the tag indicates
halt. The two directions `db-pr-machine-sound` and
`db-pr-machine-reflect` relate its partial recursive evaluation to
finite lambda machine execution on any encoded initial state.

`db-pr-initial-witness` produces an initial code for every closed,
well-scoped de Bruijn term. The two closing theorems apply to a
higher-order term denoted by that de Bruijn term.

- `db-pr-lambda-sound` turns a terminating lambda evaluation into a
  partial recursive evaluation that returns an encoding of a closure
  quoting to the lambda result.
- `db-pr-lambda-reflect` turns a terminating partial recursive
  evaluation into the corresponding lambda evaluation, with evidence
  that the resulting closure both carries the returned code and
  quotes to the recovered lambda value.

The code interface takes a program and returns a closure code. The
development uses denotation as a premise and currently has no internal
reifier for arbitrary higher-order syntax.

Load `lambda-to-pr.elf` after `lambda-pr-step.elf` and
`lambda-pr-run.elf`.

## Scott numeral inputs and outputs

[lambda-pr-scott.elf](../computability/lambda-pr-scott.elf) uses the same
Scott numerals as the compiler from partial recursive functions to lambda
calculus. `db-pr-scott` is a primitive recursive program that constructs
the de Bruijn numeral code for a Peano input. The checked relation
`db-scott-denote` connects that syntax to the higher-order numeral even
when it occurs under binders.

The binary partial recursive program `db-pr-apply` takes a closed
program code and a number. It constructs the application to the Scott
numeral and runs the interpreter. `db-pr-apply-sound` and
`db-pr-apply-reflect` check that termination agrees in both directions
and that the returned code represents a closure quoting to exactly
the lambda result.

If the lambda result is a Scott numeral, `db-pr-apply-numeric-result`
connects the returned closure code to the represented Peano number
through `db-pr-scott-output`. That relation is the input specification of
the decoder below.

Load `lambda-pr-scott.elf` after `pr-to-lambda.elf` and
`lambda-to-pr.elf`.

[lambda-scott-observe.elf](../computability/lambda-scott-observe.elf)
checks that two closed lambda probes distinguish the zero and successor
cases of any runtime closure quoting to a canonical Scott numeral.
`db-scott-observe-correct` produces the probe execution and a physical
marker. The zero marker has a variable body. The successor marker has
an application body and stores a closure quoting to the predecessor in
the first environment slot. `db-scott-observe-exec` places observation
in the ordinary continuation machine.

Load `lambda-scott-observe.elf` after `lambda-pr-scott.elf`.

[lambda-pr-scott-decode.elf](../computability/lambda-pr-scott-decode.elf)
implements the observer as a numeric partial recursive program. On a
canonical numeral closure the decoder tests the marker and either halts
with the current count or increments it and takes the predecessor
closure from the marker's environment. `db-pr-decode-sound` checks
that the resulting count is the represented Peano number for every
closure satisfying `db-pr-scott-output`.

`db-pr-number-apply` combines raw Peano input, evaluation of the
Scott application, and decoding back to a raw Peano result.

- `db-pr-number-apply-sound` transfers any lambda evaluation with a
  canonical Scott result to a partial recursive evaluation returning the
  corresponding Peano number.
- `db-pr-number-apply-reflect` transfers any terminating numeric
  application back to a terminating lambda application. When the
  result is canonical, `db-pr-decoded-numeral-unique` shows its number
  agrees with the decoder's returned number.
- `db-pr-specialize-closed` constructs a constant partial recursive
  program for the code of any fixed closed de Bruijn term. Applying
  `db-pr-specialize` to that constant gives a unary numeric program.
  `db-pr-specialize-sound` and `db-pr-specialize-reflect` check
  agreement with the binary interpreter at that fixed program code.

These results give numeric equivalence for closed de Bruijn programs
whose terminating applications to Scott inputs produce canonical Scott
results. The decoder observes a protocol and makes no claim to
recognize canonical syntax among arbitrary lambda values. Load
`lambda-pr-scott-decode.elf` after `lambda-scott-observe.elf`.
