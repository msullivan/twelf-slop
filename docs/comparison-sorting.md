# Comparison sorting lower bound

`math/comparison-tree.elf` defines binary comparison decision trees
indexed by the number of leaves. Internal nodes specify two original
positions. Leaves return a finite vector of original positions.
A depth certificate bounds every root-to-leaf comparison path.
`cs-leaf-depth-bound` checks that depth at most `H` permits at most
`2^H` leaves.

`math/comparison-permutation-rank.elf` checks exact factorial ranking
of insertion-coded permutations. At size `N+1`, the new position
is inserted at one of `N+1` slots in a permutation of `N` positions.
The bounded product ranking yields total rank and unrank at size
`N!`, and both uniqueness theorems are checked.

`math/comparison-permutation-layout.elf` realizes each insertion code
as a bijective vector from key rank to original position, and decodes
every bijective position vector back to a code. Finding the entry for original position `i` returns its distinct
key rank.

`math/comparison-tree-eval.elf` checks evaluation on these layouts.
A fork compares the ranks of its two selected original positions.
The left branch handles strictly smaller rank. The right branch
handles greater rank or equality, including a query that compares a
position to itself. The leaf returns a fixed position vector. A
correct output vector lists the original positions in increasing
key-rank order, so it equals the input layout.

`math/comparison-sorting-lower-bound.elf` represents correctness by an
exhaustive audit of the factorially many ranked assignments.
`cs-correct-check` checks such an audit for a supplied concrete tree.
Two successful evaluations at a common leaf must return the same
position vector, hence describe the same assignment. The checked
finite injection from assignment ranks to leaf ordinals gives
`N! <= leaves` in `cs-comparison-leaf-lower`. Combining it with the
binary tree upper bound gives `N! <= 2^H` in
`cs-comparison-depth-lower` for any certified structural depth
bound `H`. The tree-height builder computes the exact structural
height as an available bound. The model uses Boolean comparisons on
distinct keys represented by their relative ranks. It includes
unreachable leaves in the structural leaf count.

The two-key example audits both possible assignments and reaches the
bound with a depth-one tree and two leaves.
