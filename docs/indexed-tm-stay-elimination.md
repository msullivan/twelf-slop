# Eliminating stays from a single-tape machine

`se-compile-build` takes a single-tape machine that permits stays over
any nonempty alphabet of size `A`. It returns a single-tape machine
over the same alphabet with stays forbidden. For `S` source rows,
the target has exactly `(A+1)*S` rows. Source state `q`, including
a missing state, corresponds to target address `q*(A+1)`.

Each block has an entry row and one return row per scanned symbol.
An ordinary move writes and advances in one target move. A stay
writes and moves right into its symbol's return row. That row reads
and preserves the neighboring symbol, moves left, and jumps to
the translated destination. The separate return rows let stays on
different symbols jump to different destinations. A source stop
takes one target stopping tick.

`se-launch` constructs an aligned target launch with the same tape.
`se-preserve` and `se-reflect` check halting in both directions for
every aligned entry, including inputs with explicit trailing zeroes
on the target tape. The final alignment records the scaled state and
the same tape contents, allowing extra explicit trailing zeroes.
The extra padding accounts for a right-left excursion into an
implicit blank.

The checked example has two stay actions in one row. The actions
write different symbols and jump to missing labels 1 and 2. The
three-row target halts at labels 3 and 6 with the expected writes and
a newly explicit trailing blank. The query also checks reflection
of both target halts.

Load the [compiler](../computability/indexed-tm-stay-elimination.elf),
[tape correspondence](../computability/indexed-tm-stay-tape.elf),
[dispatch proofs](../computability/indexed-tm-stay-lookup.elf), and
[halting proofs](../computability/indexed-tm-stay-correct.elf) in that order
after the shared TM core, determinism, and tick construction.
