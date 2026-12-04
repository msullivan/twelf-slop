# Deciding equivalence of finite general CFG languages

`gfe-compare` takes finiteness certificates for two finite general
binary CFGs. It builds their exact accepted-word tries and compares
the tries by symmetric difference. Use `gfe-compare-exact` with
[exact cutoff certificates](cfg-general-finite-ambiguity.md) or
`gfe-compare-tries` with the tries themselves.

An empty difference produces `gfe-equivalent`. Given an original
derivation in one grammar, `gfe-left-right` and `gfe-right-left`
construct an original derivation of the same word in the other
grammar. The proof follows the exact trie representation of each
language.

A nonempty difference produces a shortest discrepant word.
`gfe-shortest` contains its length, an actual original accepting
derivation from one grammar, and a negative bit in an exact trie of
the other grammar. `gfe-rejected-refute` uses that negative
certificate to exclude any proposed original acceptance.
`gfe-shortest-lower` proves that every other certified discrepancy
is at least as long as the returned word.

The underlying trie comparison accepts different representations of
the same language, including extra branches with no accepting nodes.
The shortest-word search tests both descendants when needed and
chooses by length.

Load the files below after the finite trie and exact cutoff development,
general CFG finiteness, and the natural-number ordering lemmas.

1. [automata-finite-trie-difference.elf](../computability/automata-finite-trie-difference.elf)
2. [automata-finite-trie-shortest.elf](../computability/automata-finite-trie-shortest.elf)
3. [automata-finite-trie-difference-members.elf](../computability/automata-finite-trie-difference-members.elf)
4. [cfg-general-finite-equivalence.elf](../computability/cfg-general-finite-equivalence.elf)
5. [cfg-general-finite-equivalence-shortest.elf](../computability/cfg-general-finite-equivalence-shortest.elf)
6. [cfg-general-finite-equivalence-examples.elf](../computability/cfg-general-finite-equivalence-examples.elf)

The executable trie examples compare `{ε, 00, 1}` with `{ε}`,
returning `1` as shortest, and compare two shapes representing the
same language. The original-grammar example proves, for any exact
tries of an epsilon-only grammar and an empty grammar, that the
decision returns an original discrepancy at `ε`.
