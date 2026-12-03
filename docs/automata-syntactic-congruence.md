# Syntactic congruence and the transition monoid

Two words are syntactically congruent for a language if inserting either
word between the same prefix and suffix always gives the same membership
result. This development decides congruence for binary regular languages
using a checked DFA minimization certificate.

`computability/automata-word-action.elf` compares the state-to-state
actions of two words on a DFA. An agreeing result supplies runs from any
state with a common endpoint. A differing result supplies a state with
different endpoints.

`computability/automata-syntactic-congruence.elf` proves both
directions of the characterization on the minimized machine.
`aw-context-same` proves equal outputs for every supplied context.
`aw-context-difference` turns different actions into a concrete prefix
and suffix with opposite bits in the original language. The witness
uses the prefix reaching the chosen state and a suffix distinguishing
the two endpoints.

`computability/automata-transition-maps.elf` tabulates each word action
as a finite map. `automata-transition-map-equality.elf` identifies
equality of the tables with agreement on all states.
`automata-transition-map-compose.elf` proves that composition is
associative, that concatenation means first applying the left action
then the right, and that the empty word supplies a two-sided identity
on word-induced maps.

`automata-transition-map-count.elf` proves an exact correspondence
between maps with `k` inputs and `n` possible outputs per input and
the range of `n^k` indices. The maps realized by words are a submonoid,
so `n^n` bounds the number of its elements. The development codes the
entire ambient range. A word-realizability test for an arbitrary ambient
map is a separate construction.

`automata-syntactic-codes.elf` connects the finite numerical code to
the syntactic class. Equal codes imply equality in every context of the
original language. Distinct codes yield a concrete distinguishing
context. `automata-transition-map-language.elf` proves that evaluating
a word's map at the initial state gives the DFA's acceptance result.

Load the files in this order after `automata-nerode-residual.elf`,
`automata-nerode-table.elf`, `automata-product-index.elf`, and
`automata-thompson.elf`. Load
`automata-transition-map-examples.elf` last for closed word-action
and composition checks on a two-state parity machine.
