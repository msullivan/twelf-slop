# Stirling numbers of the second kind

A restricted-growth word records the block of each element in original order.
An element either joins an already introduced block, represented by a bounded
index, or introduces the next block. Counting begins with zero introduced
blocks, and the requested final count is enforced at the end of the word.

`st-count-build` computes the number of completions with `n` positions left,
`a` blocks already introduced, and `k` final blocks. The recurrence is
`C(0,a,k) = [a=k]` and
`C(n+1,a,k) = a * C(n,a,k) + C(n,a+1,k)`. The Stirling number is
`C(n,0,k)`. The first interval encodes an existing block index and a suffix
rank. The second interval encodes a suffix after introducing one block.
`st-rank-build` and `st-unrank` return evidence about the same rank judgment.
[Representation and recurrence](../math/stirling-word.elf) ·
[Ranking and unranking](../math/stirling-rank.elf)

`st-rank-functional` proves that a word has one bounded rank for the
given count derivation. `st-rank-injective` proves that a bounded rank
denotes one word. Together with ranking and unranking, these statements
give the exact cardinality of the restricted-growth encoding.
[Rank uniqueness](../math/stirling-bijection.elf)

`st-at-read` takes an original position and returns its unique block label,
strictly below the final block count. `st-same-block` identifies positions
with the same label and is reflexive, symmetric, and transitive. Every label
below the final block count has an original position at which it is
introduced. Every earlier element has a smaller label, so the introduction
is the least element of its block and the labels follow the order of these
least elements.
[Membership](../math/stirling-blocks.elf) ·
[Nonempty blocks and first occurrences](../math/stirling-origins.elf)

Checked examples compute three partitions for three elements into two blocks
and seven for four elements into two blocks. The first example checks that
rank one represents the partition with original positions zero and two in
the same block and position one in the other block.
[Examples](../math/stirling-examples.elf)

`st-last-classify` deletes the final position, returning either an existing
block of the prefix or a singleton created at that position.
`st-last-reconstruct` appends either case. The split and reconstruction
are unique, and the two cases are disjoint. In the existing-block case
the prefix has the same block count. In the singleton case the prefix
has one fewer block.
[Last-position decomposition](../math/stirling-last.elf)

The Bell count sums the Stirling counts from zero through the number of
original elements. The upper limit suffices because each new block uses a
position. `st-bell-rank-build` and `st-bell-unrank` map between partitions
and the summed interval, ordered first by block count. Ranking is
functional and injective across block counts. The checked three-element
example has Bell count five and returns the partition `[0,1,0]` at rank two.
[Bell counts, ranks, and example](../math/stirling-bell.elf)

`st-last-recurrence` proves the corresponding numeric identity for the
same completion counts used by ranking. In particular,
`S(n+1,k) = k*S(n,k) + S(n,k-1)` when `k > 0`. The proof applies to
suffixes with any number of already active blocks. It regroups the two
branches of the checked completion recurrence, and `st-stirling-zero`
handles positive lengths and zero blocks. The checked four-element
example gives six existing-block placements and one singleton placement.
[Traditional recurrence](../math/stirling-last-recurrence.elf)

## Finite integer matrices

The matrix layer uses length-indexed integer rows. For each input weight
and corresponding matrix row, `tl-apply` scales the row by that weight
and sums the results. The matrix and input row share an exact height
index, and the output row has the matrix width. `tl-compose` applies the
right matrix to every row of the left matrix. Both operations are total
and functional. `tl-apply-fuse` proves that applying a row to the left
matrix and then applying the result to the right matrix gives the same
row as applying it to their composition.
[Matrix operations](../math/stirling-finite-linear.elf)
[Application fusion](../math/stirling-finite-linear-laws.elf)

## Finite signed Stirling inversion

For a row of length (N), both matrices use degree indices from zero
through (N-1). Row (n) of the first-kind matrix contains the signed
coefficients of the falling factorial of degree (n). Row (n) of the
second-kind matrix contains the coefficients expressing (x^n) in the
falling-factorial basis. The row-vector convention gives output component
(k) by summing the input weights at (n) times the matrix entries
((n,k)).

`ta-transform-matrices` constructs the two square arrays, their actual
matrix compositions in both orders, and identity certificates for both
compositions. `ta-stirling-roundtrip` accepts any finite integer row,
including the empty row, and constructs both transforms and the inverse
applications with the original row as their exact output. The checked
width-three example transforms `[2,-1,3]` to `[2,-4,3]` by the signed
first-kind matrix and `[2,2,3]` by the second-kind matrix.
[Materialization](../math/stirling-transform-matrices.elf)
[Identity of both products](../math/stirling-transform-identity.elf)
[Round trips and example](../math/stirling-sequence-transform.elf)
