# Words with prescribed letter counts

An ordered list of counts fixes the alphabet and the number of occurrences of
each letter. A word chooses a letter at each position and decrements that
letter's remaining count. The empty word requires all remaining counts to be
zero, so zero-count letters remain part of the alphabet.

`mw-split` returns the mask of first-letter positions and the residual word
over the remaining alphabet. A one marks the first letter. A zero marks a
position supplied by the residual word. `mw-merge` reconstructs a word from
any such mask and residual word of the mask's zero count. Both constructions
return the same weaving judgment.
[Prescribed-count words and weaving](../math/multinomial-word.elf)

`mw-length-build` computes the sum of the prescribed counts.
`mw-word-length` proves that any word with those counts has that length.
`mw-zeros-build` proves that a mask with length `K+R` and exactly `K`
ones has exactly `R` zeros.
[Length and mask count](../math/multinomial-length.elf)

`mw-count-build` computes the exact cardinality by the recurrence
`M([]) = 1` and `M(k :: counts) = binom(k + R, k) * M(counts)`,
where `R` is the sum of the remaining counts. `mw-rank-build` constructs
the rank of any word by ranking its mask and residual word and combining
their indices lexicographically. `mw-unrank` constructs a word for every
index in that interval. `mw-rank-functional` proves that a word has only
one rank, and `mw-rank-injective` proves that an index denotes only one
word. These judgments make the product of binomial counts exact.
[Finite ordinal product](../math/multinomial-product.elf) ·
[Counting and ranking](../math/multinomial-rank.elf) ·
[Uniqueness and example](../math/multinomial-bijection.elf)

`mw-factorial-formula` proves the equivalent factorial quotient in natural
arithmetic. It constructs the positive denominator equal to the product of
the individual count factorials and proves that denominator times the exact
multinomial count equals the factorial of the total length.
[Factorial formula and example](../math/multinomial-factorial.elf)
