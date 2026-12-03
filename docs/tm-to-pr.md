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
blank and an empty stack. The tag 1 marks a halt with the current
configuration, and the tag 0 marks the next configuration.

[tm-to-pr-table.elf](../computability/tm-to-pr-table.elf) compiles each
finite transition table, including moves in both directions and
implicit halting for absent rows. The generated function takes a
configuration code and returns a tagged configuration code. The total
metatheorem `tm-pr-tick-eval` produces both the machine's transition
derivation and an evaluation of its generated partial-recursive
program. The codes agree by the result relation.

Load both files after `computability/turing.elf` and
`computability/tm-to-pr-code.elf`, in the order above.
