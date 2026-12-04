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

## A central subgroup of order p

`rge-exact-order` scans the powers of a bounded group element up
to the group size. Its first return certificate includes every
smaller non-return and a duplicate-free power window.
`rge-order-divides` partitions the group into translates of that
window and counts their common size, proving that the exact element
order divides the group order.

`rgs-central-subgroup-order-p` applies this to the nonidentity
central point. Its exact order is \(p^j\) for some \(j>0\). The proof
raises the point to \(p^{j-1}\), proves that this new point is
nonidentity and has exact order \(p\), and returns its full window.
The subgroup interface gives identity membership, closed multiplication
and inverses, and a centrality witness for every listed member. These
proofs use the runtime algebra alone, including when it came from a
quotient.
[Exact order](../math/runtime-group-order.elf) ·
[Cyclic cardinality](../math/runtime-group-order-divides.elf) ·
[Central subgroup](../math/runtime-group-central-subgroup.elf)

## Successive central quotients

`rgt-tower-build` works directly on an arbitrary runtime group
algebra of order \(p^e\). It constructs \(e\) successive quotients
by central subgroups of order \(p\) and ends at a one-element
algebra. Each step records its central subgroup, complete coset
catalog, exact index equation, and a fully checked quotient algebra
that the recursion uses for the next step.

Multiplication is independent of the chosen parent representatives.
The quotient group laws follow by projection from the parent laws,
and the same bounded table reifier serves both static and runtime
catalogs. The checked kernel interface proves that a parent element
projects to the identity exactly when it belongs to the listed
central subgroup.

The focused query first exports the order-two central quotient of
\(C_4\), then runs the runtime recursion on that output and obtains
a one-element algebra. Twelf checks the full tower by totality over
the prime-power exponent.
[Runtime quotient laws](../math/runtime-group-cyclic-quotient-laws.elf) ·
[Kernel](../math/runtime-group-cyclic-kernel.elf) ·
[Quotient tower](../math/runtime-p-group-series.elf) ·
[Focused quotient query](../math/runtime-p-group-series-examples.elf)
