# Local native operations for pair interleaving

[The adjacent-pair machine](../computability/binary-pair-swap.elf)
exchanges the four cells `A B C D` for `C D A B` in exactly nine
ticks on the two-symbol tape. It restores the original head and preserves
the entire exterior tape. Its proof covers all sixteen possible inputs.

[The interleave plan](../computability/binary-pair-interleave-plan.elf)
starts from two contiguous, equally wide lanes of two-cell pairs. At each
stage it moves the first remaining pair of the right lane left across the
remaining tail of the left lane. With width $n$ the checked swap count
is $n(n-1)/2$.

[The wire correspondence](../computability/binary-pair-interleave-wire.elf)
maps a comparator wire to two such contiguous lanes. Each lane uses
`01` for zero, `10` for one, and `00` for a position past the
word's end. The lanes have the same width and share a terminal
`00 00` outside the swap region. Their interleaving is exactly the
comparator's stack encoding.

[The local realization theorem](../computability/binary-pair-interleave-local.elf)
implements every scheduled swap at its designated pair window. It
preserves the terminal block and exterior stacks. The local phases take
exactly $9n(n-1)/2$ ticks before head repositioning.

[The generated seek](../computability/binary-pair-interleave-seek.elf)
moves a selected distance left or right without writing new symbols.
[The round-trip phase](../computability/binary-pair-interleave-slot.elf)
walks from the frame front to a selected pair index, exchanges the pairs,
and returns to the front. The executable linker counts the positioning
moves and the handoffs between phases.

[The width-only compiler](../computability/binary-pair-interleave-width.elf)
generates the position schedule and binary table from the supplied common
lane width. One generated table works for every valid pair of lanes at
that width. The construction gives a family of finite tables indexed by
width.

[The complete padded-lane conversion](../computability/binary-pair-interleave-complete.elf)
runs the selected table once from the front of the contiguous lanes to the
front of the exact comparator wire. Its clock is
one tick plus $4i+14$ per swap at pair index $i$. With $k = n(n-1)/2$ swaps, [the checked bound](../computability/binary-pair-interleave-budget.elf)
is $1 + k(8n+14)$ ticks. The conversion assumes that the two
contiguous lanes already carry their `00` padding and the shared
`00 00` terminator. The next phase prepares equal-width separately delimited frames
for this layout.

## Separately delimited lanes of equal width

For two equal-width frames, the physical input starts with data pairs for
the first word, an explicit `00`, data pairs for the second word, and an
explicit `00`. The left stack and the zero-only exterior to the right
remain fixed. The head starts on the first cell, which is the separator's
first zero when both words are empty.

[The separator compiler](../computability/binary-frame-padding-plan.elf)
uses only the common width. It moves the middle `00` across the second
lane, preserving the data order. [Its native run](../computability/binary-frame-padding-run.elf)
returns to the original head. The result contains the contiguous lanes
followed by the two original delimiters, now adjacent. At width $n$ the
machine uses exactly $n$ exchanges, with a checked clock bound of
$1+n(8n+18)$.

[The linked pipeline](../computability/binary-frame-padding-bridge.elf)
combines this preparation with the width-only interleaver. It halts at
the first cell of the exact comparator wire, and its clock is the sum of
the two phase clocks plus one linking tick. The linked empty-frame example
runs in three ticks. Padding separately delimited words of unequal width
uses the reserve described below.

## Separately delimited lanes of unequal width

Choose a target width $n$ at least as large as either data width, with
gaps $g=n-|A|$ and $h=n-|B|$. The input starts on the first pair and
contains `A 00 B 00`, followed by $g+h$ explicit zero pairs and an
all-zero exterior. Here `A` and `B` denote the data pairs. The
[width-generated padding schedule](../computability/binary-frame-unequal-pattern.elf)
moves the middle delimiter past the second word, then moves $g$ zero
pairs back across the second word. Its native table depends only on
the input widths and $g$.

