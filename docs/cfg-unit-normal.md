# Eliminating unit productions

The source grammar has finitely many bounded nonterminals, binary
productions `A → BC`, terminal productions `A → 0` and `A → 1`, and
unit productions `A → B`. Unit productions are represented by an
in-range directed graph. Every recursive derivation produces a nonempty
word. A separate root flag provides the optional empty word.

The compiler keeps the nonterminal indices and start symbol. To build the
new row for `A`, it collects the terminal and binary rules from each
nonterminal reachable from `A` by zero or more unit productions. The
certified frontier search handles cycles with a search bound equal to the
number of edges. The result uses the same CNF grammar
representation as the [verified parser](cfg.md).

## Checked statements

All totality claims use the empty LF world.

| Declaration | Inputs | Output |
| --- | --- | --- |
| `cfg-unit-reach` | A finite in-range unit network and two nonterminals | A unit chain or an unreachable-pair certificate |
| `cfg-unit-normalize` | A grammar table and a unit-production network | Its CNF table and a normalization witness |
| `cfg-unit-normal-member` | A normalization, a unit chain, and an original base rule at the chain's end | The corresponding rule at the chain's start in the compiled grammar |
| `cfg-unit-normal-origin` | A normalization and an occurrence of a rule in the compiled grammar | Its source base rule and original unit chain |
| `cfg-unit-preserve` | A normalization and a source derivation | A CNF derivation of the same nonterminal and word |
| `cfg-unit-reflect` | A normalization and a CNF derivation | A source derivation of the same nonterminal and word |
| `cfg-unit-language-preserve`, `cfg-unit-language-reflect` | A machine normalization and a language derivation | A derivation on the other side, including the root empty-word case |
| `cfg-unit-parse` | A source grammar machine and binary word | A source derivation or certified rejection through its CNF image |

Preservation replaces a source unit step by a rule already copied to its
source row. Reflection uses the origin of each copied rule to reinstate
the original chain. The examples check exact normalization and membership
for a grammar with a unit cycle, a two-step unit chain, and a binary
production. They also check both rejection and the enabled empty word.

## Load order

Load these after [`cfg-language.elf`](../computability/cfg-language.elf)
and the bounded frontier search and no-path certificates in
[`graph-frontier.elf`](../math/graph-frontier.elf) and
[`graph-scc-reach.elf`](../math/graph-scc-reach.elf).

1. [`cfg-unit-graph.elf`](../computability/cfg-unit-graph.elf)
2. [`cfg-unit-indices.elf`](../computability/cfg-unit-indices.elf)
3. [`cfg-unit-rows.elf`](../computability/cfg-unit-rows.elf)
4. [`cfg-unit-members.elf`](../computability/cfg-unit-members.elf)
5. [`cfg-unit-normalize.elf`](../computability/cfg-unit-normalize.elf)
6. [`cfg-unit-correct.elf`](../computability/cfg-unit-correct.elf)
7. [`cfg-unit-language.elf`](../computability/cfg-unit-language.elf)
