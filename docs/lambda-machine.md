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
