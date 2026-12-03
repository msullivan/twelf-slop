# Numeric argument reindexing

The primitive-recursive compiler `pr-code-reindex` accepts
a raw program code and a packed list of numerical argument
positions. It builds a composition whose projection list
uses exactly those positions in the supplied order. Positions
may repeat. The source program's arity is the length of the
index list, and the minimum ambient arity is one greater
than its highest index, or zero for an empty list.
[Layout semantics](../computability/pr-code-reindex-layout.elf),
[Numeric compiler](../computability/pr-code-reindex-numeric.elf)

Source evaluations on the gathered values replay as
evaluations of the compiled program on the ambient arguments.
Actual compiled evaluations expose the precise gathered
arguments and source run at the same output.
[Execution semantics](../computability/pr-code-reindex-semantics.elf)

The result's arity class is the entire lower range starting
at that ambient minimum when the original code is valid at
the index-list length. Otherwise the result has no admissible
arity. Successful guarded universal execution recovers the
valid source, the exact values gathered in index order, and
the source run at the observed output.
[Arity classification](../computability/pr-code-reindex-arity.elf),
[Execution correspondence](../computability/pr-code-reindex-universal.elf)

Two consecutive selections fuse by selecting the first
index list from the second index list. From any evaluation
of the twice-reindexed program, Twelf constructs a fused
index list, an actual numeric compilation of the original
code with that list, and an evaluation at the same result.
[Compiler fusion](../computability/pr-code-reindex-fusion.elf)

The fused index list is computed by an actual
primitive-recursive gather on the two packed index lists.
Every guarded run of the twice-compiled code gives a
guarded run of the fused code. Conversely, when both
original layouts are in scope, every guarded fused run
gives a run of the twice-compiled code at the same output.
[Numeric gather](../computability/pr-code-gather-numeric.elf),
[Fused universal execution](../computability/pr-code-reindex-fusion-numeric.elf)
