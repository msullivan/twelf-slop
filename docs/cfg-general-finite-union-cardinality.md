# Union and intersection cardinalities for finite CFGs

`gcu-count` takes finiteness certificates for two general binary CFGs. `gcu-count-tries` takes their exact accepted-word tries directly. Both produce the counts of the two languages, their union, and their intersection. The certificate includes two natural-number sums sharing the same total, which proves

`|L| + |R| = |L ∪ R| + |L ∩ R|`.

The trie merge computes disjunction and conjunction of membership bits. The counting proof adds the zero subtree, the one subtree, and the root contribution separately. The root accounts for the empty word. A word accepted on both sides contributes once to the union and once to the intersection.

The union rank theorem accepts an original derivation on either side. The intersection rank theorem accepts one on each side. Unranking a union index recovers an original derivation on at least one side. Unranking an intersection index recovers derivations on both sides. Rank uniqueness ensures that alternate derivations or sides do not create additional ranks for the same word.

The executable example checks counts 3 and 2, union count 4, intersection count 1, and both sums equal to 5 for `{epsilon, 00, 1}` and `{epsilon, 0}`.