[The padding run](../computability/binary-frame-unequal-run.elf) returns
to the original head with $g$ zero pairs after the first word, $h$
zero pairs after the second, and two adjacent terminal pairs. It
preserves both words and the exterior. The exact number of exchanges
is $(g+1)|B|$. The exact clock accounts for each exchange at pair
index $i$ with $4i+14$ ticks, plus one final stopping tick. With
$I$ pair slots before the exterior and $K$ exchanges, the checked
clock cap is $1+K(4I+14)$.

[The linked unequal-width pipeline](../computability/binary-frame-unequal-bridge.elf)
continues from that head to the exact comparator wire. Its native clock
adds the padding and interleave clocks plus one linking tick. The
explicit reserve records the tape cells available to the generated
program. The materialization phase below supplies that reserve.


## Implicit zero exterior

[The materializer](../computability/binary-frame-reserve-complete.elf)
starts on the first cell of the physical prefix `A 00 B`. The middle
delimiter is explicit. The second delimiter and the reserve can be
entirely implicit because the exterior is all zero. Given both data
lengths and padding gaps, it generates two read-only walks. The first walk
and its linking bounce expose the required cells. The second walk
restores the original head and retains the exact reserved input
certificate. Previously represented bits are preserved.

Writing $D=2(|A|+|B|+g+h+1)$, the native materialization takes exactly
$2D+3$ ticks. Its table depends on the declared lengths and gaps. The
actual tape still carries the words, which the proof checks against the
declared geometry.

[The full linked converter](../computability/binary-frame-reserve-pipeline.elf)
applies the width-generated unequal-frame converter after materialization.
It halts at the original head on the exact comparator wire and charges
one additional handoff tick beyond the two phase clocks. A checked
example materializes the missing second delimiter and reserve of a
one-bit word paired with an empty word in 15 ticks.

## Native equality from contiguous frames

[The equality compiler](../computability/binary-framed-equality-plan.elf)
generates one binary transition table for the supplied lengths and gaps.
It links conversion of the contiguous `A 00 B` tape to the read-only
comparator. The table has two consecutive designated halting rows.

[The whole-machine run theorem](../computability/binary-framed-equality-run.elf)
returns the length $k$ of the common prefix and identifies the actual
halting row. The equality row carries a proof that the original logical
words coincide. The inequality row carries a witness of a bit mismatch or
a proper prefix. The comparison moves the head just past the decisive
block. Its $4k+5$ ticks and the additional handoff tick are added to the
exact clock of the frame converter.

[Reflection](../computability/binary-framed-equality-reflect.elf)
recovers the same verdict, final tape, and clock from any observed halt on
the certified input. The input convention supplies the lengths used to
generate the table and keeps the middle delimiter explicit. The trailing
zero exterior can be implicit.

Checked whole-machine examples halt with equality for two empty frames in
17 ticks and with inequality for a one-bit frame and an empty frame in
25 ticks.

## Fixed-table frame length extraction

[The length machine](../computability/binary-frame-length-machine.elf)
uses the same ten rows for every input. It reads each data pair and
overwrites it with `11`. The two `00` delimiters separate the
physical unary lengths. The head stops on the second cell of the final
delimiter, which can start out implicit in the zero exterior.

[The run and reflection proofs](../computability/binary-frame-length-run.elf)
recover the exact original bit lengths from the two unary runs and
prove an exact clock of $2|A|+2|B|+8$ ticks. Checked examples include
two empty words in eight ticks and words of lengths two and one in
fourteen ticks. This length operation overwrites the payload bits.
The equality compiler above still takes the lengths when generating its
table.

## Fixed controller for native equality

[The mark-and-sweep table](../computability/binary-fixed-equality-machine.elf)
compares the same contiguous layout with a single table for all widths.
It remembers the next first-frame bit in finite control and marks each
matched pair `11`. After a match it moves left through the second
frame's previous marks, crosses the middle delimiter, and stops that
sweep at the latest first-frame mark. Moving one pair right then starts
the next comparison. The middle `00` is explicit and the final
`00` may be implicit. The run overwrites the pairs it marks.

