# Deciding finiteness of a context-free language

`cj-finiteness-decide` decides finiteness of a binary CNF grammar
language. It checks emptiness directly, then intersects a nonempty
grammar with the DFA for lengths at least `2^n + 1`, where `n` is
the number of nonterminals.

- If the intersection is empty, `cj-finite-bound` proves that every
  accepted word has length below the cutoff. `cj-finite-trie-build`
  uses the certificate to build an exact finite trie, and
  `cj-finite-regex-build` turns it into an equivalent regular expression.
- If the intersection is nonempty, its witness supplies the
  context-free pumping decomposition. `cj-infinite-witness`
  constructs an accepted word at least as long as any given number.
  One of the two pumped fragments is nonempty, so repeating it enough
  times guarantees the requested length.

`cfg-general-finiteness.elf` lifts the decision, length bound,
arbitrarily long witnesses, and exact trie to general finite binary
grammars through checked CNF normalization.

Load the following signatures in order after
`cfg-dfa-intersection.elf`, `cfg-emptiness.elf`,
`cfg-pumping-lemma.elf`, `cfg-general-language.elf`,
`automata-finite-language.elf`, `automata-infinite-language.elf`,
`automata-finite-language-trie.elf`, and
`cfg-unary-period-repeat.elf`.

1. `cfg-finiteness.elf` and `cfg-infinite-language.elf`.
2. `cfg-finite-trie.elf` and `cfg-general-finiteness.elf`.
3. `automata-finite-trie-regex.elf` and `cfg-finite-regex.elf`.
4. `cfg-finiteness-examples.elf` after `cfg-pumping-examples.elf`.

The closed examples check the finite decision for an empty grammar,
the bounded trie for the singleton `0`, and an accepted word of at
least five letters produced by pumping a grammar for nonempty zero
strings.
