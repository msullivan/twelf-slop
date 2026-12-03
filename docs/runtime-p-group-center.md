# The center of a runtime finite p-group

`rgo-nontrivial-center` takes any runtime group algebra of
order \(p^{e+1}\), with \(p\) prime. It computes a central ordinal
different from the identity. The certificate links the conjugacy job
to the supplied algebra and supplies a fixed-conjugation proof for
every bounded actor.

The runtime conjugation operation uses the multiplication and
inverse tables. Natural labels connect bounded ordinals to a checked
finite partition into conjugacy classes. `rgo-orbit-stabilizer` proves
the exact product of each class length and its stabilizer count.
Left translation preserves the sizes of all the nonempty fibers
over that class, and the equality matrix counts the actions both
by actor and by image.

The center proof removes the identity singleton. It partitions the
remaining elements and scans their classes. A singleton supplies a
central element, and a larger class has size divisible by \(p\).
If all remaining classes were larger, the prime would divide both
the full group order and that order minus one, a contradiction.

The checked example invokes the runtime algorithm on the algebra
exported for \(C_4/\{0,2\}\) and finds its nonidentity ordinal.
[Exact orbit–stabilizer](../math/runtime-group-orbit-cardinality.elf) ·
[Center theorem](../math/runtime-group-center-exists.elf) ·
[Exported quotient example](../math/runtime-group-center-examples.elf)
