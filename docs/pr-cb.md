# Effective Schröder–Bernstein for size-increasing numeric injections

The input functions are unary primitive-recursive programs.
Each evaluation strictly increases its numeric input, and
injectivity is supplied as a certificate on actual evaluations.

A primitive-recursive predecessor search for an image (y)
tests all candidates below (y). It returns zero if there is
no preimage and (x+1) for an actual preimage (x). Under
injectivity, an actual evaluation at (x) is enough to recover
exactly (x+1) from its image. The bounded minimum proof
identifies the candidate it stores rather than merely showing
that some candidate passed.
[Bounded predecessor search](../computability/pr-cb-predecessor.elf)

An object-language tick follows the certified smaller predecessor
on the opposite side or stays at a root. Starting at an index
(x), (x+1) iterations suffice to reach a root. Injectivity
makes the root side independent of the choice of proof
certificate. [Numeric tick](../computability/pr-cb-tick.elf),
[bounded iteration](../computability/pr-cb-origin.elf),
[root uniqueness](../computability/pr-cb-origin-unique.elf)

The forward map uses the first injection on chains rooted on
the left and the inverse of the second injection on chains
rooted on the right. The backward map is symmetric. Both are
total primitive-recursive object programs and each undoes every
actual evaluation of the other. [Generated maps](../computability/pr-cb-bijection.elf),
[inverse laws](../computability/pr-cb-inverse-laws.elf)

When the two injections also reduce two unary recognizable
predicates to each other, the generated bijection preserves
acceptance in both directions at each actual numerical image.
[Recognition transport](../computability/pr-cb-recognizable.elf)

The numeric padding operator returns a code strictly larger
than its stored tag for every natural-number source input.
The padding operator is jointly injective in its two numeric
arguments. For valid unary program codes, the lower bound also follows
directly from the padded syntax certificate. Both proofs use
the strict coordinate bounds for the numeric pair encoding.
[Padding growth](../computability/pr-cb-padding-growth.elf)

Any primitive-recursive numeric map becomes strictly growing
and injective when its output is padded with the original
numerical input. If the original output is a valid unary code,
the padded code computes the same partial function. [Padded maps](../computability/pr-cb-padded-map.elf)

For two extensional unary recognizers, suppose primitive-recursive
many-one reductions exist in both directions and always produce
valid unary codes. Padding the reductions makes them suitable
for the checked bijection construction. The resulting forward and
inverse programs are primitive recursive, and the forward program
preserves recognition in both directions. The extensionality
certificates transport recognition between the original and padded
codes, which describe the same program behavior.
[Bijection from padded maps](../computability/pr-cb-padded-injections.elf),
[recognition in both directions](../computability/pr-cb-padded-recognition.elf)

In particular, the nonempty-domain recognizer is complete
under primitive-recursive one-one reductions. Given any
unary recognizer, the generated reduction always returns
a valid unary code strictly above the source input, and
recognition agrees in both directions.
[Nonempty-domain completeness](../computability/pr-domain-nonempty-injective.elf)

The checked successor example uses successor as both source
injections. The generated forward and inverse programs both
exchange every even numeral with the following odd numeral.
[Successor example](../computability/pr-cb-successor-example.elf)

Validity of a padded unary code implies validity of its
source code. Thus, a reduction into an extensional recognizer
can also use the isomorphism theorem when every accepted
index is valid, even if the reduction produces invalid codes
on other inputs.
[Validity reflection](../computability/pr-cb-padding-validity.elf),
[recognition transport at valid indices](../computability/pr-cb-valid-recognizer.elf)

Numeric padding has an exact effect on arity. A valid
unary source code becomes valid at every positive arity.
A source number rejected at unary arity produces a code
with no admissible arity. Validity of the padded code at
any arity therefore implies validity of its unary source.
[Arity classification of padding](../computability/pr-cb-padding-arity.elf)
At extra arities, the padded code has the unary source's
behavior on its first input. The remaining argument values
are unrestricted. Forward execution replays an accepted
unary run on any nonempty packed argument list. Backward
execution of the checked universal evaluator recovers a valid
unary source code, that first argument, and the source run
at the same output.
[Lifted program semantics](../computability/pr-cb-padding-lift.elf),
[Guarded universal execution](../computability/pr-cb-padding-universal.elf)
