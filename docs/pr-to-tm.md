# Partial-recursive functions on Turing machines

[pr-to-tm.elf](../computability/pr-to-tm.elf) compiles zero, successor,
and every projection into the concrete finite transition tables of the
[Turing-machine model](../computability/turing.elf). Its source is the
arity-indexed [partial-recursive language](../computability/partial-recursive.elf).

The input tape encodes each natural number as that many ones followed
by a blank. The runs are concatenated in tuple order. The machine starts
at the left edge of the word with an empty left stack. A nullary input
starts on an implicit blank. The output decoder reads the unary run
beginning at the final head and ignores the rest of the tape.

Zero moves left into the blank region. Successor prepends one cell to
the input run. The first projection halts immediately. Each additional
projection level appends one transition row to the table. It scans through
ones and enters the previous projection's initial state just after
crossing the next blank. The table starts at its last row and each
completed scan decreases the state number.

`prtm-compile` constructs a table and entry state for each supported
source function. `prtm-correct` consumes an encoded input and a source
evaluation derivation. It produces an actual `tm-halts` derivation and
a unary output witness for the source result. Both claims are checked
in the empty Twelf world. The projection proof separately establishes
that adding a state preserves runs that only use existing rows.

Load `math/nat.elf`, `computability/turing.elf`,
`computability/partial-recursive.elf`, and `computability/pr-to-tm.elf`
in that order. Composition, primitive recursion, and minimization
remain outside this compiler.
