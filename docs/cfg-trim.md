# Productive and useful CNF grammar reduction

The development uses finite binary Chomsky-normal-form grammars. Reduction
preserves their nonterminal indices, the designated start, and the
machine's optional empty-word flag. An erased row becomes empty.

`ctp-compile` computes one saturated productivity cache. It preserves
terminal occurrences and keeps a binary occurrence exactly when both
children derive nonempty words. A discarded binary occurrence has a
refutation for at least one child. `ctp-derive-forward` and
`ctp-derive-back` transport derivation trees at any nonterminal,
preserving yields, branching, and the correspondence of rule occurrences.
Every retained occurrence has a concrete derivation of its right-hand
side by `ctp-retained-productive`.

`ctu-compile` applies productive reduction first. It then builds the
dependency graph of the remaining binary rules and erases every row
unreachable from the start. Each graph edge has an original row and child
occurrence, and each such child occurrence has a graph edge.
`ctu-preserve` and `ctu-reflect` preserve and reflect complete start
derivations. For any retained occurrence, `ctu-useful-occurrence`
constructs a successful start-symbol tree with a proof identifying that
exact occurrence in a subtree. Reachability supplies the path from the
start, and productivity supplies a successful derivation for each sibling
along that path.

Load the following files after the CFG emptiness and unit graph
development.

1. [cfg-trim-productive-test.elf](../computability/cfg-trim-productive-test.elf)
2. [cfg-trim-productive-table.elf](../computability/cfg-trim-productive-table.elf)
3. [cfg-trim-productive-occurrences.elf](../computability/cfg-trim-productive-occurrences.elf)
4. [cfg-trim-productive-derivations.elf](../computability/cfg-trim-productive-derivations.elf)
5. [cfg-trim-useful-graph.elf](../computability/cfg-trim-useful-graph.elf)
6. [cfg-trim-useful-graph-forward.elf](../computability/cfg-trim-useful-graph-forward.elf)
7. [cfg-trim-useful-graph-back.elf](../computability/cfg-trim-useful-graph-back.elf)
8. [cfg-trim-useful-table.elf](../computability/cfg-trim-useful-table.elf)
9. [cfg-trim-useful-occurrences.elf](../computability/cfg-trim-useful-occurrences.elf)
10. [cfg-trim-useful-derivations.elf](../computability/cfg-trim-useful-derivations.elf)
11. [cfg-trim-useful-witness.elf](../computability/cfg-trim-useful-witness.elf)
12. [cfg-trim-useful-examples.elf](../computability/cfg-trim-useful-examples.elf)

The closed regression has a productive symbol that is reachable in the
original grammar only through a rule with an unproductive sibling.
Removing that rule makes the symbol unreachable. The reduced grammar
retains the derivation of `00` and can embed its retained terminal
occurrence in a full start tree.
