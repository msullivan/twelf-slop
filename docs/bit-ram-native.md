# Native binary RAM primitives

The RAM simulation uses little-endian bit frames. Each bit has a leading one tag, followed by the payload bit. A zero at a tag position ends the frame. This format lets the scanner leave an arbitrary suffix intact.

| File | Checked result |
| --- | --- |
| `computability/bit-ram-native-frames.elf` | A fixed two-stack program consumes one frame and prepends its bit pairs in reverse order to an arbitrary second stack. |
| `computability/bit-ram-native-frame-cost.elf` | A frame with (z) zero bits and (o) one bits takes exactly (3+6z+10o) structured steps and (6+12z+21o) weighted ticks. |
| `computability/bit-ram-native-frame-machine.elf` | The verified stack-machine and multitape compilers produce a fixed ternary single-tape machine for this scanner. Its halting run has the compiler's counted time envelope, with the input tape footprint explicitly certified. |

The scanner is the word-transfer primitive. The RAM instruction dispatcher, indexed memory search, and binary arithmetic require separate simulation lemmas.

`computability/bit-ram-native-memory.elf` connects these frames to the RAM's canonical words and first-match sparse memory. The record decoder recognizes a zero end tag or a one tag followed by an address and a payload. The total theorem `rnf-search` returns the address lookup proof, the tape suffix beginning at the first matching record or end tag, and a count of records skipped. The theorem describes the tape representation and its abstract cursor. A transition-level implementation of the cursor is a separate simulation result.

`computability/bit-ram-native-fanout.elf` verifies a three-lane version of the fixed transfer program. It consumes one frame and yields independently delimited, reversed copies over two arbitrary tape suffixes. Both copies carry the same bit sequence, and the source lane exposes the suffix after the original frame.

`computability/bit-ram-native-reverse.elf` proves reversal involutive on binary words and connects that proof to a second native transfer. The second pass returns an original-order frame above any caller-supplied suffix.

`computability/bit-ram-native-footprint.elf` counts physical cells through an arbitrary unchanged tape suffix. After (s) RAM steps with total bit cost (b), memory with initial record count (c_0) and initial word width bound (w_0) fits in (1+(c_0+s)(4(w_0+b)+3)) tagged cells. Each record uses one record tag and two framed words.

`computability/bit-ram-native-record-scan.elf` verifies the fixed two-lane structured loop that can pass one complete RAM record or traverse every record to the end tag. It moves the address and payload bit pairs onto the accumulator as it traverses them. Key comparison and stopping on a match remain at the abstract cursor level.

`computability/bit-ram-native-compare.elf` compares two frames on separate stack lanes. Its fixed table consumes equal bit pairs, halts at the first differing bit or length, and writes the equal or different flag to the first lane. The verification tracks the exact stack clock and compiles the comparator to a fixed ternary single-tape machine with a counted time envelope. Comparison consumes the working copies, so a caller can retain originals using the fanout and restoration primitives.

`computability/bit-ram-native-key-compare.elf` proves that the comparison verdict on canonical RAM address frames agrees with the source memory's structural key relation. The result carries either address equality or explicit apartness, along with the flagged final store and exact comparator clock.

`computability/bit-ram-native-search-trace.elf` constructs the first-match result using the concrete comparator verdict at each examined record. Its trace retains the comparator execution and clock for each comparison, the traversal execution for each skipped record, and the source RAM load proof. These are separate component runs with independently prepared lane stores. The trace is an interface for linking them into a single search table.

`computability/register-table-rebase.elf` supplies the stack-table linker used to connect operational components. It relocates absolute branch targets below a chosen table-tree address and replaces explicit stop rows with a jump to a supplied continuation. Its execution theorem preserves each original moving tick and inserts the handoff jump. The source run must end at an explicit stop row.

`computability/register-table-placement.elf` fits a raw stack table onto any ordered selection of lanes in a larger store. It preserves all unused stack contents and both exact clocks. The relocation module also provides the structured assembler variant whose exit is an explicit stop, so structured fragments can use the same continuation linker.

`computability/bit-ram-native-mirror.elf` exchanges the two lanes of any two-stack structured program, preserving both exact clocks. This lets a placed frame transfer restore a word from a later scratch lane to its original earlier lane.

`computability/bit-ram-native-drop.elf` checks a one-lane fixed program that discards a framed scratch word and leaves the suffix beneath its terminator intact.

`computability/bit-ram-native-copy.elf` verifies a fixed four-lane copying program. It leaves the original frame in place, returns an original-order copy, and empties both scratch lanes. `computability/bit-ram-native-search-prepare.elf` places that operation beside a three-lane address reader. The combined seven-lane program preserves the query, advances memory to the current payload, and produces disposable framed copies of the query and record address.

The comparator consumes both payload bits when it finds a mismatch and certifies that both remaining work frames begin at a tag. This lets the caller discard them using the ordinary frame disposal routine.

`computability/bit-ram-native-search-clean.elf` clears the comparator working lanes and either leaves the current payload in place or advances to the next record. `computability/bit-ram-native-search.elf` links preparation, comparison, and those two cleanup branches in one fixed table. Its halting theorem returns the first matching payload frame or a zero frame for an absent address. It preserves the queried key and consumes the skipped prefix of records. The same theorem is lifted through the verified compilers to an actual fixed ternary single-tape machine, with a time envelope in initial footprint and stack instruction count.

`computability/bit-ram-native-memory-pack.elf` verifies packing every cell of an encoded memory list into a reversed outer bit frame and recovering the original stack by unpacking it. `computability/bit-ram-native-memory-copy.elf` uses these operations to duplicate a memory image bit-for-bit with a fixed six-lane program and leave its scratch lanes empty. `computability/bit-ram-native-readonly.elf` composes this duplicator with the sparse search. Its native halting theorem `rna-native` preserves the original memory and query, and returns a frame for the matched value or zero. Its time envelope uses the physical input footprint and exact stack instruction count.

`computability/register-table-rebase-clock.elf` proves that a linked stack execution has exactly the two original instruction counts plus one for the handoff jump. It also recovers the instruction count of an explicitly stopping structured table as its structured source count plus the entry jump.

`computability/bit-ram-native-compare-bound.elf` links the comparator's actual stack execution to a bound of (6n+7) instructions, where (n) is the number of payload bits in the first comparand. It charges six instructions per matching bit pair, three for a length verdict, and seven for a mismatching bit verdict.

`computability/bit-ram-native-pack-clock.elf` proves the exact operational packer recurrence and the bound (16B+5) structured stack instructions, where (B) counts the RAM model's charged address and payload widths and one tag per explicit record.

`computability/bit-ram-native-store-semantics.elf` relates the source replacement-or-append semantics to a prepend-only log. Each observation transfers in both directions for any finite history of stores. `computability/bit-ram-native-store.elf` verifies a fixed stack and ternary single-tape program that copies an address and value onto that log and prefixes the new record tag while preserving both input frames. The resulting log still represents the source memory after its store.

`computability/bit-ram-native-log-space.elf` evolves the certified log representation through any finite RAM execution. After (s) instructions and bit cost (b), an initial log with at most (n_0) records and width (w_0) has at most (n_0+s) records with widths at most (w_0+b). Its encoded prefix therefore uses at most (1+(n_0+s)(4(w_0+b)+3)) cells.
