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

## Binomial expansion

[Pascal rows](../math/binomial-rows.elf) store the coefficients of a
homogeneous polynomial in ascending order of the exponent of `X`.
The degree-zero row is `[1]`. The next row adds two padded copies
of the preceding row. Padding at the high end corresponds to
multiplication by `Y`, and padding at the low end corresponds to
multiplication by `X`. `bc-coeff-power` proves that the coefficient
at every position agrees with `bc-count`, including positions
beyond the end of the row.

The [semiring proof](../math/binomial-semiring.elf) constructs an
equational derivation from the commutative-semiring laws,
congruence, and recursive definitions of numeric literals, powers,
and evaluation of coefficient rows. For any exponent and arbitrary
expressions `X` and `Y`, `bc-binomial-equation` proves that
`(X+Y)^N` is the Horner value of the computed coefficient row.
`bc-binomial-sum` converts that value to a sum of the monomials
`C(N,K) X^K Y^(N-K)`. The coefficient theorem connects these
coefficients to the sizes of the fixed-weight types counted above.
A query checks the square expansion with coefficients `[1,2,1]`.

The proof uses symbolic equations valid in commutative semirings.
Its output is a derivation of such an equation. Load
`binomial-rows.elf` and `binomial-semiring.elf` after
`binomial.elf`.
