# Finite automata and regular expressions

## A verified derivative matcher

[The regular-expression signature](../computability/regex.elf) defines
expressions over the binary alphabet. It represents membership using the
usual inductive rules for union, concatenation, and Kleene star. A star
derivation uses nonempty repetitions, since empty repetitions can always
be discarded. This gives a single empty-word case for a star.

The synchronous matcher `re-accept` computes a Brzozowski derivative for
each input symbol and tests the final expression for nullability. All
three operations are total. The concatenation derivative uses the
right-hand derivative only when the left operand is nullable. The star
derivative concatenates the operand's derivative with the original
star. The implementation uses direct regular-expression syntax and can
construct large residual expressions.

[The correctness signature](../computability/regex-correct.elf) proves
that nullability agrees exactly with empty-word membership and that each
derivative recognizes exactly the language left after removing its
symbol. The theorems `re-accept-sound` and `re-accept-complete` then prove
that the Boolean matcher accepts exactly the expression's inductive
language. The example queries accept `0101` and reject `010` for
`(01)*`.

Load `regex.elf`, followed by `regex-correct.elf`.

## Deterministic finite automata

[The automaton signature](../computability/automata.elf) encodes a DFA
as an arity-indexed table of rows. Every row gives an acceptance bit
and one target for each symbol. The table length indexes all targets
and the starting state. A machine therefore always has a starting
state and can read either symbol from any state.

Twelf checks that lookup, symbol transitions, word paths, and acceptance
are total and that each has a unique result. Example queries check a
two-state machine on an even and an odd number of ones.

Load `automata.elf` after `math/nat.elf` and `regex.elf`.

## State elimination

[The path decomposition](../computability/automata-paths.elf) defines
paths with an explicit set of permitted interior states. When a state
is added, the path either already uses only the old states internally
or can be split into a prefix to the new state, a sequence of nonempty
returns to it, and a suffix. Twelf checks both the decomposition and
its inverse. Enumerating all table indices removes the interior
restriction and recovers ordinary DFA paths.

[The state-elimination compiler](../computability/automata-regex.elf)
builds a regular expression for each restricted source and target
pair. With no permitted interior states, it includes the empty word
if the endpoints coincide and a symbol for each direct transition.
Adding a state turns the three path segments into concatenation,
with a star for the repeated returns, and unions that branch with
the old expression. The compiler unions these expressions over
all accepting targets.

Twelf checks total compilation for every finite automaton.
`dfa-to-regex-sound` and `dfa-to-regex-complete` prove both directions
of the language equivalence. `dfa-regex-agree` proves that running
the derivative matcher on the compiled expression gives the same
Boolean as running the original DFA. Example queries exercise
successful and unsuccessful matches after compiling the even-ones
automaton. The output is direct regex syntax, so compilation can
duplicate subexpressions.

Load `automata-paths.elf` after `automata.elf`, then load
`automata-regex.elf` after both the path and regex-correctness
signatures.

## Thompson epsilon automata

[The Thompson construction](../computability/automata-thompson.elf)
gives every expression a finite, possibly nondeterministic graph over
symbol and epsilon transitions. Each syntax node contributes an
entry and exit. Injections keep sibling components disjoint, and
explicit boundary edges connect them for union, concatenation, and
star. The graph interpreter reads a word by following symbol edges
and may traverse epsilon edges without consuming input.

`th-from-match` constructs an accepting path from any membership
derivation. `th-to-match` reconstructs membership from any finite
accepting path. The star case splits at the loop-back edge and
discards empty trips, which may exist when the operand is nullable.
A checked example takes an epsilon-only trip through the star before
it exits. [The finite vertex enumeration](../computability/automata-thompson-finite.elf)
constructs a list of vertices for every expression and proves that
every vertex of the transition graph occurs in that list.

[The finite edge enumeration](../computability/automata-thompson-edges.elf)
constructs a flat list of labeled transitions and proves that every graph
transition occurs there. A listed path uses only members of this list.
`th-table-sound` and `th-table-complete` prove that the listed automaton
recognizes the expression on every word.

