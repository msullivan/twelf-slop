# One-tape pair expansion

The fixed fourteen-row ternary machine starts at state zero on a canonical
literal tape. It maps each input bit to a two-bit pair, (0mapsto01) and
(1mapsto10). Its final state is 13. At that state the head is on the
first output bit, or the terminal blank if the input was empty. The
output has no interior blanks, and its tape agrees with the canonical
paired word up to exterior blank padding. The source bits are erased
as they are processed.

The controller puts a blank separator just to the left of the input.
Starting at the input's right end, it erases one bit, crosses the earlier
input and the separator, and prepends the corresponding pair to the
output on the left. It then returns across both regions. A final scan
positions the head at the beginning of the output. See
[the transition table](../computability/ternary-pair-expand.elf),
[the mirrored sweeps](../computability/ternary-pair-expand-sweeps.elf),
[one round](../computability/ternary-pair-expand-round.elf), and
[the loop](../computability/ternary-pair-expand-loop.elf).

The theorem `sx-run` produces the actual halting run, the `bna-paired-payload`
witness, the final tape padding proof, and the exact tick count. The clock
records (n+3) startup ticks, (2k+2e+7) ticks for each round with earlier
input width (k) and current output width (e), and (2n+3) finishing
ticks including the stop. `sx-clock-bound` proves the fixed polynomial
bound ((n+3)+n(6n+7)+(2n+3)) on the native clock. Checked examples
cover the empty input and the input (01), which yields (0110) in
32 ticks. See [the whole run](../computability/ternary-pair-expand-correct.elf)
and [the quadratic bound](../computability/ternary-pair-expand-clock.elf).
