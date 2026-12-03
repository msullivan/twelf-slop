# Verified bottom-up CFG chart

The chart parser accepts the [binary Chomsky normal form grammars](cfg.md)
used by the memo-free parser. It enumerates the nonempty intervals of a
word, then fills their cells in increasing span length. Each cell holds
certified results for every nonterminal. A binary production reads both
children from the preceding layer. A cell that already has a result keeps
its vector in later layers.

The inputs to chart lookup are a finite nonterminal index and evidence
that the requested word is a span of the chart's input. Such a span chooses
a suffix for its starting position and a prefix of that suffix for its
ending position. The lookup theorem covers all such inputs. A positive cell
contains a grammar derivation. A negative cell uses the same rejection
certificates as the memo-free parser, so the checked conflict theorem
also excludes any independent parse of that span.

## Checked statements

All totality declarations use the empty LF world.

| Declaration | Inputs | Output |
| --- | --- | --- |
| `cfg-span-split` | An interval of the input and a split of that interval | Interval witnesses for both children |
| `cfg-span-find` | The interval enumeration and an interval witness | Membership in the enumeration |
| `cfg-chart-get` | A layer, an interval with a fit witness, and a nonterminal lookup | The certified cell for that interval and nonterminal |
| `cfg-chart-build` | A grammar table and a nonempty word | A chart whose bound covers the full word |
| `cfg-chart-lookup` | A complete chart, any nonterminal in range, and any interval | A grammar derivation or rejection certificate |
| `cfg-chart-language-parse` | A grammar machine and a binary word | Language membership or its rejection certificate |
| `cfg-cut-count-size` | A split enumeration for a nonempty word | Its exact split count and evidence that the word length is one greater |
| `cfg-span-count-bound` | A suffix enumeration, its length, and a length bound | Its span count bounded by the length times the bound |
| `cfg-chart-cubic-bound` | A grammar table and a nonempty word | Counts and a proof that the candidate count is at most `(n × n) × (p × n)` |

The last theorem counts one candidate test per terminal rule and one per
binary rule and split, summed over the enumerated spans. Here `n` is the
input length and `p` is the total number of production entries. The count
measures the enumerated candidate space. Lookup, proof construction, and
certificate operations carry their own costs. The chart represents layers
and vectors with linked LF constructors.

## Load order

Load these after the files listed in [the CFG parser documentation](cfg.md).
The counting signatures also use addition and multiplication witnesses in
[`euclid.elf`](../math/euclid.elf) and natural-number order lemmas in
[`graph-finite.elf`](../math/graph-finite.elf).

1. [`cfg-chart-spans.elf`](../computability/cfg-chart-spans.elf)
2. [`cfg-chart-enumerate.elf`](../computability/cfg-chart-enumerate.elf)
3. [`cfg-chart-cells.elf`](../computability/cfg-chart-cells.elf)
4. [`cfg-chart-evaluate.elf`](../computability/cfg-chart-evaluate.elf)
5. [`cfg-chart.elf`](../computability/cfg-chart.elf)
6. [`cfg-chart-count-spans.elf`](../computability/cfg-chart-count-spans.elf)
7. [`cfg-chart-count-rules.elf`](../computability/cfg-chart-count-rules.elf)
8. [`cfg-chart-count.elf`](../computability/cfg-chart-count.elf)

The executable examples test a left-recursive grammar on accepted and
rejected inputs, both settings of the optional empty word, and a non-start
row on an interior interval. One counting example checks that the chart for
`100` has 16 candidates.
