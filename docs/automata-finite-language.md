# Deciding whether a DFA language is finite

`computability/automata-length-threshold.elf` builds a countdown DFA with
`n + 1` states. It accepts binary words of length at least `n).
`af-threshold-eval` proves exact agreement with the length comparison.

`computability/automata-finite-language.elf` intersects the input DFA
with the threshold DFA for its own state count and decides emptiness.
If the intersection is empty, `af-finite-bound` proves that every accepted
word is strictly shorter than the state count. If the intersection is
nonempty, its accepted word is long enough to apply the constructive pumping
lemma. `computability/automata-infinite-language.elf` proves that the pump
provides accepted words at least as long as any specified bound. The decision
returns yes for finiteness and no for infinitude.

`computability/automata-finite-language-trie.elf` builds a finite trie
from a finiteness certificate. Edges labeled zero or one follow the original
DFA transitions. A node includes the word reaching it exactly when the
original state accepts. `af-finite-trie-sound` and
`af-finite-trie-complete` prove that this trie represents the entire
language. The trie construction can grow exponentially as the depth
increases.

Load the files above in order after `automata-pumping.elf` and
`automata-regular-quotient.elf`. The closed finite and infinite cases
in `automata-finite-language-examples.elf` load after the decision.
