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
