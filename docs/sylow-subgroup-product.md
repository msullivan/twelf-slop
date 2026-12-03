# Products of runtime subgroups

[Product algebra](../templates/sylow-product-algebra.gelf) works
with runtime subgroup lists P and H and a finite normalization
certificate. The certificate records that conjugation by each P
element sends each H element to an H element.

A product-set member carries witnesses `g ∈ P`, `h ∈ H`, and
`g*h = x`. Twelf checks that the identity belongs to this set and
that the set is closed under multiplication and inverse. The key
equation moves an H factor past a P factor using inverse conjugation.
The two products use the same ordered convention as left cosets.

[Enumeration](../templates/sylow-product-enumeration.gelf) evaluates
all ordered pairs and records the exact number of raw product
occurrences. Deduplication yields a list whose members are exactly
the factorizable elements. `sp-product-subgroup` builds the runtime
multiplication and inverse tables for that list when P normalizes H.
