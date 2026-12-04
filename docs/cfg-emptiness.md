# Grammar emptiness and inclusion in a regular language

`cfg-productive-seeds.elf` scans a binary CNF grammar for nonterminals
with terminal productions. `cfg-productive.elf` proves that treating
these nonterminals as nullable seeds gives exactly the nonterminals
that can produce a nonempty word. The two translations turn a source
parse into a productivity derivation and turn a productivity derivation
back into a source parse with a concrete word.

`cfg-emptiness.elf` implements `cy-decide`. If the grammar admits
epsilon, it returns that witness. Otherwise it uses the checked
nullable saturation on the terminal-producing seeds. The result gives
either an accepted word and parse or a certificate that
`cy-empty-refute` uses to refute any proposed membership.

`cfg-dfa-inclusion.elf` implements `cr-decide`. It complements the
supplied DFA, intersects the complement with the grammar, and decides
emptiness. The positive branch gives a certificate from which
`cr-contained-sound` constructs a DFA accepting run for any grammar
word. The negative branch returns a specific word, its grammar parse,
and its rejecting DFA run.

Load `automata-complement-proof.elf` after `automata-complement.elf`
and `automata-min-language.elf`. Load `cfg-productive-seeds.elf`,
`cfg-productive.elf`, and `cfg-emptiness.elf` in that order after
`cfg-language.elf`, `cfg-nullable-correct.elf`, and
`automata-equivalence-graph.elf`. Then load `cfg-dfa-inclusion.elf`
after `cfg-dfa-intersection.elf` and the preceding files.

`cfg-emptiness-examples.elf` checks an unproductive self-cycle,
a productive binary start rule with witness `00`, and both inclusion
outcomes for a singleton grammar.
