# Ranking CNF production-occurrence derivations

Every derivation of a nonempty word from a CNF nonterminal has a unique finite rank from zero through the certified [production-occurrence count](cfg-derivation-count.md) minus one. A derivation records the selected production row slot at each node, a nonempty cut of the word at every binary node, and the two child derivations. Copies of an identical production occupy different slots and therefore give different exact derivations. The [labeled-tree catalog](cfg-parse-tree-count.md) instead identifies trees with the same labels and branching.

Give a certificate from `cv-count-build`, `cv-chart-parse`, or `cv-chart-lookup` to `cv-derivation-catalog-build`. The returned catalog has exactly the certified number of entries. `cv-catalog-rank` takes a derivation and returns its finite index. `cv-catalog-unrank` recovers the derivation at an index. `cv-catalog-rank-unique` and `cv-catalog-unrank-unique` prove both directions of uniqueness. The catalog constructs the complete occurrence enumeration. The arithmetic counter and chart can still be used without making that catalog.

The no-duplicates theorem `cv-enum-position-unique` compares two membership witnesses for the same exact LF derivation. If both came from one production slot or one cut, it recurses on the witnesses for that slot or the two child positions at that cut. The mixed cases contradict distinct production slots or the strict increase of left-side lengths in the cut list.

Load after `cfg-parse-enumeration-complete.elf` and `cfg-derivation-chart-agreement.elf`.

1. `computability/cfg-occurrence-rank.elf`
2. `computability/cfg-occurrence-lift-position.elf`
3. `computability/cfg-occurrence-pair-position.elf`
4. `computability/cfg-occurrence-cross-position.elf`
5. `computability/cfg-occurrence-cut-order.elf`
6. `computability/cfg-occurrence-enum-origin.elf`
7. `computability/cfg-occurrence-unique.elf`
8. `computability/cfg-occurrence-bijection.elf`
9. `computability/cfg-occurrence-rank-examples.elf` after `cfg-derivation-count-examples.elf`

The checked queries recover the two identical terminal productions at separate row slots and the two bracketings of `000` at separate cuts in `S → SS | 0`.
