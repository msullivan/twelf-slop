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

## Semantic classification

[The certificates](../computability/pr-totality-certificates.elf)
describe evaluation, totality, witnessed gaps, and refutations of
pointwise totality. A gap names an input and refutes all its
evaluations. A refutation of pointwise totality consumes a
proposed family of terminating evaluations and gives an empty
type. Each derived gap and totality certificate has a checked
interpretation.

[Classification of the reduction images](../computability/pr-totality-classify.elf)
proves these directions at every fixed numeral:

| Specialized program | From a terminating diagonal application | From a refutation of diagonal halting |
| --- | --- | --- |
| Gate | Totality | A concrete gap at zero |
| Bounded witness scan | A concrete gap at a witness-dependent fuel value | Totality |

Each positive diagonal-halting direction reflects back. Gate
totality gives a terminating diagonal application by evaluating
the gate at zero. A concrete bounded-program gap also gives a
terminating diagonal application, since the scan there must
have found an accepted witness. The other two reflection results
produce refutations of diagonal halting. Gate gaps and bounded
totality each contradict any proposed diagonal evaluation.

[The negative-halting proof](../computability/pr-totality-negative.elf)
checks disjointness of diagonal halting from both proposed
preimage recognizers. It can use partiality soundness in either
form: an explicit gap, or a refutation of pointwise totality.
It constructs negative-halting evidence at a fixed-point code
using only that disjointness. A proposed positive evaluation
itself supplies the witness needed to run the dovetail and
obtain the contradiction.

Load `pr-totality-certificates.elf`, `pr-totality-negative.elf`,
and `pr-totality-classify.elf` after
`pr-totality-reduction.elf`, in the listed order.

## Nonrecognizability

[The final theorems](../computability/pr-totality-unrecognizable.elf)
first rule out a recognizer that is disjoint from positive
diagonal halting and complete for the checked negative-halting
certificates. The fixed-point argument supplies a refutation
before invoking completeness. It works without an assumed
dichotomy between termination and nontermination.

For unary totality, soundness of a proposed recognizer means
that accepting a valid code gives a terminating computation at
every input of its program. Completeness requires acceptance
when a checked totality certificate is supplied. The bounded
reduction contradicts the coexistence of these obligations.

For the complement, soundness can yield a specific counterexample
or refute pointwise totality. Completeness requires acceptance
of every valid code with a concrete gap certificate. The gate
reduction contradicts even these obligations, so the result
applies both to recognition of witnessed gaps and to recognition
of refutations of totality.

Load `pr-totality-unrecognizable.elf` after
`pr-totality-classify.elf`. All checked judgments use the
empty LF context.
