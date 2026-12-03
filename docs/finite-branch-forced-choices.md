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
