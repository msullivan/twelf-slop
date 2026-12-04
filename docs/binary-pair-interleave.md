# Local native operations for pair interleaving

[The adjacent-pair machine](../computability/binary-pair-swap.elf)
exchanges the four cells `A B C D` for `C D A B` in exactly nine
ticks on the two-symbol tape. It restores the original head and preserves
the entire exterior tape. Its proof covers all sixteen possible inputs.

[The interleave plan](../computability/binary-pair-interleave-plan.elf)
starts from two contiguous, equally wide lanes of two-cell pairs. At each
stage it moves the first remaining pair of the right lane left across the
remaining tail of the left lane. With width (n) the checked swap count
is (n(n-1)/2).

[The wire correspondence](../computability/binary-pair-interleave-wire.elf)
maps a comparator wire to two such contiguous lanes. Each lane uses
`01` for zero, `10` for one, and `00` for a position past the
word's end. The lanes have the same width and share a terminal
`00 00` outside the swap region. Their interleaving is exactly the
comparator's stack encoding.

[The local realization theorem](../computability/binary-pair-interleave-local.elf)
implements every scheduled swap at its designated pair window. It
preserves the terminal block and exterior stacks. The local phases take
exactly (9n(n-1)/2) ticks. Their head handoffs require repositioning
between windows. A fixed native controller for those handoffs and a
bootstrap from separately delimited, unpadded frames remain to be proved.
