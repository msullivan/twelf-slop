# Constructive CNF satisfiability

The [CNF signature](../logic/sat.elf) represents variables by bounded
indices. Positive and negative literals share an arity index with
their clauses, formulas, and assignments. The index lets assignment
lookup cover every well-formed input, including the fact that there
is no literal at arity zero. A declarative satisfaction witness
selects a true literal in every clause.

The [verifier proofs](../logic/sat-verifier.elf) check that evaluating
a formula on an assignment returns a unique Boolean and that the
Boolean is true exactly when declarative satisfaction holds.
`sat-eval-build` computes the Boolean together with its derivation.
`sat-eval-conflict` derives an inhabitant of the empty
`sat-contradiction` type from two derivations claiming opposite results
on the same formula and assignment.

The [decision procedure](../logic/sat-search.elf) branches over the
variables in index order. Its frame records the already assigned
prefix, and its arity counts the variables still free.
`sat-decide` produces either an assignment with a declarative
satisfaction witness or a finite refutation tree. A refutation
branches on both values of the next variable and carries a false
evaluation at every complete assignment. `sat-no-model` checks that
any purported satisfying assignment conflicts with the refutation.
Its proof follows the one path in the tree compatible with that
assignment.

The solver enumerates all assignments before merging branch results.
This is an exponential search and its refutation trees may have
exponentially many leaves. The assignment verifier makes one pass
over the clause and literal lists, with a lookup proportional to
the unary variable index at each literal. The Twelf theorems check
semantic correctness and termination.

The [queries](../logic/sat-examples.elf) cover an exclusive-or with
a concrete satisfying assignment, a contradictory pair of unit
clauses, the empty formula, and an empty clause at arity zero.

Load `math/nat.elf`, then `logic/sat.elf`, `logic/sat-verifier.elf`,
`logic/sat-search.elf`, and `logic/sat-examples.elf` in that order.
