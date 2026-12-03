# Intersperse and intercalate

`templates/list-intersperse.gelf` inserts one element in every gap
between consecutive list elements. It preserves the empty and
singleton lists. The length proof gives the original length plus
the number of gaps, which is zero for an empty list and one less
than the length otherwise. For two nonempty operands, interspersing
their concatenation adds one boundary separator between the two
individual results.

An input element at zero-based index `I` moves to `2*I`. If the
input has an element at `I+1`, the output at `2*I+1` is the
separator. The converse lookup proof classifies every output index
into an original position or a gap. These witnesses distinguish
roles even when the separator and a source element have equal values.

`templates/list-intercalate.gelf` intersperses a separator list
among a list of chunks and flattens the result. Its length theorem
gives the sum of the chunk lengths plus the separator length times
the number of gaps between chunks. Empty chunks still count toward
those gaps. An empty separator gives ordinary flattening. The
append law for nonempty chunk lists inserts one separator at their
common boundary.

`templates/list-flatten-index.gelf` locates each successful flat
lookup at an exact chunk and local index, with length witnesses for
the prefix shifts. The intercalate origin theorem uses that coordinate
to distinguish positions in original chunks from positions in inserted
separator copies.

The bit instance checks source and separator values that coincide and
intercalates `[1,0]` between `[[0], [], [1]]`. The result has length
six with two separator copies. The queries also check lookup origins,
the append law, and flattening with an empty separator.
