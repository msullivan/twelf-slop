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
two-state machine that accepts precisely when the number of ones is even
on two sample words.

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
