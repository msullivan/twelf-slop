# Assembling bounded Turing machines

The assembler resolves an `asm-table T Form A` with a designated
blank of type `fin A`. If the unresolved table contains `N` rows,
the result is an `it-machine T (N + 1) A` with the same blank.
Raw labels below `N` retain their ordinals. All other labels map
to the final state, which explicitly stops for every scan vector.
The number of tapes and alphabet size are arbitrary within these
indices. Both one-head commands and explicit edit vectors compile
to the same bounded action type.

| Closed-world total judgment | Result |
| --- | --- |
| `asm-assemble-build` | Given the tape and alphabet counts, the blank symbol, and the unresolved table, constructs the row count, bounded machine, and assembly witness. |
| `asm-configuration-build` | Given the row count and an unresolved configuration, constructs the corresponding indexed configuration with identical tape contents. |
| `asm-tick-forward` | Given an assembly witness, an encoded launch, and one raw tick, produces one indexed tick with the corresponding outcome. |
| `asm-tick-reflect` | Given an indexed tick from an encoded launch, recovers the raw tick and its corresponding outcome. |
| `asm-halts-forward` | Given a raw halt from an encoded launch, constructs an indexed halt and a final configuration correspondence. |
| `asm-halts-reflect` | Given an indexed halt from an encoded launch, recovers the raw halt and its final configuration correspondence. |

Both halting directions return the same tick count, including the
final stop. The configuration relation retains every recorded cell,
including explicit blanks. Reflection recovers the actual raw label
from the original launch and the selected commands. Different raw
labels can share the appended indexed stop state.

Load `tm-assemble.elf` after `tm-assembly.elf`, then
`tm-assemble-correct.elf` after the indexed determinism and
transition witness files. The checked two-tape example uses a
nonzero blank, shifts one head and leaves the other in place, and
jumps to a missing address. Both runs stop in two ticks and preserve
the recorded blank and exact final tape contents.
