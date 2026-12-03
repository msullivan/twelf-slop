# Productive cycles in derivations of a fixed general CFG word

A dependency item consists of a nonterminal and the yield it must derive. A productive edge applies one original grammar rule and selects one nonterminal occurrence on its right-hand side. It retains the yield joins and an actual derivation for each sibling. Paths describe nested applications in the original grammar, including unit rules and rules whose siblings derive epsilon. A reachable productive cycle has a nonempty path back to the same item and an actual derivation that can fill that item after any number of repetitions.

`gc-cycle-threshold-build` computes a finite branch threshold for a grammar and root yield. It is the number of nonterminals times the number of nonempty span positions plus one epsilon position per nonterminal. For an empty root the threshold is the number of nonterminals. Nonempty spans at different positions may contain the same word. Each position codes only its own word, so a collision of item codes still identifies the same nonterminal and yield.

`gc-threshold-implies-cycle` turns a derivation with a branch meeting the threshold into a reachable productive cycle. It maps the branch into the finite item range, finds a repeated code, and recovers the original contexts and the descendant derivation. `gc-cycle-implies-threshold` gives the converse. `gc-productive-cycle-unbounded` constructs a derivation with more original production applications than any supplied bound, and `gc-size-unique` proves that a fixed derivation has only one size. Thus the cycle certifies arbitrarily many distinct derivations of the same word.

These theorems give an exact finite-depth target for a derivation-multiplicity decision. The checked interface takes a productive cycle or a branch witness. A total search for either witness, or a certificate that no branch meets the threshold, is still open here. Language normalization is not involved in the criterion or in any claim about derivation counts.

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
