# Mapping packed numeric values

The generic primitive-recursive map takes a packed numeric
value list and a scalar environment. It applies its fixed
primitive-recursive element action to each value with that
environment and returns the packed output in the same order.
The input and output have the same length. Every actual
object evaluation recovers both exact value encodings and
the corresponding element evaluations.
[Numeric map and correctness](../computability/pr-code-value-map.elf)

Two successive maps using the same environment have the
same object evaluation as a single map whose element action
composes the original two. Every actual fused run also
recovers both individual numeric runs and their exact
intermediate list.
[Map fusion](../computability/pr-code-value-map-fusion.elf)
