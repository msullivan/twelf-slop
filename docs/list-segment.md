# Exact list segment replacement

`templates/list-segment.gelf` replaces a segment at a zero-based start
offset `I` and removal width `W` with a supplied insertion list. The
start and width are exact. The decision returns the new list or
certifies either that the start is past the end or that the remainder
is shorter than the requested width. Inserting at the end is valid
when the removal width is zero.

A successful replacement shares the original prefix and suffix and
supplies append witnesses for both decompositions. If the insertion
has length `A` and the shared suffix has length `S`,
`segment-replace-lengths-EL` certifies the old and new lengths
`(I + W) + S` and `(I + A) + S`.

`templates/list-segment-lookup.gelf` verifies three lookup rules.

- A source lookup before `I` gives the same result at the same index.
- An insertion lookup at local index `K` gives the same result at
  output index `I + K`.
- A source suffix lookup at `I + (W + K)` gives the same result at
  output index `I + (A + K)`.

The origin theorem classifies every successful output lookup into
one of those three cases and returns the supporting index witnesses.
The existing length-based lookup theorem gives an out-of-range
witness for any index at or beyond the certified output length.
`segment-outside-conflict-EL` also refutes successful replacement
when the requested range was rejected.

The bit instance replaces the middle two entries of `[0,1,0,1]`
by `[1]`, producing `[0,1,1]` and checking all three lookup
rules. Its queries also cover both kinds of rejected range and
insertion at the end. The generated `build/list-segment.elf`
follows the generic structural and window signatures.
