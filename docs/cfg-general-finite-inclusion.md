# Deciding inclusion of finite general CFG languages

`gfi-compare A B` takes finiteness certificates for two general binary
CFGs and decides whether every word accepted by `A` is accepted by
`B`. `gfi-compare-exact` accepts exact cutoff certificates, and
`gfi-compare-tries` compares already built exact accepted-word tries.

The directed difference trie contains exactly the words in the left
grammar and absent from the right. An empty difference certifies
inclusion. `gfi-transfer` then turns any original left derivation
into an original right derivation of the same word. A nonempty
difference yields a shortest left-only word, an accepting original
left derivation, and a checked right rejection. `gfi-shortest-lower`
bounds the length of every other proposed counterexample from below.

`gfi-compare-both` shares the trie construction between the two
ordered tests and returns an independent decision for each direction.
`gfi-cardinality-bound` proves that an included finite language has
no more distinct words than the containing language, even when the
[cardinality certificates](cfg-general-finite-cardinality.md) use
different exact trie shapes.

Load after the [finite general CFG equivalence](cfg-general-finite-equivalence.md)
and finite cardinality developments.

1. [automata-finite-trie-subtract.elf](../computability/automata-finite-trie-subtract.elf)
2. [automata-finite-trie-subtract-members.elf](../computability/automata-finite-trie-subtract-members.elf)
3. [automata-finite-trie-subtract-cardinality.elf](../computability/automata-finite-trie-subtract-cardinality.elf)
4. [cfg-general-finite-inclusion.elf](../computability/cfg-general-finite-inclusion.elf)
5. [cfg-general-finite-inclusion-cardinality.elf](../computability/cfg-general-finite-inclusion-cardinality.elf)
6. [cfg-general-finite-inclusion-examples.elf](../computability/cfg-general-finite-inclusion-examples.elf)

The executable example proves that `{ε}` is included in `{ε, 00, 1}`
with counts one and three, and finds `1` as a shortest counterexample
in reverse. A checked specialization for exact tries of an empty
grammar and an epsilon grammar certifies the forward inclusion and
recovers an original epsilon counterexample in reverse.
