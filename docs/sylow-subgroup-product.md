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

[Cardinality](../templates/sylow-product-cardinality.gelf) computes
the actual intersection with exact membership in both directions.
The action of P and PH on the mask for H gives the same orbit.
Every actor in PH can be written as a P element followed by an H
element, which fixes the mask. The stabilizer in P is the
intersection and the stabilizer in PH is H. The two checked
orbit–stabilizer equations yield `|PH| · |P ∩ H| = |P| · |H|`.

The public judgment `sp-normalized-product` computes the product
subgroup, exact product and intersection enumerations, and both
multiplication witnesses at the common size. Load the generated
[C4 instance](../instances/sylow-subgroup-product.elf.in) after
the Sylow containment signature.

[Maximal p-subgroups](../templates/sylow-product-maximal.gelf)
derives that PH has prime-power order if both input subgroups do.
If H has full Sylow order, containment bounds the order of PH by
that of H. Since H embeds into PH, their elements coincide. The
checked theorem `sp-normalized-sylow-include` therefore embeds P
into H itself. If P also has full Sylow order,
`sp-normalized-sylow-equal` produces both literal inclusions.

The C4 queries check that the order-two subgroup multiplied by
itself has order two and intersection order two. A second query
uses that subgroup as P and all of C4 as a full Sylow H, then
constructs the normalized inclusion.
