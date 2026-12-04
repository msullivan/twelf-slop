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

## Tseitin translation

The [gate signature](../logic/sat-gates.elf) computes clauses for constants,
negation, conjunction, and disjunction. Its Boolean cases verify that
the clauses hold exactly when the proposed fresh bit is the gate's
actual output. Each gate introduces one fresh variable.

The [circuit signature](../logic/sat-circuit.elf) represents gates in
topological order. Their operands can refer to inputs or to the outputs
of preceding gates. It adds a unit clause forcing the designated final
signal to be true. Since a newly introduced variable takes the first
position, the compiler shifts existing constraint indices at each
step. The [structural proofs](../logic/sat-circuit-clauses.elf) show
that this shift preserves and reflects satisfaction for either value
of the added bit. They also show that appending clause lists is conjunction.

`sat-circuit-to-cnf` constructs a formula for every circuit.
`sat-circuit-model` extends any input on which the circuit returns
true to a model of that formula. In the other direction,
`sat-circuit-model-back` recovers an input and a true circuit run
whose full signal assignment is exactly the given formula model.

Load `logic/sat-gates.elf`, `logic/sat-circuit-clauses.elf`, and
`logic/sat-circuit.elf` after the verifier.

The [size proof](../logic/sat-circuit-size.elf) constructs a certificate
that a circuit with `g` gates produces at most `3g + 1` clauses,
each of width at most three. The count comes from three available
clauses per gate and one for the output. The proof measures clause
count and width. In particular it leaves the bit cost of encoding
indices and the runtime cost of repeated index shifts separate.

The [composed solver](../logic/sat-circuit-decision.elf) either returns
a true circuit run or produces a compile derivation and a CNF
refutation. `sat-circuit-no-true` turns any purported true circuit run
into a contradiction with such a refutation. Queries cover a four-gate
exclusive-or circuit with two inputs and a constant-false circuit
with zero inputs.

Load `logic/sat-circuit-size.elf` and `logic/sat-circuit-decision.elf`
after the search and circuit signatures.

## Resolution certificates

The [resolution signature](../logic/sat-resolution.elf) checks a second
kind of refutation certificate. A proof tree uses an input clause or
resolves two prior clauses. Each step identifies one positive and one
negative occurrence of its pivot and concatenates the residual clauses.
The pivot can occur anywhere in either parent. `sat-resolution-sound`
proves that a model of the input formula satisfies every derivable clause.
`sat-resolution-refute` turns an empty-clause derivation and any purported
model into a contradiction. A checked one-step certificate refutes the
pair of opposite unit clauses.

Load the resolution signature after the verifier and example signatures.
