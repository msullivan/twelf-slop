# Counting fixed-weight binary words

A term of `bc-word N K` is a binary word of length `N` containing
exactly `K` ones. It can also represent a size-`K` subset of
`N` ordered positions. The empty word has both indices zero.
Prepending zero changes the length alone, while prepending one changes
both indices. The total relation `bc-count N K C` computes the
binomial coefficient by partitioning nonempty words by their first
bit. `bc-count-unique` shows that the result is independent of the
counting derivation.

A term of `bc-index C` is an ordinal strictly below `C`.
`bc-join-build` and `bc-join-split` implement the two directions of
the bijection between a disjoint union of intervals of sizes `A`
and `B` and an interval of size `A+B`. The left interval comes
first. `bc-join-functional` and `bc-join-injective` recover
equality of positions or choices from two witnesses.

For any counting derivation `bc-count N K C`, the checked theorems
`bc-rank-build` and `bc-unrank` give total operations between
`bc-word N K` and `bc-index C`. They produce witnesses of the
same relation `bc-rank`. `bc-rank-functional` gives a unique rank
for each word, and `bc-rank-injective` gives a unique word for each
rank. Together these establish the exact cardinality without an
assumption about finite-set enumeration. The rank follows
lexicographic order with zero before one.

The query checks that there are six length-four words of weight two,
that `0101` has zero-based rank one, and that unranking returns the
same word. It also checks that no length-two word can have weight
three by computing a count of zero.

Load [the count](../math/binomial.elf), [finite indices](../math/binomial-index.elf),
[ranking](../math/binomial-rank.elf), and [the bijection](../math/binomial-bijection.elf)
in that order after `math/nat.elf`.
