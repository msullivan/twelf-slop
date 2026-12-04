# Native binary RAM primitives

The RAM simulation uses little-endian bit frames. Each bit has a leading one tag, followed by the payload bit. A zero at a tag position ends the frame. This format lets the scanner leave an arbitrary suffix intact.

| File | Checked result |
| --- | --- |
| `computability/bit-ram-native-frames.elf` | A fixed two-stack program consumes one frame and prepends its bit pairs in reverse order to an arbitrary second stack. |
| `computability/bit-ram-native-frame-cost.elf` | A frame with (z) zero bits and (o) one bits takes exactly (3+6z+10o) structured steps and (6+12z+21o) weighted ticks. |
| `computability/bit-ram-native-frame-machine.elf` | The verified stack-machine and multitape compilers produce a fixed ternary single-tape machine for this scanner. Its halting run has the compiler's counted time envelope, with the input tape footprint explicitly certified. |

The scanner is the word-transfer primitive. The RAM instruction dispatcher, indexed memory search, and binary arithmetic require separate simulation lemmas.
