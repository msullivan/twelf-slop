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
