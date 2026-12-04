# Bounded ambiguity of original general CFG derivations

`gqa-bounded-decide` takes a finite general CFG and a strict input-length
cutoff. It either certifies that every shorter word has at most one
original derivation, or returns a shortest ambiguous word with two
distinct original derivations and a certificate for every shorter word.

The decision uses the [exact original derivation catalog](cfg-original-derivation-count.md).
For a finite catalog, distinct ranks witness different original proofs.
For an unbounded family, a [productive cycle](cfg-productive-cycles.md)
constructs one original derivation and then another with strictly more
production applications. `gqa-apart-refute` proves that both kinds of
witness are incompatible with equality of the original LF proofs. The
source epsilon seed slot, selected productions, and exact yield joins are
part of those proofs.

`gqa-item-decide` starts from a nonterminal and a yield.
`gqa-root-decide` handles binary words at the designated start, including
the empty word. `gqa-root-pair` returns the original proofs and their
distinctness witness. `gqa-below-at` retrieves an unambiguity proof for any word
covered by a negative bounded certificate. `gqa-shortest-refute` excludes
ambiguity of any word shorter than a reported witness.

The bounded procedure visits exact word lengths in increasing order and
stops once a layer contains an ambiguous word. Within a layer it visits the
finite binary word enumeration and stops at the first ambiguity. The
result concerns occurrence ambiguity in the original general grammar.

Load after the original general CFG derivation ranking development, the
binary word enumeration and CNF occurrence ambiguity development, and
`cfg-regular-substitution-factors.elf`.

1. [cfg-general-occurrence-ambiguity.elf](../computability/cfg-general-occurrence-ambiguity.elf)
2. [cfg-general-occurrence-word-ambiguity.elf](../computability/cfg-general-occurrence-word-ambiguity.elf)
3. [cfg-general-occurrence-ambiguity-layer.elf](../computability/cfg-general-occurrence-ambiguity-layer.elf)
4. [cfg-general-occurrence-ambiguity-bounded.elf](../computability/cfg-general-occurrence-ambiguity-bounded.elf)
5. [cfg-general-occurrence-ambiguity-examples.elf](../computability/cfg-general-occurrence-ambiguity-examples.elf),
   after `cfg-original-count-examples.elf`.

The examples check that duplicate epsilon seed slots make the empty word
ambiguous and that the unit cycle in `S → S | 0` gives two original
derivations of `0` with different production counts.
