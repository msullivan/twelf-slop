# Fixed-word quotients of binary regular languages

[The DFA quotient signature](../computability/automata-word-quotients.elf)
constructs three languages from a binary DFA and fixed words.

- `aq-left-build` constructs the language of words whose concatenation
  after a fixed prefix is accepted. It runs the prefix to obtain a new
  initial state and keeps the table.
- `aq-right-build` constructs the language of words whose concatenation
  before a fixed suffix is accepted. It retains the start state and
  transitions. For each state, the compiler runs the suffix and uses the
  reached state's accepting bit as the new accepting bit.
- `aq-context-build` constructs the language of words accepted between
  a fixed prefix and a fixed suffix.

Each compiler preserves the number of states. Its forward and back
theorems transport acceptance derivations at the same Boolean bit,
including rejection. A query checks both accepted and rejected words
for the even-parity DFA with one appended at either end.

Load `computability/automata-word-quotients.elf` after
`automata-complement.elf`, the minimization signatures through
`automata-min-separate.elf`, and `automata-nerode-table.elf`.
