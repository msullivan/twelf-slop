# Run-length encoding

`templates/list-run-length.gelf` implements a generic codec for lists
with decidable element equality. Each run stores a symbol and the
number of repetitions after its first occurrence. Thus a stored count
of zero represents one occurrence, and every run has positive length.
The empty list is represented by zero runs.

`rle-encode-EL` groups maximal consecutive occurrences of the same
symbol. `rle-decode-EL` expands any run sequence, including one with
equal neighboring run symbols. `rle-canonical-decide-EL` checks whether
adjacent run symbols are always distinct. On failure it supplies
evidence locating an equal adjacent pair.

`templates/list-run-length-laws.gelf` verifies both round trips.
Decoding an encoding recovers the input list. Re-encoding a decoded
sequence recovers its original runs exactly when that sequence was
canonical. The proof also checks that two canonical representations
with the same expansion are equal and that the decoded length is the
sum of the run lengths. `rle-normalize-EL` returns the unique canonical
representation of the same expanded list by decoding and re-encoding.

The bit instance encodes `[0,0,1,0]` as the runs `(0,2), (1,1), (0,1)`,
where the displayed counts are full run lengths. The example checks
that splitting the first run into two singleton zero runs yields a
noncanonical sequence that normalizes to the same three runs.
The generated `build/list-run-length.elf` follows the structural list
signatures and uses the bit equality instance from `build/list-laws.elf`.

`templates/list-run-length-count.gelf` counts adjacent unequal pairs
as changes. `rle-code-count-EL` proves that an empty list has zero runs
and zero changes. For every nonempty list, its canonical encoding has
one run plus its number of changes. The bit instance checks two
changes and three runs in `[0,0,1,0]`.

## Appending encoded lists

`templates/list-run-length-append.gelf` joins the run sequences
directly. With two nonempty operands, it compares the last symbol of
the left encoding with the first symbol of the right encoding. Equal
symbols give one run whose length is the sum of the two boundary
lengths. Unequal symbols leave both runs in place. Every other run
keeps its symbol and length.

`rle-code-append-EL` checks that this direct join yields the canonical
encoding of the concatenated list. `rle-join-count-EL` certifies that
the result keeps the sum of the operand run counts or reduces it by
exactly one at an equal boundary. The bit examples check both cases.

[Adjacent grouping by mapped key](list-group-by.md) reuses these run
boundaries while retaining the list's original values.
