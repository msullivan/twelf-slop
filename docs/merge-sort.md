# Stable merge sort

The generic merge in `templates/merge-sort.gelf` selects the left
head on ties and counts one comparison whenever both lists are
nonempty. The checked theorems build a merge for any two input
lists, preserve sortedness of sorted inputs, establish permutation
of their concatenation, and bound comparisons by the combined
input length. They reuse the order, length, and permutation
judgments from the insertion sort development.

The generic key-projection theorem in
`templates/merge-sort-stability.gelf` takes a sorted left input
and proves that any key's projection of the merged list is the
concatenation of the two input projections. In the right-head case,
a matching right head is strictly below every left entry, so the
left projection is empty. This uses the supplied compatibility
of the comparator and key equality. The natural-key instance
keeps a separate natural payload for distinguishing equal keys.

`math/merge-sort-arith.elf` checks the balanced sizes used by
the recursive sorter. Every length has a ceiling-logarithm
witness. Its level is zero when the length is at most one.
At positive levels, the length is greater than the previous
power of two and at most twice that power. A length at most
twice a capacity splits into its rounded-up and rounded-down
halves, each at most the capacity.

The recursive sorter in `templates/merge-sort-recursive.gelf` uses
a contiguous prefix and suffix of these lengths. The builder
finds the ceiling-logarithm witness, checks both halves fit at
the next lower level, recursively sorts both, and merges them.
`merge-sort-sorted-EL` establishes sortedness of every result.

The load order includes natural arithmetic and Euclidean arithmetic, the existing generated
sorting instance, merge-sort arithmetic, and the generated
merge-sort instance. The project check builds the generated
signatures and loads them through the safe Twelf server.
