# Packed CNF normalization to 3-CNF

`sat3-cnf-build` normalizes any finite CNF. It retains clauses of
width zero through three. A longer clause `a ∨ b ∨ C` is split into
`a ∨ b ∨ p` and `¬p ∨ C`, where `p` is fresh. The compiler continues
on the second clause, whose width is one smaller. Separate clauses
receive disjoint sets of fresh variables.

`sat3-cnf-forward` extends a satisfying assignment to the fresh
variables. `sat3-cnf-back` recovers a satisfying assignment of the input
by dropping the leading fresh prefix. In the split, choosing
`p = false` makes the second clause true when either of the first
two literals was the source witness. Otherwise the input witness lies
in `C`, and the compiler chooses `p = true`. The converse follows by
examining the literal that witnesses the first output clause.

`sat3-packed-normalize` takes the header and body encodings of a
well-formed packed input and produces a packed output. Its specification
records that an input at arity `n` with `c` clauses becomes a formula at
arity `n + k` with `c + k` clauses. Here `k` is exactly the sum of each
source clause's width beyond three. The output keeps the same original
variables after the fresh positions. `sat3-packed-forward` and
`sat3-packed-back` prove the equivalence for the packed SAT language.

For a complete input of `s` bits, `sat3-packed-size` bounds the
complete output by `(4s + 1)(2s + 2)` bits, including the unary arity
header. The number of output clauses is at most the input's structural
weight, which charges for each clause and literal occurrence. The output
arity is at most twice the input bit length, and the output structural
weight is at most four times that length. This is a serialized size
bound. It leaves an explicit native runtime bound for the normalization
machine open.

Load `logic/sat-three-split.elf`, `sat-three-prefix.elf`,
`sat-three-clause.elf`, `sat-three-formula.elf`, and
`sat-three-count.elf` in that order after `sat-circuit-size.elf`.
Load `sat-three-packed.elf`, `sat-three-size.elf`, and
`sat-three-packed-bound.elf` after the tableau codec and bit bounds.
The final arithmetic uses `graph-finite.elf`,
`multitape-cost-footprint.elf`, and `poly-reduction-polynomials.elf`.

## Total reducer on raw bitstrings

`sat3-total-build` parses any finite input bitstring. It uses the
existing bounded SAT parser with a dummy assignment to recover the
syntax. A complete scan supplies the original encoding witnesses.
An absent header delimiter, rejected body, or trailing bits yields
proof that the input has no packed SAT model. In those cases the
output is a four-bit encoding of a single empty clause at arity zero.

`sat3-total-width` gives the output's header, body, and width
certificate. `sat3-total-forward` and `sat3-total-back` prove packed SAT
equivalence on all inputs. `sat3-total-size` gives the common bound
`(4s + 1)(2s + 2) + 2`, including when the input is empty. Examples
check the malformed empty bitstring, the valid empty formula, and a
four-literal clause that introduces one fresh variable.

Load `sat-three-parse-rejection.elf`, `sat-three-parse.elf`, and
`sat-three-total.elf` after the normalization files and
`sat-packed-verifier-total-correct.elf` and
`sat-packed-verifier-evidence.elf`.
