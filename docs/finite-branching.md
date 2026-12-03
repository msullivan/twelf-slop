# Finite-branching Turing machines

The uniform compiler preserves the exact bounded literal language.
For a table with computed menu width bound `D`, set `F=2D+3`.
A source clock `P(n)` corresponds to the native binary clock
`F*P(n)+F+1`.
[Bounded-language theorem](../computability/finite-branch-tm-uniform-bounded.elf)

## Model and literal certificates

A row stores a finite menu of possible native actions for each
scanned symbol. An empty menu has no step. A missing table row has
one stop option, as in the deterministic finite-table convention.

A selector skips one menu entry per one bit and selects the current
entry with zero. It then leaves the remainder of the certificate for
the next step. A successful replay consumes the final selector when
it stops. A literal replay and the corresponding finite-branching
halt share the exact endpoint and number of moving transitions.
[finite-branch-tm-certificates.elf](../computability/finite-branch-tm-certificates.elf)

Every table has a computed bound on its local menu widths. With
maximum certified width `D`, a halt after `m` moves has a selector
word of at most `D(m+1)` bits. If the original moving time is
bounded by `P(n)`, the resulting certificate length is bounded
by the fixed polynomial `D(P(n)+1)`. A bounded replay also carries
the original moving-time bound and recovers the same accepting
computation.
[finite-branch-tm-certificate-bound.elf](../computability/finite-branch-tm-certificate-bound.elf)

The table, configuration, and selector word determine a unique
native step, consumed length, and remaining suffix.
[finite-branch-tm-selector-unique.elf](../computability/finite-branch-tm-selector-unique.elf)

Zipping the two arms of a binary machine gives a finite-menu
machine with at most two options per scanned symbol. Missing rows
in either arm contribute their usual stopping action. The two
models agree on bounded literal acceptance with the same moving-time
polynomial, and both directions preserve the exact endpoint and
moving count.
[finite-branch-tm-binary.elf](../computability/finite-branch-tm-binary.elf)

## Native menu selection and the variable-cost compiler

A local menu can also be compiled to physical rows of the two binary
arms at any supplied address. A zero selects the current action. A
one and the following bounce take two native moves and resume at the
next option, preserving the scanned cell and materializing an exterior
blank only if needed. For each valid menu choice, the checked path
reaches the matching zero-arm action in at most twice the menu width.
Executing that action produces the original stop or the original
successor up to exterior blank padding. Skipping every entry reaches
both arm suffixes at the shared address `base + 2 * width` in exactly
`2 * width` native moves. A zero-arm stop row there gives an explicit
exhaustion halt. In the reverse direction, any halting native run
entering this block either selects a listed action with its actual
execution and remaining run, or exhausts the block with the remaining
run at the paired suffixes. The reflected steps retain the native
count and padding incurred during skips.
[finite-branch-tm-local-compilation.elf](../computability/finite-branch-tm-local-compilation.elf)

A four-row shared dispatcher selects the supplied blank, zero, or one
menu entry from the scanned symbol. Both binary arms agree at its entry
and at each bounce. It reaches the selected address in two moving steps
with the same tape up to exterior blank padding. Any halting run from
the dispatcher factors through that route and has a suffix with exactly
two fewer moving steps.
[finite-branch-tm-dispatch.elf](../computability/finite-branch-tm-dispatch.elf)

The source-state resolver reserves separate native accepting and
rejecting rows, then assigns each present source row a four-row
dispatch slot. Missing source rows map directly to the appropriate
terminal row, matching their default stop semantics. It translates
source moves by resolving their destination and retaining the write
and direction. A selected source stop routes through an accepting or
rejecting preserving bounce according to its source address. Menu
translation preserves width and choice positions in both directions.
[finite-branch-tm-addresses.elf](../computability/finite-branch-tm-addresses.elf)

The controller builder combines shared terminal rows, a fixed
dispatcher prefix, and guarded menu blocks in the two native arms.
The linked placement theorem locates the exact dispatcher and menu
of every present source row and scan symbol. Each menu ends in an
explicit exhaustion stop in both arms, so exhaustion cannot fall
through into the next block.
[finite-branch-tm-controller.elf](../computability/finite-branch-tm-controller.elf)

Forward whole-controller simulation turns an accepting source halt
from any mapped state into an actual binary halt at the reserved
acceptance address. Each logical move dispatches and selects its
menu action, then performs the relabeled physical move. The result
relates the final tapes by exterior blank padding. A source stop at
an absent accepting state halts directly at the accepting row.
[finite-branch-tm-controller-forward.elf](../computability/finite-branch-tm-controller-forward.elf)

Reverse whole-controller simulation excludes both guard exhaustion
and the shared rejecting terminal from accepting runs. It recovers
the original source halt from any native accepting halt at the mapped
start. The recovered source moving count is at most the native moving
count.
[finite-branch-tm-controller-back.elf](../computability/finite-branch-tm-controller-back.elf)

A fixed compiler pairs each source table and choice of start and
accepting states with one native binary table and entry. The resulting
machine accepts exactly the same unbounded literal-word language,
using the same canonical initial tape.
[finite-branch-tm-controller-acceptance.elf](../computability/finite-branch-tm-controller-acceptance.elf)

