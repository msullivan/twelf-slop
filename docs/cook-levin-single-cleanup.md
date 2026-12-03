# Final cleanup of the literal packed output

`cl-single-cleanup` starts at the fixed compaction controller's cleanup
entry. The head is on the rightmost cell of a nonempty encoded binary
prefix. To its right is a blank gap followed by the packed word and a
one-bit sentinel, with blank padding beyond both ends.

The controller erases the prefix to its left, crosses the erased cells
and gap, removes the sentinel, and returns to the first cell of the
unchanged packed word. The final tape satisfies `cl-single-ordinary-word`:
the head sees the first bit, or a blank for the empty word, and all cells
outside the word are blank.

The exact time is `2A + G + 2B + 6` ticks, including the final stop, for
`A` prefix cells, `G` gap cells, and `B` packed bits. Two checked
queries cover a one-cell prefix with empty and one-bit outputs.

Load the cleanup after the fixed compaction table, the blank-gap
sweep, the occupied binary strip proofs, and the reverse-copy signature.
[`cook-levin-single-output-cleanup.elf`](../computability/cook-levin-single-output-cleanup.elf)

The companion price builder computes this exact cost from three lengths.
The monotonicity lemma gives an upper bound when any of those lengths is
replaced by an upper bound. Load the cost proofs after the cleanup
and `math/graph-finite.elf`.
[`cook-levin-single-output-cleanup-cost.elf`](../computability/cook-levin-single-output-cleanup-cost.elf)
