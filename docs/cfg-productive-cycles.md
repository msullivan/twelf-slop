# Productive cycles in derivations of a fixed general CFG word

A dependency item consists of a nonterminal and the yield it must derive. A productive edge applies one original grammar rule and selects one nonterminal occurrence on its right-hand side. It retains the yield joins and an actual derivation for each sibling. Paths describe nested applications in the original grammar, including unit rules and rules whose siblings derive epsilon. A reachable productive cycle has a nonempty path back to the same item and an actual derivation that can fill that item after any number of repetitions.

`gc-cycle-threshold-build` computes a finite branch threshold for a grammar and root yield. It is the number of nonterminals times the number of nonempty span positions plus one epsilon position per nonterminal. For an empty root the threshold is the number of nonterminals. Nonempty spans at different positions may contain the same word. Each position codes only its own word, so a collision of item codes still identifies the same nonterminal and yield.

`gc-threshold-implies-cycle` turns a derivation with a branch meeting the threshold into a reachable productive cycle. It maps the branch into the finite item range, finds a repeated code, and recovers the original contexts and the descendant derivation. `gc-cycle-implies-threshold` gives the converse. `gc-productive-cycle-unbounded` constructs a derivation with more original production applications than any supplied bound, and `gc-size-unique` proves that a fixed derivation has only one size. Thus the cycle certifies arbitrarily many distinct derivations of the same word.

`gc-cycle-decide` decides whether a branch meets the threshold. It searches each original rule occurrence and each possible yield join, with one designated active child per branch step. At depth zero and at sibling positions it asks whether an item has any derivation, using the existing general CFG membership decision. This use of normalization returns or refutes an original grammar derivation. The search retains original rule slots and actual sibling proofs. It only uses normalization to decide membership.

`gc-derivation-multiplicity-decide` returns either a productive cycle or a universal bound on the number of production applications in a derivation of the original word. The bounded case takes the grammar's total number of RHS positions as a branching bound and iterates `cap(0) = 0`, `cap(n + 1) = 1 + width * cap(n)` up to the branch cutoff. `gc-size-bound-sound` proves that every original derivation fits the resulting cap. The finite case provides a universal size cap. The unbounded case gives distinct derivations of arbitrarily large size, with no comparison of source and normalized derivation counts.

Load after `cfg-general.elf`, `cfg-chart-enumerate.elf`, `automata-min-bound.elf`, `automata-product-index.elf`, `math/association-cost-arithmetic.elf`, and `math/graph-finite.elf`.

1. `computability/cfg-productive-cycle-context.elf`
2. `computability/cfg-productive-cycle-pump.elf`
3. `computability/cfg-productive-cycle-depth.elf`
4. `computability/cfg-productive-cycle-unbounded.elf`
5. `computability/cfg-productive-cycle-spans.elf`
6. `computability/cfg-productive-cycle-codes.elf`
7. `computability/cfg-productive-cycle-trace.elf`
8. `computability/cfg-productive-cycle-extract.elf`
9. `computability/cfg-productive-cycle-threshold.elf`
10. `computability/cfg-productive-cycle-examples.elf`

The closed queries pump `S → S | 0` at the word `0` and extract the productive cycle from a branch of `S → S S | ε` at the empty word.

For the total search and explicit size bound, additionally load `cfg-general-language.elf` and `cfg-parse-proof-equality.elf`. Continue with the following sources.

1. `computability/cfg-productive-item-decision.elf`
2. `computability/cfg-productive-joins.elf`
3. `computability/cfg-productive-rhs-decision.elf`
4. `computability/cfg-productive-cycle-truncate.elf`
5. `computability/cfg-productive-branch-results.elf`
6. `computability/cfg-productive-branch-choice.elf`
7. `computability/cfg-productive-branch-search.elf`
8. `computability/cfg-productive-branch-refute.elf`
9. `computability/cfg-productive-cycle-decision.elf`
10. `computability/cfg-productive-cycle-decision-examples.elf`
11. `computability/cfg-productive-size-width.elf`
12. `computability/cfg-productive-size-budget.elf`
13. `computability/cfg-derivation-multiplicity.elf`
14. `computability/cfg-derivation-multiplicity-examples.elf`

The decision queries cover the unit loop, the epsilon-enabled binary loop, and the epsilon-only grammar. The latter receives a production-count cap of one.

The [original derivation enumerator and occurrence-tree count](cfg-original-derivation-count.md) extend the bounded result to a complete finite derivation list and an exact duplicate-free occurrence catalog.
