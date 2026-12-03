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