[The physical routes](../computability/binary-fixed-equality-physical.elf)
give four ticks per moving pair instruction and three ticks for a decision
instruction, including the stop. [The exact run](../computability/binary-fixed-equality-complete.elf)
takes the framed tape and uses neither a supplied width nor a generated
table. Let $a$ be the first word's length and $k$ the common-prefix
length. Each successful pass takes $2a+3$ pair moves. The decisive pass
takes $a+1$ pair moves. Consequently the native clock is
$4(k(2a+3)+a+1)+3$. Its equal exit carries an equality proof and its
different exit carries the first mismatch or proper-prefix witness.
[Reflection](../computability/binary-fixed-equality-reflect.elf) ties
these verdicts and the exact final tape and clock to any observed halt.

Checked examples take seven ticks on two empty frames, eleven ticks
on a first-bit mismatch, and thirty-one ticks on two equal one-bit frames.

## Restoring a separate-mark frame

The [cleanup table](../computability/binary-mark-restore-machine.elf)
uses a three-cell data block. Its first cell is a mark flag and its
last two cells hold the original `01` or `10` payload. The middle
delimiter is an explicit `000`. The final delimiter and the left
anchor can come from the implicit zero exterior.

[The restoration theorem](../computability/binary-mark-restore-run.elf)
proves that the fixed table clears every flag for arbitrary original
flags, preserves the order and value of both payloads, and returns to
the first physical cell. It takes exactly $6|A|+6|B|+17$ ticks.
Some exterior zero cells may become explicit. Checked examples
restore empty frames in 17 ticks and two flagged one-bit frames in
29 ticks.

[The two-entry cleanup](../computability/binary-mark-restore-verdict.elf)
preserves a selected equal or different verdict through its final
native state, at the same restoration cost. Its two final addresses
are distinct. This is a restoration phase for the separate-mark ABI.
The earlier two-cell comparator overwrites its marked payload bits.

## Fixed equality with separate mark cells

[The comparison table](../computability/binary-separate-mark-equality-machine.elf)
runs the same mark-and-sweep algorithm on triples. The inputs start with
cleared flags. Each successful comparison marks a flag cell while the
two payload cells retain their original values. The middle `000` is
explicit, and the final delimiter can come from implicit zero exterior.

[The tape invariant](../computability/binary-separate-mark-equality-tape.elf)
keeps the entire original payload sequence at its original origin as
the cursor moves. [The native run](../computability/binary-separate-mark-equality-run.elf)
returns equality or a mismatch witness and stops on the decisive triple
of the second frame. With first-frame length $a$ and common-prefix
length $k$, its exact clock is $7(k(2a+3)+a+1)+5$ ticks.

[Reflection](../computability/binary-separate-mark-equality-reflect.elf)
connects every observed halt to the same verdict, tape, and clock and
provides the concrete verdict-specific stopping rows. Checked runs take
12 ticks for empty equality, 54 ticks for matching one-bit frames, and
19 ticks for a one-bit mismatch.

[The rewind input certificate](../computability/binary-separate-mark-equality-rewind-ready.elf)
locates the decisive triple explicitly, proves that its right suffix has
clear flags, and verifies the single middle delimiter to its left.
[The backward cleanup](../computability/binary-separate-mark-rewind-run.elf)
consumes that certificate directly. It clears the marked prefix of
the second frame, crosses the middle delimiter, clears the first
frame, and turns at the left zero anchor. Its exact clock is three
ticks per traversed data triple plus ten ticks for the turns and halt.

[The restored comparator](../computability/binary-separate-mark-equality-restored.elf)
links both comparison exits into the verdict-tagged cleanup. It uses a
single fixed table and returns with both payloads and all flags restored
at the original head. Its native clock includes the exact comparison
clock, exact backward cleanup clock, and one handoff tick. Its two
distinct stopping addresses retain the logical equality or mismatch
witness. [The reflection theorem](../computability/binary-separate-mark-equality-restored-reflect.elf)
gives the same restoration, verdict, and clock for every observed halt
on the certified input.
