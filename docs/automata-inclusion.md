# Inclusion of binary DFA languages

`computability/automata-inclusion.elf` builds the Boolean product for
the language difference and tests whether the difference is empty.
`ai-decide` returns yes with an inclusion certificate, or no with a
word accepted on the left and rejected on the right. The failure
witness is shortest among counterexamples in this direction. The
theorem `ai-no-shorter` refutes every strictly shorter counterexample.

`ai-included-sound` converts an inclusion certificate and an accepting
left run into an accepting right run on the same word.

`computability/automata-inclusion-equivalence.elf` proves that an
existing DFA equivalence certificate gives an inclusion certificate,
and two opposite inclusion certificates give equivalence. Use
`ai-from-equivalent` and `ai-mutual-equivalent` for these conversions.

Load the files above in order after `automata-product-correct.elf`
and `automata-emptiness.elf`. Then load
`computability/automata-inclusion-examples.elf` for closed checks of
both decision outcomes.
