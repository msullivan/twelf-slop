# A native two-symbol pair-frame scanner

The scanner reads adjacent bit pairs from the current tape head. It decodes
`01` as zero and `10` as one. The first `00` pair ends the frame at
accepting state 3. The first `11` pair ends the frame at rejecting state 4.
Both exits leave the head on the first bit of that pair and retain the exact
right tail past its second bit. The zero symbol is also the tape blank, so
implicit exterior zeros can complete a pair or serve as its delimiter.

[The scanner table and its execution proof](../computability/binary-pair-frame-scan.elf)
define the prefix parser and prove that it runs on every finitely represented
tape. For a decoded prefix of length (n), the exact clock is (2n+3)
ticks. The count includes two moves per data pair, two moves at the boundary
pair, and one stopping tick. Each move writes back the bit it reads.

[The reflection proof](../computability/binary-pair-frame-reflect.elf) proves
uniqueness of the prefix parse and recovers the parsed prefix, endpoint, and
clock from every observed halt. Its checked queries cover acceptance of a
two-bit word, rejection after one valid pair, and acceptance when the final
one bit is encoded using an implicit zero.

[The wire-format adapter](../computability/binary-pair-frame-wire.elf) proves
that a closed `cl-b2-word` frame is accepted at its delimiter, with the
original logical word and an all-zero suffix. For a general stream the scanner
stops at the first delimiter and leaves the suffix available to another
phase.

[The sequencing adapter](../computability/binary-pair-frame-link.elf)
certifies confinement to the scanner's five rows and builds a link to an
arbitrary native continuation at the accepting exit. The rejecting row
remains a stop.
