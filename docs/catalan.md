# Catalan counting

A word encodes opening parentheses by ones and closing parentheses by
zeros. The Dyck validity judgment records the starting height and
forbids a closing parenthesis at height zero. A word that starts at
height zero and has equal numbers of ones and zeros is balanced
exactly when it satisfies this judgment.

The height recurrence counts valid words at every starting height,
word length, and number of opening parentheses. A step adds the
counts for the allowed first symbols. Checked ranking and unranking
give a bijection with the interval of exactly that size. Rank zero for
three opening and three closing parentheses is `()()()`, and the
checked count is five.
[Dyck words and recurrence](../math/catalan-path.elf) ·
[Unranking and uniqueness](../math/catalan-unrank.elf)

`math/catalan-reflection.elf` checks the reflection bijection used for
Catalan counting. A word of length (2K) with (K) opens either satisfies
the Dyck prefix condition or reflects to a word with (K+1) opens. The
reflection swaps opens and closes through the first prefix ending below
zero. Every word of length (2K) with (K+1) opens has a reflected
preimage among the invalid balanced words. The reverse scan swaps through
the first excess opening in the image. Twelf checks existence in both
directions, uniqueness, and disjointness from valid paths.

`math/catalan-ordinal.elf` checks the rank correspondence in both
directions. The unrestricted fixed-weight ranks split into the Dyck
ranks and the ranks of the reflected words, with uniqueness on both
sides. `math/catalan-cardinality.elf` turns this ordinal bijection into
the exact natural-number identity. Its theorem `dy-catalan-binomial`
says that the Dyck count plus the binomial coefficient at weight
(K+1) equals the binomial coefficient at weight (K), both at length
(2K). For example, at (K=3) these counts are (5+15=20).

`math/catalan-tree.elf` proves the bijection between these paths and
full binary trees. A leaf writes the empty word and a node writes its
left subtree inside an opening and closing pair followed by its right
subtree. The parser uses the first return to the starting height to
separate the two subtrees. Each internal node contributes exactly one
opening parenthesis. `dy-tree-rank-build` and `dy-tree-unrank` give
the resulting ranks for trees with a fixed number of internal nodes,
and Twelf checks uniqueness in both directions. The first rank at
three nodes is the right comb, whose word is `()()()`.
