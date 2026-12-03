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
