# The unary totality index set

[Diagonal halting has no complementary recognizer](../computability/pr-halting-co-undefined.elf)
under constructive disjointness and exhaustiveness. The latter
supplies, at every numeral, a terminating evaluation of diagonal
halting or of the proposed complement recognizer. Their checked
dovetail program would then decide both sides. A fixed point for
its anti-classifier contradicts either answer at the fixed
program's own code.

[Recognizer preimages](../computability/pr-recognizer-preimage.elf)
are given by strict composition with a primitive-recursive
reducer. The proof extracts the reducer value and recognition
of the image from every terminating computation of the composed
program. It also builds such a computation from those two
derivations. The reducer is total on all numeric inputs.

Load `pr-halting-co-undefined.elf` and
`pr-recognizer-preimage.elf` after
`pr-halting-diagonal-complete.elf`.

## Primitive-recursive code transformers

[The reduction code](../computability/pr-totality-reduction.elf)
uses numeric specialization to fix the first input of a binary
body and return a valid unary code. The transformer is
primitive-recursive for every binary body.

The gate first evaluates diagonal halting at its fixed index
and then returns zero. Its remaining argument is ignored.
The bounded program treats its remaining argument as fuel for
a scan of the primitive-recursive witness test for diagonal
halting. It returns zero when the scan returns zero. A positive
scan exposes an accepted witness and rules out every terminating
evaluation of the bounded program at that fuel value.

Load `pr-totality-reduction.elf` after
`pr-recognizer-preimage.elf`.
