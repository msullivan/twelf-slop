# Certified 2-SAT

`sat2-decide K F Result` decides a closed 2-CNF over an explicit finite
set of `K` atoms. It returns a valuation with a satisfaction derivation,
or an atom together with implication paths in both directions between
its complementary literals. `sat2-refutation-sound` uses the paths to
refute any proposed satisfying valuation.

## Formulas and valuations

A `sat2-cnf K` is a list of two-literal clauses over bounded atoms.
An atom's positive and negative literal have consecutive codes
`2i` and `2i + 1`. The `sat2-valuation K` type has one truth bit per
atom. Satisfaction is defined by evaluating literals against those bits
and requiring a true literal in each clause. A unit clause can be
expressed by repeating its literal.

The solver adds both polarities of each atom to the vertex enumeration.
This includes atoms that never occur in the formula.

## Decision and proofs

For each clause with literals `L` and `R`, the compiler emits the
implications from the complement of `L` to `R` and from the complement
of `R` to `L`. The solver computes the
[strongly connected components](graph-scc.md) of this graph and a
topological order of the condensation.

- **Refutation.** If a literal and its complement lie in the same
  component, there are implication paths in both directions. Any
  valuation makes one of the two literals true. If it satisfies the
  formula, truth propagates along implications, forcing the other
  literal true as well. This contradicts complementarity.
- **Model.** Otherwise, assign each atom so that its later literal in
  the condensation order is true. Each implication weakly increases
  component rank. If a clause were false, each of its two literals
  would have lower rank than its complement. The two implication edges
  and the two strict increases to the complements would form a strict
  rank cycle, which is impossible.

The results certify termination and correctness. The implementation uses
the SCC library's proof-producing graph searches.

## Verification and load order

Load the graph SCC development through `math/graph-scc-order.elf`, then
load these signatures in sequence.

1. [Bounded syntax and semantics](../logic/sat-two.elf)
2. [Peano order](../logic/sat-two-order.elf)
3. [Deterministic evaluation](../logic/sat-two-eval.elf)
4. [Implication graph and refutation soundness](../logic/sat-two-graph.elf)
5. [Component ranks](../logic/sat-two-rank.elf)
6. [Rank-guided assignment](../logic/sat-two-assignment.elf)
7. [Satisfaction and decision](../logic/sat-two-decision.elf)
8. [Executable examples](../logic/sat-two-examples.elf)

Twelf checks the universal theorems with `%total` in the empty LF
context. The executable queries verify a positive unit clause's model,
a refutation of conflicting unit clauses, and a model of a clause
involving two different atoms.
