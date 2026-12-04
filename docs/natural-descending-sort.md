# Bidirectional natural runs

`templates/natural-descending-reverse.gelf` checks accumulator reversal
for strictly decreasing runs. Each step moves one element and performs no
key comparisons. The reversed run is sorted, and reversal is a permutation
of the original run. Stability follows because a strict descent makes any
given key occur at most once in that run. The checked theorem
`run-reverse-onto-stable-EL` preserves each key's projection even when the
run is reversed onto an arbitrary suffix.

The generated instance `build/natural-descending-sort.elf` follows
`build/natural-merge-sort.elf`. It checks sorting keys `[1,0]` by reversal
and preserving the corresponding projection at key `1`.

## Detection and sorting

`templates/natural-descending-runs.gelf` labels each original adjacent
pair once. The greedy splitter chooses a run's direction from its first
pair and extends it until a comparison disagrees. A final singleton is
nondecreasing. The first conflicting pair certifies the boundary. Two
successive runs can have the same direction because the boundary pair
belongs to neither run. Equal keys can extend a nondecreasing run and
always stop a strictly decreasing run.

`templates/natural-descending-normalize.gelf` reverses the strictly
decreasing runs and leaves the nondecreasing runs in place. It checks
that the resulting runs are sorted and that their concatenation
preserves both permutation and the exact projection at each key.

`rd-sort-build-EL` reuses the existing adjacent merge passes. The
`rd-sort-sorted-EL`, `rd-sort-permutes-EL`, and `rd-sort-stable-EL`
theorems certify its output. `rd-sort-runs-EL` returns the original
segmentation and certifies its run count. `rd-sort-bound-EL` checks
the bound `max(N - 1, 0) + N * ceil(log2(R))` for list length `N`
and detected run count `R`, taking the logarithm as zero when
`R = 0`. Splitting and reversal reuse the comparison labels. The
bound counts the original comparisons and the merge comparisons.

The natural-key instance checks `[2,1a,1b,0]` with distinct payloads
on the equal keys. It finds two descending runs, uses six comparisons,
and keeps `1a` before `1b`. It also checks that `[2,1,0]` is one
descending run and sorts in two comparisons.
