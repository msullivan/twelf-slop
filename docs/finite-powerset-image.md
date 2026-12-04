# Direct images and preimages of finite sets

`math/finite-powerset-image.elf` represents a function from one
finite indexed universe to another by a vector of bounded target
indices. Source and target widths may differ. Repeated outputs are
allowed, and the definition covers empty source and target universes.

`fi-map-image-build` computes a set's direct image by collecting
the target singleton of each selected source element. The union
collapses repeated outputs. `fi-map-preimage-build` computes the
preimage by reading the target membership bit for each source
position.

`fi-map-adj-to-source` and `fi-map-adj-to-target` prove the
adjunction in both directions. The direct image of (A) is contained
in (B) exactly when (A) is contained in the preimage of (B).
The same signature checks the unit, counit, monotonicity of both
maps, direct-image preservation of binary union, and preimage
preservation of binary intersection with exact bit-vector equality.

Load after `math/finite-powerset-lattice.elf`. A small query checks
that two selected source elements mapped to one target give a
singleton image.

Load `math/finite-powerset-image-membership.elf` next for pointwise
correctness. A lookup in a preimage returns exactly the bit at the
corresponding target index, and this lookup correspondence works in
both directions. For the image, a target is selected exactly when
some selected source maps to it. The reverse theorem returns a
bounded source index with proofs of membership and of its map value.

Load `math/finite-powerset-map-compose.elf` after the membership
signature to compute composite finite maps. A composite lookup
factors through the intermediate index, and successive lookups
recover the same composite value. The corresponding direct images
and reverse-order preimages compose with exact bit-vector equality.

`math/finite-powerset-map-forall.elf` adds the universal image.
This is the right adjoint to preimage, so the three operations
form the successive adjunctions direct image, preimage, and
universal image. Universal image selects exactly those targets
whose entire source fiber is selected, including empty fibers.
Its negative membership theorem returns a bounded unselected
source index in that fiber, and the converse checks that any
such source excludes the target. The file also checks that
preimages commute with complement.

Load this signature after
`math/finite-powerset-implication.elf`.