If every menu has width at most `D`, a source accept after `m`
moving steps compiles to a native acceptance within
`(m+1)(2D+4)` moving steps. The bound includes dispatch, the
selected move, and the final route into acceptance. The bounded
API turns source acceptance within `P(n)` into native acceptance
within `(P(n)+1)(2D+4)`, and native acceptance within any given
polynomial into source acceptance within that same polynomial.
The forward and reverse bounds use the actual moving count on each
side. The uniform compiler gives the exact correspondence at a cutoff.
[finite-branch-tm-controller-clock.elf](../computability/finite-branch-tm-controller-clock.elf)

## Exact-cutoff compiler

The reusable delay compiler builds a chain of shared dispatch
blocks with one common destination per block. For a delay of
`K` pairs, the forward execution takes exactly `2K` moving
ticks. Any native halt from the same entry factors through the
same padded exit and has an exact `2K`-tick prefix, regardless
of the binary choices made during the delay.
[finite-branch-tm-delay.elf](../computability/finite-branch-tm-delay.elf)

A private action route connects a selected preserving right move
to a matching left bounce, `K` exact delay pairs, and a row holding
the actual selected action in both native arms. Its path takes
exactly `2(K+1)` moving steps from selection to the action. Reflection
of any halt after the transfer recovers the same route, arithmetic
count, and actual native continuation at the padded action tape.
[finite-branch-tm-delayed-option.elf](../computability/finite-branch-tm-delayed-option.elf)

A linked uniform menu assigns each option a private route, making
later options spend one fewer delay pair for every additional skip.
For any chosen cap `D` at least the menu width, every valid choice
reaches its original action in exactly `2D` native moving ticks.
Both arms carry that action at the resulting padded tape. Every
accepting halt through the guarded menu reflects to an original
choice with a remaining actual native run and the same exact prefix
cost. Exhausting the selector halts at a positive, rejecting address.
[finite-branch-tm-uniform-menu.elf](../computability/finite-branch-tm-uniform-menu.elf)

The exact-cutoff arithmetic theorem assumes a fixed cost `F`
per source move and a final route costing from `2` through
`F+1` moving ticks. Under those hypotheses, a native budget
`pF+F+1` admits exactly the source runs within `p` moves.
This arithmetic interface is independent of the machine table.
[finite-branch-tm-uniform-clock.elf](../computability/finite-branch-tm-uniform-clock.elf)

The uniform state mapper preserves existing dispatch addresses and
routes default acceptance through a two-step preserving return to
the accepting terminal. Default rejection remains at its stop row.
A present accepting stop takes the shared bounce route, while a
present rejecting stop stays at its private positive action row.
Translation witnesses recover the original menu choices.
[finite-branch-tm-uniform-addresses.elf](../computability/finite-branch-tm-uniform-addresses.elf)

The uniform controller lays out all guarded selectors and their
private action regions using one width bound. It links the shared
terminal and dispatcher prefix to the exact native menu in each arm.
The placement theorem recovers the corresponding dispatch and menu
cursors for every present original lookup.
[finite-branch-tm-uniform-layout.elf](../computability/finite-branch-tm-uniform-layout.elf)

The terminal route is shared by present accepting actions and
default acceptance. From its preserving right transfer, both arms
must bounce back to the reserved accepting stop. The checked
forward run and reflection from any native halt give exactly two
moving ticks from the transfer entry. Both reserved terminal rows
themselves stop without moving.
[finite-branch-tm-uniform-terminal.elf](../computability/finite-branch-tm-uniform-terminal.elf)

The uniform controller's forward simulation constructs a native
accepting run from each accepting source run. A source move costs
exactly `F = 2D+3` native moving steps. Its final source stop costs
`F+1` at a present row or `2` at an absent accepting row. The
native witness also retains the final tape relation.
[finite-branch-tm-uniform-forward.elf](../computability/finite-branch-tm-uniform-forward.elf)

The uniform reflection theorem recovers an actual original
accepting computation from every accepting run of the fixed native
controller. It relates the original move count to the observed native
count exactly, including either form of terminal route, and excludes
both rejecting stops and exhaustion.
[finite-branch-tm-uniform-back.elf](../computability/finite-branch-tm-uniform-back.elf)

The bounded-language theorem builds one fixed binary native table
and entry for the given finite-menu machine. For every literal word
and source polynomial `P`, source acceptance within `P(n)` holds
exactly when the compiled machine accepts within `F*P(n)+F+1`,
where `F=2D+3` for its computed width bound `D`. The two
checked directions use the same canonical literal input tape.
[finite-branch-tm-uniform-bounded.elf](../computability/finite-branch-tm-uniform-bounded.elf)

## Fixed native reduction to satisfiability

For a fixed finite-menu table, source start, accepting state, and
polynomial cutoff, the Cook–Levin compiler produces one ordinary
single-tape reduction and a polynomial running-time bound. Its actual
halt on a literal binary input leaves a packed CNF on the tape. The
emitted word is satisfiable exactly when the original machine accepts
the input within its original cutoff. The final witness exposes the
native input tape, output tape, halt, and evaluated clock.
[finite-branch-tm-sat.elf](../computability/finite-branch-tm-sat.elf)
