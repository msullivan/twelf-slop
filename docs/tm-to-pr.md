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
