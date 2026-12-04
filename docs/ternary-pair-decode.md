# One-tape paired-word decoding

The fixed fourteen-row ternary decoder starts at state zero on a literal
paired word. It maps each pair (01) to (0) and each pair (10) to (1).
It scans to the right end of the input, checks and erases one pair at a
time, and prepends each decoded bit to the output buffer to the left.
The head moves back to the first output bit, or the terminal blank for
empty input, and stops in state 13. See [the transition table](../computability/ternary-pair-decode.elf),
[one round](../computability/ternary-pair-decode-round.elf), and
[the loop](../computability/ternary-pair-decode-loop.elf).

`sd-run` takes a validity witness `bna-paired-payload W E` and a canonical
literal tape for (E). It returns an actual halt whose output is the
canonical literal (W) with exterior blank padding.
`sd-run-padded` also accepts exterior blank padding at entry and returns
the same clock. `sd-roundtrip-build` uses the expander's actual final
tape as the decoder's initial tape and proves that the result holds the
original word up to exterior padding. The correctness theorems require
a valid pairing witness. See [the whole-run proof](../computability/ternary-pair-decode-correct.elf)
and [padded execution and the roundtrip](../computability/ternary-pair-decode-padding.elf).

For a logical word of length (n), startup takes (2n+3) ticks. A round
with (k) earlier encoded cells and (e) previously decoded cells takes
(2k+2e+6) ticks. The finish takes (n+3), counting the stop. The same
exact recurrence underlies the fixed bound ((2n+3)+n(6n+6)+(n+3)).
The checked examples recover the empty word in six decoder ticks and
recover (01) from (0110) in thirty. See [the clock proof and examples](../computability/ternary-pair-decode-clock.elf).
