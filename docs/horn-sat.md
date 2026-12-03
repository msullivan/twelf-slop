# Horn satisfiability

`horn-cnf-solve` decides satisfiability for bounded CNFs whose
clauses contain at most one positive literal occurrence. It accepts
arbitrary literal ordering, repeated negative literals, empty
clauses, and formulas with unused variables. A clause outside this
fragment comes with a witness of two positive occurrences.

The classifier interprets a clause as an implication. Its negative
variables form a finite powerset antecedent. A positive literal
supplies the head variable, and a clause with no positive literal
has false head. Every true antecedent must therefore force its
positive head or produce a conflict.

Forward chaining starts at the empty set. Each pass through the
theory either finds a rule that adds a previously unselected
variable, finds a triggered false head, or certifies that every
rule is satisfied. The trace proves that each addition is
forced in every model of the theory. Its length is exactly the
number of selected variables in its final state, and this count
is at most the declared variable arity. The bound applies to
both successful and conflicting runs.

The successful answer includes a satisfying assignment for the
original CNF. `horn-cnf-least-below` proves that its selected
variables occur in every satisfying assignment.
`horn-cnf-refutation-sound` uses the conflict trace to refute any
proposed ordinary SAT model of the input CNF. `horn-cnf-class-conflict`
proves that a reported non-Horn formula cannot have a complete Horn
view. It is a syntax result and makes no claim about satisfiability.

## Load order and checks

After `math/finite-powerset-implication.elf`, load these signatures
from `logic/` in order. The CNF bridge also needs `sat.elf` and
`sat-verifier.elf`.

1. `sat-horn.elf`
2. `sat-horn-trace.elf`
3. `sat-horn-solve.elf`
4. `sat-horn-cnf-view.elf`
5. `sat-horn-cnf-assignment.elf`
6. `sat-horn-cnf-antecedent.elf`
7. `sat-horn-cnf-model.elf`
8. `sat-horn-cnf-solve.elf`
9. `sat-horn-examples.elf`

The examples check the exact two-addition least model for a fact
and an implication with a repeated negative literal, the conflict
obtained by adding a prohibition, an empty clause at arity zero,
an empty theory at arity one, and detection of a clause with two
positive literals.

## Dual-Horn CNFs

`dual-horn-solve` decides formulas with at most one negative literal
occurrence per clause. It complements every literal, calls the Horn
solver, and complements the returned assignment. Simultaneously
complementing literals and assignment bits preserves clause and CNF
truth. Taking set complements reverses inclusion, so the Horn least
model becomes the greatest satisfying assignment of the original
formula. `dual-horn-greatest-above` proves that it contains the true
variables of every satisfying assignment. The Horn addition count
becomes the number of false variables in this greatest model.

`dual-horn-refutation-sound` yields an ordinary SAT contradiction
from any satisfying assignment of a refuted formula. A syntax
rejection exhibits two positive occurrences in a complemented
clause, which are two negative occurrences of the original clause.

Load `logic/sat-dual-horn-complement.elf`,
`logic/sat-dual-horn-solve.elf`, and
`logic/sat-dual-horn-examples.elf` in that order after the Horn CNF
bridge and `math/finite-powerset-map-forall.elf`. The examples reuse
the Horn example literals.

`logic/sat-dual-horn-native.elf` additionally exports the existing
`sat-refute sat-frame/root` certificate. That optional conversion
runs the ordinary exhaustive SAT search and rules out a satisfying
branch using the dual-Horn conflict. The dual-Horn decision and its
direct contradiction proof use Horn forward chaining. Load the
native export after `sat-dual-horn-solve.elf` and `sat-search.elf`.

## Positive assumptions

`horn-solve-seeded` and `horn-cnf-solve-seeded` accept a finite set of
variables required to be true. Forward chaining starts from that set.
A successful assignment satisfies the assumptions and is contained
in every other satisfying assignment that extends them. A seeded
conflict refutes every satisfying assignment extending the seed.

The count certificate records the seed and final cardinalities.
Their difference is exactly the number of strict additions, which
is at most the arity minus the seed cardinality. The examples check
one forced addition, a conflict after that addition, and zero
additions from an already saturated seed.

Load `logic/sat-horn-seeded.elf`, `logic/sat-horn-seeded-cnf.elf`,
and `logic/sat-horn-seeded-examples.elf` in that order after the Horn
CNF bridge. The examples reuse the Horn example literals and rule.
