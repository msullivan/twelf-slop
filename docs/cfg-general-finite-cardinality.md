# Exact finite-language cardinality for general CFGs

`gfc-count` takes a finiteness certificate and counts the distinct binary
words accepted by the original general CFG. `gfc-count-trie` uses an
existing exact accepted-word trie, and `gfc-count-exact` reads the trie
from an [exact cutoff certificate](cfg-general-finite-ambiguity.md).

The count adds one for an accepting root and sums both child counts.
The three contributions describe disjoint word families. A grammar with
multiple production occurrences or productive cycles contributes only
one count for each accepted word. The separate
[global derivation count](cfg-general-global-count.md) counts actual
source proofs.

- `gfc-rank` ranks a word from any original accepting derivation.
- `gfc-unrank` returns the word and an original accepting derivation at
  any in-range index.
- `gfc-rank-unique` gives the same rank for any two positions of a word.
  `gfc-unrank-unique` gives the same word for any two positions at a rank.
  The rank order visits an accepted prefix first, then its zero and one
  descendants.
- `gfc-equivalent-count-eq` proves equal cardinality for equivalent
  finite grammars. Each count can use a different exact trie shape.

Load after the general CFG finite equivalence, exact cutoff, and global
derivation ranking developments.

1. [automata-finite-trie-cardinality.elf](../computability/automata-finite-trie-cardinality.elf)
2. [automata-finite-trie-unrank.elf](../computability/automata-finite-trie-unrank.elf)
3. [automata-finite-trie-rank-unique.elf](../computability/automata-finite-trie-rank-unique.elf)
4. [automata-finite-trie-cardinality-equivalence.elf](../computability/automata-finite-trie-cardinality-equivalence.elf)
5. [cfg-general-finite-cardinality.elf](../computability/cfg-general-finite-cardinality.elf)
6. [cfg-general-finite-cardinality-equivalence.elf](../computability/cfg-general-finite-cardinality-equivalence.elf)
7. [cfg-general-finite-cardinality-examples.elf](../computability/cfg-general-finite-cardinality-examples.elf),
   after the finite ambiguity and finite equivalence examples.

The executable trie check counts three words and verifies the ranks of
`ε`, `00`, and `1`. It also checks that adding rejecting branches leaves
the cardinality equal. For any exact trie of the duplicate-epsilon
grammar, the checked specialization maps both original seed occurrences
to the same word rank.
