# Regular left and two-sided quotients

`computability/automata-regular-left-quotient.elf` compiles a DFA for the
words `w` such that `pw` belongs to a supplied language `L` for some
`p` in a supplied prefix language `P`. The compiler `aq-left`
reverses the two languages, computes the regular right quotient of the
reversals, and reverses that result. `aq-left-sound` extracts a matching
prefix and both membership proofs. `aq-left-complete` turns those
proofs into an accepting run of the constructed machine.

`computability/automata-regular-context-quotient.elf` compiles a DFA for
the words `w` such that `pws` belongs to `L` for some `p` in
`P` and `s` in a supplied suffix language `S`. The compiler
`aq-context` takes the right quotient by `S`, then the left quotient
by `P`. `aq-context-sound` extracts both words and all three
membership proofs. `aq-context-complete` constructs acceptance from
those witnesses. Prefixes and suffixes can be empty words in either
construction.

Load the two signatures in order after `automata-reverse.elf` and
`automata-regular-quotient-correct.elf`. The reversal step uses
Thompson subset construction and may increase the state count.
