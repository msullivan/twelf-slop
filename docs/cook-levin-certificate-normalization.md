# Bounded variable-length certificates

The fixed Cook–Levin verifier interface uses an exact certificate length.
`cn-bounded-accepts` instead permits an original certificate of any length
at most `P(n)`, where `n` is the binary input length. The source must halt
at its designated accepting state within `B(n)` moving ticks.

For a certificate `c`, the encoding writes `c 1 0…0` in exactly
`P(n)+1` cells. The last one separates the certificate from its padding.
The all-zero word has no valid delimiter. The encoding and exhaustive
classification of binary guesses are checked in
[cook-levin-certificate-normalization.elf](../computability/cook-levin-certificate-normalization.elf).

`cn-link-build` places a fixed seven-row decoder before the original
verifier. It scans past the input and guess, erases the trailing zeros and
last one, and rewinds to the source launch. Erasing symbols can leave
explicit blanks beyond the recovered certificate.
[cook-levin-certificate-padding.elf](../computability/cook-levin-certificate-padding.elf)
matches original and blank-padded runs in both directions, preserving the
exact moving count and final state. This lets the original machine run
unchanged except for relocating its state addresses by seven.

On a valid guess, the decoder takes exactly `2(n+P(n))+8` moving ticks.
An all-zero guess halts at state three, before the relocated source
addresses. `cn-normalize-forward` and `cn-normalize-back` establish
equivalence between bounded acceptance and exact-length acceptance on
the linked machine. The exact policy is `P(n)+1` and the new moving clock
is `B(n)+2(n+P(n))+8`. The reverse proof decomposes the actual halt and
cancels the exact decoder time to recover the original clock.
[cook-levin-certificate-normalization-correct.elf](../computability/cook-levin-certificate-normalization-correct.elf)

`cn-native-reducer-build` feeds that linked verifier to the fixed native
Cook–Levin reducer. Its literal-input theorem returns the same checked
packed output and native clock as the fixed reducer. The two correctness
directions connect SAT acceptance of that actual output with an original
variable-length certificate for the same literal word.
[cook-levin-bounded-certificate-reducer.elf](../computability/cook-levin-bounded-certificate-reducer.elf)
