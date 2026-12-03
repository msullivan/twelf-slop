# Finite partitions and Lagrange's theorem

[Stable finite filtering](../math/finite-partition.elf) takes a
finite class enumeration and an input list of natural element
identifiers. Each occurrence appears in exactly one output, with
its original order preserved within the selected or remaining
list. Every selected element belongs to the class, and every
remaining element is absent from it. The two output lengths add
to the input length. Each output inherits absence and
duplicate-freeness from its input.

If an entire duplicate-free class is contained in a duplicate-free
input, the selected output has exactly the class's cardinality.
The proof constructs inclusions in both directions. The independent
lemma `finite-embed-size` bounds a duplicate-free list's length
by the length of any list into which it embeds. It removes the
target occurrence of each source element in turn and preserves
the embedding of the remaining source elements.

Load `math/finite-partition.elf` after `math/wilson-pairing.elf`.
The latter supplies finite lists, decidable membership and deletion.
