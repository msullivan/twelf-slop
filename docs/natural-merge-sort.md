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
