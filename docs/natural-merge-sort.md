# Natural merge sort

The generic detector in `templates/natural-merge-runs.gelf` constructs
the maximal nondecreasing contiguous runs of a list. It scans one
adjacent pair at a time. An order-preserving pair stays in the same run,
and a strict descent starts a new run. Equal keys therefore stay in
their original order.

`run-scan-build-EL` returns a run sequence and an exact comparison
count. The checked certificates show that each run is nonempty and
sorted, that adjacent runs are separated by a strict descent, and that
concatenating the runs reproduces the input in its original order.
`run-scan-cost-nonempty-EL` certifies (n-1) comparisons on a nonempty
list of length (n). The empty case costs zero.

The natural-key example in `instances/natural-merge-sort.elf.in` uses
distinct payloads. It verifies two comparisons and the two runs
([1]) and ([0,1]) on keys ([1,0,1]). The generated signature
`build/natural-merge-sort.elf` follows the stable merge instance.

## Merge passes and correctness

The sorter merges adjacent pairs of runs from left to right and carries
an unpaired last run into the next pass. The number of runs becomes
`ceil(R / 2)` after a pass. The checked ceiling-logarithm capacity is
therefore enough to finish at one run, or at zero runs for an empty
input.

- `natural-merge-sort-build-EL` constructs the run count, output list,
  and exact number of comparator calls for each closed input list.
- `natural-merge-sort-runs-EL` certifies that the reported run count
  counts the detected maximal runs.
- `natural-merge-sort-sorted-EL` and
  `natural-merge-sort-permutes-EL` give sortedness and permutation.
- `natural-merge-sort-stable-EL` preserves every given key projection.
  Passes only merge adjacent runs, and the existing left-biased merge
  theorem preserves the original order of entries with the same key.
- `natural-merge-sort-bound-EL` preserves length and bounds comparisons
  by `max(N - 1, 0) + N * ceil(log2(R))` for length `N` and detected run
  count `R`. The logarithm witness is zero at `R = 0`. Detection
  accounts for the first term. Each pass costs at most `N` and preserves
  the total length of the runs.

The natural-key instance checks the sorted result and tied payload
order on keys `[1,0,1]`, with four comparisons. On its already sorted
output, a second example detects one run and uses two comparisons,
all in detection. The cost bound measures comparator calls.
