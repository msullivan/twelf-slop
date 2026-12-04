# Deciding binary DFA equivalence

`de-decide` takes two finite binary DFAs and produces one of two
certificates. `de-result/equivalent` gives a proof that their languages
agree. `de-result/different` gives a shortest distinguishing word and
evidence that the machines return opposite acceptance bits on it.

## Product graph

Each vertex other than zero encodes a pair of bounded state indices.
The encoding is the positive pair code already used for machine
configurations. The compiler enumerates both finite state spaces. For
every pair, it puts in one edge per binary symbol. These edges advance
both machines on the same input. If the two acceptance bits differ, it
also creates an edge to vertex zero. Vertex zero has no outgoing edge.

Twelf verifies both coverage and soundness of this finite edge list.
`de-product-row` locates the edges for every pair of states, and
`de-edge-reflect` interprets every graph edge as an actual synchronized
transition or a disagreement. `de-counterpath` translates every
distinguishing word of length `k` to a graph path of length `k + 1`.
`de-reflect-path` reads graph paths back to synchronized DFA executions
or a distinguishing word. The extra edge to zero accounts for the
difference between the two lengths.

## Certificates and search

The decision uses [certified breadth-first search](graphs.md) with an
edge-count bound. A successful search returns a shortest graph path to
zero. The exact length correspondence proves that any shorter
distinguishing word would contradict the graph certificate
(`de-shortest-no-shorter`). A failed search returns a global
unreachability certificate. `de-equivalent-sound` uses it to prove
equal bits for any two acceptance derivations at the same input word.

The load includes queries for equivalent universal acceptors, a pair
distinguished by the empty word, and a pair whose shortest
distinguishing word is the one-letter word `1`. The graph search builds
explicit proof terms. Negative searches over larger product graphs can
require considerable memory.

## Load order

Load [automata.elf](../computability/automata.elf),
[graph-frontier.elf](../math/graph-frontier.elf), and
[tm-to-pr-injective.elf](../computability/tm-to-pr-injective.elf)
with their prerequisites. Then load these signatures in order.

1. [Product labels and edges](../computability/automata-equivalence.elf)
2. [Finite graph enumeration](../computability/automata-equivalence-graph.elf)
3. [Edge annotation and coverage](../computability/automata-equivalence-cover.elf)
4. [Word lengths and forward paths](../computability/automata-equivalence-path.elf)
5. [Path reflection and disagreement](../computability/automata-equivalence-reflect.elf)
6. [Decision and certificate theorems](../computability/automata-equivalence-decision.elf)
