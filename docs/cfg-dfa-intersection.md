# Intersecting a context-free language with a regular language

`ci-intersection-build` takes a binary CNF grammar and a binary DFA.
It compiles a new CNF grammar for their intersection. For a grammar
with `n` nonterminals and a DFA with `m` states, the new grammar has
`n × m × m + 1` nonterminals.

Most nonterminals are triples consisting of a source nonterminal, a DFA
entry state, and a DFA exit state. A terminal alternative is emitted if
its letter takes the entry state to the exit state. A binary alternative
is emitted for every possible DFA state between its two child parses.
The added root combines the compiled alternatives for the original
start symbol, the DFA start state, and each accepting DFA exit state.
The root's epsilon flag is the conjunction of the source flag and the
DFA start state's acceptance bit.

`ci-intersection-sound` projects any parse of the compiled grammar to
a parse of the source grammar and an accepting DFA run.
`ci-intersection-complete` constructs a parse in the compiled grammar
from those two input derivations. Both results cover the empty word.

Load the following signatures in order after `cfg-language.elf`,
`cfg-unit-rows.elf`, `automata-nerode-table.elf`,
`automata-product-index.elf`, and `automata-transition-map-count.elf`.

1. `computability/cfg-dfa-path.elf` and `cfg-dfa-annotated.elf` link
   source parses to DFA runs over their nonempty yields.
2. `cfg-dfa-labels.elf`, `cfg-dfa-rows.elf`, and
   `cfg-dfa-row-members.elf` encode triples and compile exactly their
   valid production alternatives.
3. `cfg-dfa-compile.elf`, `cfg-dfa-table-members.elf`, and
   `cfg-dfa-compile-pieces.elf` assemble the grammar and verify lookup,
   root membership, and the two translations for annotated subparses.
4. `cfg-dfa-intersection.elf` verifies whole-language soundness and
   completeness. `cfg-dfa-intersection-examples.elf` checks that a
   grammar for epsilon, `00`, and `01`, intersected with the DFA for
   words without a one, accepts exactly the first two of these examples.
