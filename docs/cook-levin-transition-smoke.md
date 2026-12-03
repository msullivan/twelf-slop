# Two-cell transition emission check

The checked theorem `ce-two-cell-transition-smoke` uses a one-state verifier whose three symbol cases stop. Each of its two rows has one control bit and two three-bit tape cells. The row width is seven, the offset is zero, the packed suffix is empty, and the time and scratch stacks start empty.

The theorem builds the standard transition clauses, the fixed native transition program, and the runtime action geometry. It invokes `ce-transition-runtime-run` and uses exact control determinacy to identify the emitted formula with the standard formula. Its outputs include the native word and the packed code derivation for that exact formula.

The focused Twelf totality check passed. A separate interpreted query for the concrete theorem timed out at 35 seconds with peak resident memory of about 9.8 GiB. A 60-second attempt also timed out. The proof file contains no interpreted query.

Load [`cook-levin-emit-transition-examples.elf`](../computability/cook-levin-emit-transition-examples.elf) after the transition runtime, the global shift geometry adapter, and exact control determinacy.
