# Reversal of regular languages

`computability/automata-word-reverse.elf` computes reversal of binary words.
It proves uniqueness, involution, and reversal of concatenation with the
operands exchanged.

`computability/regex-reverse.elf` reverses a regular expression by reversing
both operands of each concatenation and exchanging their order. Its checked
matching theorems apply in both directions. For a Kleene star, the proof
reverses each repeated chunk and reverses the sequence of chunks.

`computability/automata-reverse.elf` implements `rv-dfa` by state elimination,
expression reversal, and Thompson subset determinization. `rv-dfa-exact`
proves equality of the original DFA's acceptance bit on a word and the new
DFA's bit on its reversal. The construction may increase the state count.

Load these files in order after `regex-homomorphism-correct.elf`,
`automata-nerode-table.elf`, and `automata-complement.elf`.

`automata-reverse-equivalence.elf` constructs the existing DFA equivalence
certificate for the reversal of equivalent DFAs and for the double reversal
of a DFA against its original. Load it after `automata-reverse.elf` and
`automata-equivalence-decision.elf`. Load `regex-reverse-examples.elf`
after `regex-reverse.elf` for closed checks of literal sequences and
Kleene-star chunk reversal.
