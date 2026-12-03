# Canonical administrative choices

A forced-zero instruction uses a moving tick in the zero arm
and a stop in the one arm at the same positive address. A
successful literal replay ending at the reserved accepting state
must choose zero there. The reflection theorem returns the
actual remaining replay from the moving successor and records
the consumed zero bit. Forward extension adds precisely that bit.

The masked ternary dispatcher preserves its original zero-arm
code and uses explicit stops in the parallel right-arm rows.
A route dispatches on the scanned symbol and bounces back to
the original cell, with at most exterior blank padding. Both
moves consume zero on every accepting replay.

The masked delay builds a chain of such dispatch blocks routed
to common successor addresses. A delay of K pairs takes exactly
2K administrative moves. Every accepting replay through it
has 2K prescribed zero bits and a continuation from the padded
exit. The forward theorem prepends that same literal prefix.
[Forced choices, dispatch and delay](../computability/finite-branch-tm-forced-choice.elf)

A deliberate selector skip consumes one to choose the next option,
then zero for the administrative return. The verified menu compiler
places its zero-arm action at the original selected occurrence.
Forward execution prepends one-zero per skipped occurrence and a
final zero for the selected action. Reverse reflection recovers the
original occurrence, its action execution, and the actual replay
continuation. Exhausting the guarded menu gives rejection. The
prefix theorem distinguishes positions even if their actions agree.
[Masked selector and occurrence uniqueness](../computability/finite-branch-tm-forced-selector.elf)

After a selected action's transfer to its private region, the
bounce reads zero and restores the scanned cell. The remaining
delay uses paired zero dispatches. A route with K delay pairs
therefore forces exactly 1 + 2K zero choices before reaching the
translated action, with its actual native action and stop rows
exposed for the next replay step.
[Masked private option](../computability/finite-branch-tm-forced-option.elf)

At the accepting state, the zero arm stops immediately. The one
arm instead moves to a positive rejecting state whose two arms
stop. Every exact accepting replay at the terminal state thus has
the singleton zero word. The concrete table builder reserves the
original four-row header span and verifies the explicit stops.
[Masked accepting terminal](../computability/finite-branch-tm-forced-terminal.elf)

The full masked layout builds one fixed two-arm native controller
for a supplied source table and uniform menu width. It reuses the
original address plan for dispatchers, selectors, delays, and
translated actions. The native right arm supplies stops in the
administrative blocks and the explicit guard at the accepting
terminal.
[Full masked layout](../computability/finite-branch-tm-masked-layout.elf)

For every source row and scanned symbol, the placement theorem
recovers both linked dispatcher cursors and the corresponding
guarded translated menu from that fixed native table. Peeling
paired regions preserves each source slot's physical address.
[Dispatcher and menu placement](../computability/finite-branch-tm-masked-placement.elf)

At a placed dispatcher, every advertised source occurrence has
a native route to its translated action. The route preserves the
tape up to exterior padding. Its literal prefix consists of two
dispatcher zeros, one-zero per skipped occurrence, a zero transfer,
and the private zero prefix. A fixed occurrence, private count, and
suffix determine the private-route word uniquely. Conversely, an
exact accepting replay entering the dispatcher yields the selected
source occurrence and the exact suffix at its translated action.
[Chosen-route replay](../computability/finite-branch-tm-masked-selection.elf)
[Dispatcher and occurrence reflection](../computability/finite-branch-tm-masked-reflect.elf)

A translated accepting stop performs two preserving zero-only
moves and then stops on a third zero. This covers both present
accepting rows and the shared missing-row entry. The checked
whole-path forward theorem extends the terminal replay by
each source move's dispatcher, selector, private route, and
translated action, preserving the source final tape up to
exterior blank padding.
[Canonical finish](../computability/finite-branch-tm-masked-finish.elf)
[Whole-path forward replay](../computability/finite-branch-tm-masked-forward.elf)

Conversely, every exact literal accepting replay of the fixed
masked controller reconstructs a full original accepting occurrence
path. Reflection factors each dispatcher/menu visit, rejects
positive stopping rows, and recursively reconstructs a moving
action's source successor using a strictly shorter literal-word
budget.
[Whole-path reflection](../computability/finite-branch-tm-masked-back.elf)

The literal block grammar gives a local roundtrip at fixed width.
An occurrence and a suffix determine one word, and two blocks
for the same word recover the same occurrence and suffix. The
private delay pair count is determined by the occurrence's position
and the global width.
[Local literal block uniqueness](../computability/finite-branch-tm-masked-word.elf)

Both whole-path proofs now retain the same literal grammar,
indexed by the exact occurrence path. The functional law proves
that encoding a path fixes its entire native word. The inverse law
proves that an accepting native word at a fixed source configuration
and width fixes the entire occurrence path, including its stopping
occurrence and exact native actions in the source proof.

A present block consumes exactly 2D+3 bits at width D. For a
source path with N moving steps, the entire raw word including
the native stop bit has length at most (N+1)(2D+3)+2.
[Whole-path grammar](../computability/finite-branch-tm-masked-path.elf)
[Whole-path inverse laws](../computability/finite-branch-tm-masked-inverses.elf)
[Literal clock](../computability/finite-branch-tm-masked-budget.elf)

For a source move cap K, the accepting occurrence paths correspond
one-to-one to canonical accepted certificates of exact width
(K+1)(2D+3)+3. The encoding retains the final native stop choice,
then appends the one delimiter and unique zero fill. Decoding
returns a source path whose moving count is at most K. The lower
bound N(2D+3)+3 on raw replay length enforces that same cap.
Both inverse laws are checked at the exact certificate width.
[Fixed-width certificate correspondence](../computability/finite-branch-tm-masked-certificate.elf)

The canonical delimiter and zero fill are enforced by the linked
single-tape verifier used by Cook–Levin. The native decoder
erases the rightmost one and its trailing zeros, rejects an
all-zero guess, and runs the deterministic replay on the exact
remaining branch word. The checked forward and reverse results
retain the supplied encoded stack and use the existing polynomial
for the linked verifier's moving clock.
[Exact native normalization](../computability/cook-levin-certificate-exact-native.elf)
[Canonical native verifier](../computability/binary-nondeterministic-canonical-native.elf)

The designated-exit verifier halts within its polynomial on every
exact-length binary guess. In the all-zero case, the proof counts
the sweep and the erase pass up to the rejecting separator. The
Cook–Levin compiler preserves the exact certificate and the moving
clock for accepting runs. It converts other stops to a looping
sink, as required by the halting tableau interface.
[Runtime on all exact guesses](../computability/binary-nondeterministic-canonical-runtime.elf)
[Cook–Levin halting verifier](../computability/binary-nondeterministic-canonical-cook.elf)
