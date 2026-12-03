# DFA emptiness and regular right quotients

`computability/automata-emptiness.elf` decides whether a DFA accepts any
word by comparing it with the one-state empty automaton. `ae-decide` returns
an equivalence certificate when the language is empty. Otherwise it returns
an accepted word and a shortestness certificate. `ae-witness-shortest`
refutes any strictly shorter accepted word, and `ae-no-accept` proves that
all runs of a machine certified empty reject.

For languages `L` and `S`, the right quotient `L / S` contains a word
`w` exactly when some `s` in `S` has `ws` in `L`. The empty
word is allowed in either position.

- `computability/automata-regular-quotient.elf` decides if two automata
  have a shared accepting word by building their intersection and checking
  it for emptiness. A positive test yields a shared word. A negative test
  refutes any proposed shared accepting word.
- `computability/automata-regular-quotient-table.elf` implements
  `aq-quotient-build`. At each state of the DFA for `L`, it tests for
  a shared accepting word between the DFA for `S` and the DFA for `L`
  started at that state. The test becomes the state's acceptance bit.
  The compiler preserves the number of states, initial state, and transitions.
- `computability/automata-regular-quotient-correct.elf` proves that this
  construction computes the specified right quotient. `aq-quotient-sound`
  extracts an explicit qualifying suffix from an accepting run.
  `aq-quotient-complete` turns a qualifying suffix into acceptance by the
  quotient. `aq-quotient-rejects` refutes a qualifying suffix when the
  quotient rejects. The proof splits a run at the end of the prefix and uses the
  proven transition correspondence to align the continuation state.

Load the files in this order after `automata-product-correct.elf` and
`automata-equivalence-decision.elf`. The quotient correctness proof also
uses the path split in `automata-homomorphism-inverse.elf`. Finally load
`automata-regular-quotient-examples.elf` after the product examples for
the empty and universal one-state checks.
