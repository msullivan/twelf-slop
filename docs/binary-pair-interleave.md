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
is a further phase.
