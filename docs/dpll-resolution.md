# DPLL to factored resolution

A DPLL refutation of a bounded CNF can be translated into a resolution
derivation of the empty clause from that same CNF. The result uses the original
positive/negative pivot rule and an explicit structural rule for clauses. A
structural step supplies evidence that every literal of its input is present
in its output. This allows exchange, weakening, and factoring equal literals.
Clauses remain lists, so both input duplicates and duplicates created by
resolution are supported. The construction produces proof trees and does not
establish a bound on the translation's size.

## Checked results

All the following totality claims use the empty world, so the theorem inputs
are closed LF objects.

| Declaration | Inputs | Checked output |
| --- | --- | --- |
| `sat-factored-resolution-sound` | A resolution derivation of a clause and evidence that an assignment satisfies its premises | Evidence that the same assignment satisfies the derived clause |
| `sat-factored-resolution-refute` | A resolution derivation of the empty clause and a satisfying assignment for its premises | A contradiction |
| `dpll-lift-derivation` | A branch restriction, the literal made false by that branch, a clause lift, and a resolution derivation in the restricted formula | A resolution derivation of the lifted clause prefixed by the branch literal, from the original formula |
| `dpll-to-resolution` | Any DPLL refutation tree | A factored resolution refutation of the same formula |
| `sat-resolve-decide` | An arity and any CNF at that arity | A satisfying assignment and its proof, or a factored resolution refutation |
| `sat-resolution-complete` | An arity, a CNF, and an exhaustive Boolean refutation from the representation used by `sat-decide` | A factored resolution refutation of that formula |

The decision theorem gives completeness for every unsatisfiable bounded CNF.
The model outcome includes evidence of satisfaction, so only the refutation
outcome can occur when the CNF is unsatisfiable. The last theorem also checks
this implication explicitly for the exhaustive refutation certificates in
[`sat-search.elf`](../logic/sat-search.elf).

## Translation

Take a branch assigning variable (x) to a bit. The guard is the literal that
is false on that branch. The lift reinstates the variable position in each
retained literal, then adds the guard to every derived clause.

For a retained premise, each original literal either survives restriction or
equals the guard. This gives a structural step from the original premise to
the lifted clause. A structural step inside the branch lifts by preserving
literal membership. A resolution step inside the branch lifts by reinstating
its pivot and resolving below the two guards. The resolvent contains two
guards, which a structural step contracts.

A branch refutation lifts the empty clause into the singleton guard. At a
DPLL split the guards are complementary, so resolving them gives the empty
clause. At a unit step the forced premise is complementary to the guard. An
explicit conflict is already an empty premise. A false ground evaluation
identifies an empty premise because there can be no literals over zero
variables.

## Files and examples

Load [`sat-resolution-structural.elf`](../logic/sat-resolution-structural.elf)
after [`sat-resolution.elf`](../logic/sat-resolution.elf). After all the
prerequisites listed in [the DPLL documentation](sat-dpll.md), load these files
in order.

1. [`sat-dpll-resolution-lift.elf`](../logic/sat-dpll-resolution-lift.elf)
   checks reinserting a variable in the clauses and rules used by a branch.
2. [`sat-dpll-resolution-guard.elf`](../logic/sat-dpll-resolution-guard.elf)
   proves the derivation lifting invariant.
3. [`sat-dpll-resolution.elf`](../logic/sat-dpll-resolution.elf) checks the
   whole-tree translation, the decision and completeness results, and examples
   exercising duplicated pivots, splitting with unit propagation inside each
   branch, and a satisfiable formula whose unit occurs at the second variable.
