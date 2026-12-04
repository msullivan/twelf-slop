# Binary comparison of interleaved frames

The [comparator](../computability/binary-pair-frame-compare.elf) compares
two words on a two-symbol single tape. Each four-cell block contains the
next encoded pair of the first word followed by the next encoded pair
of the second word. A pair is `01` for zero, `10` for one, or `00`
for an exhausted word. Exhausted words continue contributing `00` until
both words end. `bfc-wire-build` constructs this physical layout for any
two finite binary words.

The machine reads blocks until the words disagree or both end. State 12
means they are equal and state 13 means they differ. It also distinguishes
a proper prefix from equality. With a common prefix of length (k),
`bfc-run` proves an exact cost of (4k+5) ticks, including the stopping
tick. It gives an exact read-only sweep of (4k+4) cells. The final tape
head is on the cell after the decisive block. Every move writes back the
bit it read, with an implicit zero used when the destination lies just
beyond the explicit tape.

`bfc-equal-sound` and `bfc-equal-complete` connect the equality exit
with equality of the original logical words. `bfc-reflect` recovers the
same result, read-only tape effect, and exact time for every observed
halt on a certified wire. Checked examples cover two empty words, equal
nonempty words, proper prefixes, and an immediate bit mismatch.
