# Counting CNF derivations by production occurrence

For a binary Chomsky normal form grammar, `cv-count-build` counts the derivations of a nonempty word from a chosen nonterminal. Each entry in the nonterminal's production row contributes separately. A terminal rule contributes one for its matching one-letter word and zero otherwise. A binary rule sums, over all cuts into two nonempty words, the product of the two child counts at that cut. For example, two copies of `S → 0` contribute two derivations of `0`. The [labeled-tree counter](cfg-parse-tree-count.md) counts the two leaves as a single tree.

`cv-chart-build` evaluates the same recurrence bottom up. At each word length it fills newly eligible spans using child counts from the previous layer and retains already completed vectors. Every vector has a count for each grammar row. `cv-chart-lookup` reads a count at a specified span from a finished chart. `cv-chart-parse` returns the count for the whole nonempty word. `cv-chart-language-build` exposes the machine's start-row count and counts the empty word using its Boolean epsilon flag.

The arithmetic recursion and chart both return a `cv-count` certificate. `cv-count-unique` proves that any two such certificates for the same grammar, nonterminal, and word give equal counts. `cv-enum-size` checks that the length of any exhaustive occurrence derivation enumeration satisfies the arithmetic recurrence. Conversely, `cv-count-enumeration` recovers an exhaustive occurrence derivation list of the certified size. The counting algorithms do not construct this list during evaluation. Counts and arithmetic evidence use Peano naturals, so the chart does not establish a bit complexity bound.

The source files load in this order after `cfg-parse-enumeration.elf`, `cfg-chart-cells.elf`, `cfg-language.elf`, and `math/crt.elf`.

1. `computability/cfg-derivation-count.elf` defines the recurrence and computes it by bounded span recursion.
2. `computability/cfg-derivation-count-size.elf` proves sizes for occurrence lifting and Cartesian products.
3. `computability/cfg-derivation-count-agreement.elf` proves the recurrence on enumeration lengths.
4. `computability/cfg-derivation-count-unique.elf` proves determinacy.
5. `computability/cfg-derivation-chart-cells.elf` and `computability/cfg-derivation-chart-evaluate.elf` implement chart storage, lookup, and evaluation against shorter spans.
6. `computability/cfg-derivation-chart.elf` builds and queries complete charts.
7. `computability/cfg-derivation-chart-agreement.elf` connects either certified count to exhaustive enumeration and provides the machine entry point.
8. `computability/cfg-derivation-count-examples.elf` checks counts of two and five in `S → SS | 0`, duplicate terminal rules, rejection, and epsilon.

With `cfg-parse-enumeration-complete.elf` loaded, `cfg-derivation-count-positive.elf` proves that a positive certified count yields an actual derivation and that every derivation forces a positive count. These witness conversions use exhaustive enumeration.

`cfg-derivation-count-witness.elf` also provides a direct witness extractor after `cfg-derivation-count.elf`. Given a positive count, `cv-witness` follows a positive row summand and a positive cut, then recursively extracts the two child derivations. It constructs one derivation without enumerating all alternatives.

The [production-occurrence rank catalog](cfg-occurrence-rank.md) proves that the exact enumeration has no duplicates and gives a finite bijection between its entries and the certified count.
