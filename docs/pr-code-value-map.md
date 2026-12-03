# Mapping packed numeric values

The generic primitive-recursive map takes a packed numeric
value list and a scalar environment. It applies its fixed
primitive-recursive element action to each value with that
environment and returns the packed output in the same order.
The input and output have the same length. Every actual
object evaluation recovers both exact value encodings and
the corresponding element evaluations.
[Numeric map and correctness](../computability/pr-code-value-map.elf)
