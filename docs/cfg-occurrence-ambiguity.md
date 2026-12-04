# Exact production-occurrence ambiguity in CNF grammars

A derivation records the production row slot at each node and the
nonempty split at each binary node. Copies of an identical production
at different row slots can therefore cause occurrence ambiguity, even
when the labeled parse trees coincide. The existing
[labeled-tree ambiguity checker](cfg-parse-ambiguity.md) uses tree
equality.

- `cva-analyze` decides whether a nonempty word has two distinct exact
  derivations from a given nonterminal. A count of zero or one gives
  `cva-unambiguous-eq`, which proves equality of every supplied pair.
  A larger count yields two derivations at distinct finite ranks.
- `cva-compare-derivations` compares any supplied pair of same-word
  derivations. It returns exact equality or a distinct-rank certificate.
  `cva-root-analyze` lifts the decision to binary words at the designated
  start. The empty-word flag permits at most one empty derivation.
- `cva-bounded-decide` scans lengths strictly below its cutoff in
  increasing order. The negative result covers every word below the
  cutoff. The positive result supplies a shortest ambiguous word, two
  derivations, and a certificate covering every shorter word.
- `cva-finite-decide` turns a finite-language cutoff certificate into a
  global ambiguity decision. `cva-finite-refute` excludes every
  proposed witness in a grammar certified globally unambiguous.

Load after the exact occurrence catalog, binary word enumeration, and
existing labeled ambiguity and finiteness developments.

1. [cfg-occurrence-ambiguity.elf](../computability/cfg-occurrence-ambiguity.elf)
2. [cfg-occurrence-word-ambiguity.elf](../computability/cfg-occurrence-word-ambiguity.elf)
3. [cfg-occurrence-ambiguity-layer.elf](../computability/cfg-occurrence-ambiguity-layer.elf)
4. [cfg-occurrence-ambiguity-bounded.elf](../computability/cfg-occurrence-ambiguity-bounded.elf)
5. [cfg-occurrence-ambiguity-finite.elf](../computability/cfg-occurrence-ambiguity-finite.elf)
6. [cfg-occurrence-ambiguity-examples.elf](../computability/cfg-occurrence-ambiguity-examples.elf)

The examples distinguish duplicate terminal occurrences from labeled
tree ambiguity and find the first ambiguous word `000` for
`S → SS | 0`, with a certificate covering all shorter words.
