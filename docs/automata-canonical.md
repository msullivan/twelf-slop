# Canonical binary DFA tables

`dc-canonicalize` takes a finite binary DFA, minimizes it, and returns a
finite table with one entry per minimized state. A row key is the
state's first access word in shortlex order. Its payload records the
acceptance bit and the two successor keys. The initial key is the empty
word. Rows are strictly ordered by their keys.

`dc-canonical-agree` proves that language-equivalent source DFAs
produce structurally identical tables. The equality includes the
sequence of rows, their keys, and both transition targets. The serialized
table represents state names as binary words.

## Names and the rooted state pairing

A shortlex search first compares lengths, then compares words of equal
length lexicographically with `0` before `1`. `dc-access` uses any
access word as a length bound. A successful search certifies that all
shorter layers failed and that the chosen word was the first successful
word in its layer. `dc-first-minimal` refutes any purported earlier
access word. `dc-prefix-first` proves that every prefix of a first
access word is itself the first access word for the state it reaches.

A shared access word pairs the states reached in two machines.
`dc-paired-root`, `dc-paired-step`, and `dc-paired-final` certify that
the pairing preserves the initial state, both transitions, and acceptance
bits when the languages agree. Every state of a minimized machine has an
access word. Pairing by shared words is functional and injective between
equivalent minimized machines, because distinct target states have a
distinguishing suffix. `dc-paired-names` uses this pairing to prove
that corresponding states have the same shortlex name.

## Complete tables

`dc-compile` enumerates the minimized machine's bounded state indices,
computes their word-keyed rows, and inserts them in shortlex order.
`dc-compiled-sound` certifies each emitted row. `dc-compiled-complete`
puts every certified row in the emitted table. `dc-row-correspond`
transports exact rows between equivalent minimized machines. Mutual
inclusion of their strictly ordered tables then proves structural
equality.

The implementation searches length layers by exploring the binary
prefix tree. This gives a checked shortlex specification, with a search
cost that can grow exponentially with the access-word bound. The
[minimizer](automata-min.md) can also build large proof terms during
product-graph search.

## Verification and load order

Load the [DFA minimization signatures](automata-min.md) through
`computability/automata-min-bound.elf`. Then load:

1. [Exact length search](../computability/automata-canonical-layer.elf)
2. [Shortest-first search](../computability/automata-canonical-search.elf)
3. [Shortlex comparison and minimality](../computability/automata-canonical-order.elf)
4. [Prefix closure](../computability/automata-canonical-prefix.elf)
5. [Rooted state pairing](../computability/automata-canonical-isomorphism.elf)
6. [Canonical row payloads](../computability/automata-canonical-row.elf)
7. [Strict order laws](../computability/automata-canonical-strict.elf)
8. [Sorted table insertion](../computability/automata-canonical-table.elf)
9. [Table compilation](../computability/automata-canonical-compile.elf)
10. [Table equality](../computability/automata-canonical-unique.elf)
11. [Executable examples](../computability/automata-canonical-examples.elf)

Twelf checks the universal results in the empty LF context. Concrete
queries check the singleton table and its structural equality, as well as
the first access word `1` for the odd-parity state given the longer
access word `001`.
