# Total original derivations of a finite general CFG language

`ggc-count` takes a checked finiteness certificate for a general binary
CFG. `ggc-count-exact` accepts an already computed
[exact cutoff and accepted-word trie](cfg-general-finite-ambiguity.md).
The result covers every original start derivation on every accepted word,
including the empty word.

At each accepting trie node, the procedure computes the
[exact original derivation catalog](cfg-original-derivation-count.md).
Unmarked nodes contribute zero. The complete count is the sum of the
current word's count and the zero and one subtree counts. These are
disjoint word families. The catalog retains original production
occurrences, epsilon seed slots, and the exact yield joins.

- In the finite case, `ggc-rank` ranks any original start derivation in a
  single finite range of the returned size. `ggc-unrank` recovers an
  accepted word and its original LF derivation at any rank.
  `ggc-rank-unique` and `ggc-unrank-unique` give both directions of
  uniqueness.
- If an accepted word has unbounded multiplicity, the result contains
  that word, its exact spelling, and a productive cycle in the original
  grammar. `ggc-cycle-member` obtains an original accepting derivation.
  `ggc-finite-refutes-cycle` proves a finite aggregate and a productive
  cycle for the same grammar are incompatible.

Load the files below after the general CFG exact finite cutoff,
original derivation ranking, and the existing finite sum-block and
word-append lemmas.

1. [cfg-general-global-count.elf](../computability/cfg-general-global-count.elf)
2. [cfg-general-global-position.elf](../computability/cfg-general-global-position.elf)
3. [cfg-general-global-rank.elf](../computability/cfg-general-global-rank.elf)
4. [cfg-general-global-unrank.elf](../computability/cfg-general-global-unrank.elf)
5. [cfg-general-global-rank-unique.elf](../computability/cfg-general-global-rank-unique.elf)
6. [cfg-general-global-unrank-unique.elf](../computability/cfg-general-global-unrank-unique.elf)
7. [cfg-general-global-count-cycles.elf](../computability/cfg-general-global-count-cycles.elf)
8. [cfg-general-global-count-examples.elf](../computability/cfg-general-global-count-examples.elf),
   after `cfg-original-count-examples.elf`.

The executable examples give the trie directly. On the words `ε`
and `0`, they check a total of three original derivations, with two
distinct epsilon seed slots and a terminal production at the third
rank. A second example checks that `S → S | 0` has an unbounded
derivation family for its accepted word `0`.