Load `automata-thompson.elf` after `regex.elf`, then load
`automata-thompson-finite.elf` and `automata-thompson-edges.elf`.
The construction below determinizes these epsilon automata.

## Decidable epsilon closure

[Adjacency](../computability/automata-thompson-adjacency.elf) checks a
source, label, and target by scanning the explicit edge list. The
Boolean result is true exactly when the table contains a matching edge.

[Epsilon reachability](../computability/automata-thompson-epsilon.elf)
is decided by a Warshall recurrence over a list of permitted interior
vertices. The base case tests a zero-edge path or an epsilon edge.
At each pivot, a path either already uses only the old vertices
internally or can reach the pivot and leave it through old vertices.
Repeated visits to the pivot can be deleted because epsilon paths
consume no symbols. Twelf checks both directions of the Boolean
reachability test. The recurrence recomputes subproblems rather than
caching them in a matrix.

Load the adjacency signature after the edge enumeration and
`regex-correct.elf`, then load the epsilon closure signature after
adjacency, the vertex enumeration, and `math/nat.elf`.

## Deterministic subset execution

[The subset machine](../computability/automata-thompson-subset.elf)
stores a bit per enumerated vertex. Its initial mask marks the entry
and every vertex reachable from it by epsilon edges. Each symbol step
first marks the vertices reachable by one matching edge and then
recomputes epsilon closure. The proofs characterize every output
mark by existence of a marked source with the corresponding route.

[Subset correctness](../computability/automata-thompson-subset-correct.elf)
relates the mask machine to listed Thompson paths for all words. To
prove completeness, a mask is closed under epsilon reachability
before every input symbol. In the other direction, each mark can be
traced back through a symbol edge and epsilon path. Acceptance tests
whether the exit is marked, so the total subset matcher accepts
exactly the original expression. Queries exercise acceptance and
rejection for `0*`.

Load the subset signature after epsilon closure, then load subset
correctness.

## Compilation from regular expressions to ordinary DFAs

[The DFA compiler](../computability/automata-regex-dfa.elf) enumerates
every Boolean mask and supplies a bounded index for each. It compiles
a table row for every mask with the same two transition targets and
exit test as subset execution, and records the index of the
epsilon-closed start mask.

`th-to-dfa` is total. `th-to-dfa-subset` converts each run of the
compiled DFA into a subset execution with the same Boolean result.
`th-to-dfa-sound` and `th-to-dfa-complete` establish language
equivalence, and `th-regex-dfa-agree` proves exact agreement with the
derivative matcher on accepting and rejecting inputs. Together with
state elimination, this gives checked compilation in both directions
between binary regular expressions and binary DFAs.

The compiler builds a row for all 2^n masks of an n-vertex graph.
It includes empty and unreachable subsets, and does no minimization.
Load the DFA compiler after subset correctness and `automata-regex.elf`.

## Complement

[The complement construction](../computability/automata-complement.elf)
flips the accepting bit of each DFA state. The start and labeled
transitions are preserved. Twelf checks that the resulting machine
returns the opposite Boolean on every word. Compiling an expression
to a DFA, complementing it, and eliminating its states produces an
ordinary expression for the complement language. The theorem
`re-complement-correct` checks that the derivative matchers for the
two expressions always return opposite bits.

Load the complement signature after the DFA compiler and state
elimination.

## Native decisions for binary DFAs

A binary DFA compiles to one fixed ternary single-tape table. Its
entry row copies the initial DFA state's actions, so any finite
initial state works with the literal native state-zero convention.
The machine consumes one input bit per move, writes the final row's
answer at the word terminator, returns to that cell, and stops. Its
clock is exactly `n+3` ticks for a word of length `n`. The forward
and reverse decision theorems identify the scanned native answer
with the DFA's own acceptance bit.
[automata-native-decider.elf](../computability/automata-native-decider.elf)
