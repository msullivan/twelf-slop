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
