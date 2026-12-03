# Minimizing binary DFAs by partition refinement

`dr-minimize` computes a minimal binary DFA by refining a finite partition
of the input states. It returns a `dr-quotient` certificate. `dr-language`
proves that the original and reduced machines agree on every word.
`dr-minimal` proves that any language-equivalent binary DFA has at least
as many states as the reduced machine.

## Tests, splits, and termination

A block consists of states with the same acceptance bits on a finite
list of test words. The partition begins with the empty-word test,
which separates accepting and rejecting states. `dr-agree-refl`,
`dr-agree-flip`, and `dr-agree-trans` certify that same-block
membership is an equivalence relation. `dr-refines-sound` proves that
adding tests can only split blocks.

The implementation keeps the ordered pairs that still agree on the
tests. For each such pair, it checks whether both successor pairs also
agree. If a successor pair differs on a test word, the algorithm
prefixes that word with the transition symbol. The resulting test
distinguishes the original pair. It filters out every live pair split
by the new test. `dr-filter-strict` proves that the live count strictly
decreases, and `dr-loop` uses that count as a finite fuel bound. The
limit on splitting rounds is at most the number of ordered pairs that
agree on the empty word.

At stability, same-block states have equal acceptance bits and
same-block successors on each symbol. `dr-stable-language` proves by
induction on the input word that they agree on every word. Removed
pairs retain a concrete distinguishing word, so `dr-residual-decide`
can decide residual equivalence for any two original states after one
partition calculation.

## Reachable quotient and comparison with product search

A direct graph has one vertex for each original DFA state and one edge
per symbol transition. Its certified search identifies reachable states
and returns access words. The compiler selects a reachable representative
from each block containing a reachable state. Its quotient row preserves
the representative's acceptance bit and sends each symbol to the block
of its successor.

Each selected representative has an original access word and is
distinguishable from every other selected representative. The existing
finite injection proof then gives the lower bound on the number of
states of any equivalent DFA. `dr-minima-agree` and `dr-minima-size`
explicitly compare the language and state count with the outputs of the
[product-graph minimizer](automata-min.md). The optional legacy
equivalence certificate used by the size comparison invokes product
search. The refinement compiler itself uses finite test splitting for
residual comparisons and direct-graph search for accessibility.

The implementation repeatedly scans the live ordered pairs and
recomputes finite-test evaluations. The checked bound is on splitting
rounds. Direct-graph reachability still constructs proof terms.

## Verification and load order

Load the [product-graph minimization development](automata-min.md)
through `computability/automata-min-bound.elf`. Then load these files in
order:

1. [Finite test partitions](../computability/automata-refine-tests.elf)
2. [Ordered pair domain](../computability/automata-refine-domain.elf)
3. [Stable bisimulation](../computability/automata-refine-stable.elf)
4. [Splitter search](../computability/automata-refine-split.elf)
5. [Filtering and strict progress](../computability/automata-refine-filter.elf)
6. [Bounded splitting loop](../computability/automata-refine-loop.elf)
7. [Direct DFA graph](../computability/automata-refine-reach-graph.elf)
8. [Certified direct reachability](../computability/automata-refine-reach.elf)
9. [Representative selection](../computability/automata-refine-select.elf)
10. [Quotient compilation](../computability/automata-refine-compile.elf)
11. [Language, minimality, and comparison](../computability/automata-refine-correct.elf)
12. [Executable examples](../computability/automata-refine-examples.elf)

Twelf checks the universal statements in the empty LF context.
Executable queries check a split requiring a nonempty word, a
three-state machine that keeps all three reachable residuals, a
two-state reachable cycle whose states merge, and a two-state machine
whose isolated state is removed.
