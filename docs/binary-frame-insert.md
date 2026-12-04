# Native insertion in binary frames

The fixed ten-state `bmi-table` inserts a chosen bit before either one
ordinary frame or two contiguous ordinary frames. An ordinary frame spells
payload bits as `01` and `10` and ends with `00`. The table shifts the
encoded suffix one cell right by carrying the previous symbol in its state.
It writes the inserted bit at the original head, preserves the tape to its
left, and halts on the first zero of the shifted final delimiter.

`bmi-run` checks the exact final tape and a clock of `2|A|+2|B|+6`
ticks for two payloads. `bmi-single` checks the corresponding `2|W|+4`
clock at the single-frame entry. Both results include the terminal halt tick.
The final delimiter may start in implicit zero padding. Two checked queries
exercise exact output tapes and clocks for empty and nonempty pairs of frames.

The insertion pass is a local primitive for separate-mark encoding. A
complete converter also needs a native return to the unconverted suffix and
a loop that inserts one mark before each payload pair.

The fixed four-state return pass in `binary-frame-insert-return.elf` starts
on the first shifted terminal zero. It moves left across aligned pairs until
it reads the reserved `11` marker, preserving every bit and halting on the
marker's first cell. `bmr-return` reconstructs the ordinary two-frame
suffix immediately to the right of the marker in `2|A|+2|B|+5` ticks.
`bmr-return-single` handles a single ordinary frame in `2|W|+3` ticks.

`bmr-round-build` links insertion and return into one fixed table.
`bmr-round` starts immediately to the right of the temporary marker's
first one, inserts its second one, and returns to the marker. It preserves
both payloads and gives the exact sum of the two phase clocks plus one
sequencer tick. The empty-frame query checks both explicit output delimiters
and the 12-tick clock.

The separate `bmr-clear` phase takes four moves. Starting at the marker,
it restores the saved bit in the first marker cell, writes zero into the
second marker cell, and moves past the resulting three-cell block. The
proof gives the exact next head and contents for any original pair.

The controller uses distinct first- and second-frame entries. The two-move
`bfd-first` and `bfd-second` dispatch proofs distinguish `01` and
`10` payload pairs from a `00` delimiter. The first delimiter gets a
zero mark and transfers control to the second frame. The final delimiter
is already followed entirely by zeros and ends iteration. The two-move
`bfd-seed` phase saves the original left bit in the exit state and puts
the first marker one in its cell. The fixed insertion round then uses
`bmr-round` on the first frame and `bfsr-round` on the second frame.

`bfc-convert-head-build` identifies the exact unconverted suffix after an ordinary
pair. At the middle delimiter it returns the entire second payload, and at
the final delimiter it returns the zero-padding witness. The reusable
`b2-fill-place` theorem relocates moving paths of these local tables into
a controller whose stopping branches are wired to continuations. Each
relocated path keeps its exact tapes and clock.

`binary-frame-convert-machine.elf` defines a fixed 152-state table with
native backedges. The two dispatch entries separate the first frame and
the second frame. Three processing contexts handle first-frame payload,
middle delimiter, and second-frame payload. Each context has two copies
of the shift-and-return round so that its state retains the saved bit.
The checked table certificate verifies that wiring fills only stopping
branches of its unconnected template. The final stop is on the first
zero of the second frame's delimiter. `bfcl-convert` in `binary-frame-convert-loop.elf` checks this run
for arbitrary ordinary frames. Its layout witness specifies, in forward
tape order, the zero-marked triples of the first word, a single middle
`000` triple, and the zero-marked triples of the second word. The head
halts on the first zero of the final delimiter. Starting with an empty
left stack can materialize one exterior zero.

The clock witness adds the exact native clock of each iteration to the
rest of the run. Each iteration has eight setup moves, the measured
moving prefix of its shift-and-return round, and eight cleanup moves.
The final delimiter takes two moves and the stop tick.

## Comparing ordinary frames

`bfcq-build` builds one width-independent binary table. It links the
converter, the backward rewind of the two clear regions, and the restored
comparator. The verified rewind puts the head on the first flag in
exactly three ticks per payload bit plus ten. Each handoff adds one tick
to the sum of its two standalone clocks.

`bfcq-native` takes the two contiguous ordinary frames and returns an
equal or different halt, with a logical equality or difference witness.
Both words are present in the output as clear separate-mark triples, and
the head is on the first flag. The exact clock includes conversion,
rewind, comparison and its restoration, and the two handoffs.
`bfcq-reflect` certifies the same verdict, output tape, and clock for
every observed halt of the compiled machine on those inputs.
