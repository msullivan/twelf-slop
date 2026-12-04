# Turing-machine simulation by partial recursive functions

## Numeric representation

[tm-to-pr-code.elf](../computability/tm-to-pr-code.elf) constructs programs
in the arity-indexed partial-recursive language. It gives checked
evaluation derivations for predecessor, branching on zero, parity,
halving, and pairing. The pair code for `(x, y)` is `2^x(2y + 1)`.

The two projections search for the first odd number in the sequence
that repeatedly halves the code. The first projection returns the
number of halvings. The second projection halves the odd number
once more. For every derivation of a pair code, Twelf checks that
the encoding program and both projection programs evaluate to the
specified results. The projections use minimization and can be
undefined outside the positive pair codes.

Load `math/nat.elf` and `computability/partial-recursive.elf` before
this file.

## Finite tables and tapes

[tm-to-pr-step.elf](../computability/tm-to-pr-step.elf) encodes a finite
tape stack as zero for empty and a pair for a cell. A tape code nests
pairs for the left stack, current symbol, and right stack. The
configuration pairs a numbered state with a tape. Empty stacks pop to a
blank and an empty stack. The tag 0 marks a halt with the current
configuration, and the tag 1 marks the next configuration.

[tm-to-pr-table.elf](../computability/tm-to-pr-table.elf) compiles each
finite transition table, including moves in both directions and
implicit halting for absent rows. The generated function takes a
configuration code and returns a tagged configuration code. The total
metatheorem `tm-pr-tick-eval` produces both the machine's transition
derivation and an evaluation of its generated partial-recursive
program. The codes agree by the result relation.

Load both files after `computability/turing.elf` and
`computability/tm-to-pr-code.elf`, in the order above.

## Halting and final configuration

[tm-to-pr-correct.elf](../computability/tm-to-pr-correct.elf) aligns the
native transition relation and the compiled tick function in both
directions. It uses native transition determinism and partial-recursive
evaluation determinism to match the arbitrary input derivation with the
one constructed by `tm-pr-tick-eval`.

[tm-to-pr-run.elf](../computability/tm-to-pr-run.elf) compiles each table
to one unary partial-recursive program. Independently, its input encoder
maps each initial configuration to a tagged natural number. Both
`tm-pr-compile` and `tm-pr-initial` are total. The program uses primitive
recursion to iterate its tick function and minimization to find the first
halt tag. Twelf checks both directions of halting correspondence:

- `tm-pr-halt-preserve` converts a native halting derivation to evaluation
  of the compiled program, with the final configuration's numeric code
  as its result.
- `tm-pr-halt-reflect` converts any successful evaluation on an encoded
  input back to a native halting derivation. The same code represents
  the final configuration in both models.

This correspondence uses arbitrary tables and configurations, including
a table with no row for the starting state. The input is a numeric encoding
of the full machine configuration. It is separate from any convention for
representing a numerical function's input and output on a Turing tape.

Load `tm-to-pr-correct.elf` after the table compiler and
`turing-determinism.elf`, then load `tm-to-pr-run.elf` after the generic
runner in `lambda-pr-run.elf`.

## Composing the translation with the lambda compiler

[tm-to-pr-lambda.elf](../computability/tm-to-pr-lambda.elf) composes the
two verified compilers. It gives a lambda body for any finite table and
encodes the initial configuration as its singleton tuple argument.
The compiled body terminates exactly when the Turing machine halts,
and its result is the Scott numeral for the final configuration code.
The checked theorems are `tm-lam-halt-preserve` and
`tm-lam-halt-reflect`. Load this file after `tm-to-pr-run.elf` and
`pr-lambda-reflection.elf`.

## Injectivity of the machine encoding

[tm-to-pr-injective.elf](../computability/tm-to-pr-injective.elf) proves
that a numeric configuration code determines the original state's
number and tape exactly. The tape identity includes the stored left
and right stacks and the current symbol, including any explicit blank
cells. The proof reconstructs the components with the verified pair
projections and uses determinism of partial-recursive evaluation to
equate their results. Load this file after `tm-to-pr-step.elf` and
`turing-determinism.elf`.
