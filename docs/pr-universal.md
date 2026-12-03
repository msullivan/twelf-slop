# Numeric interpretation and the diagonal fixed point

[Program encoding](../computability/halting-code.elf) packs the syntax of
arity-indexed partial-recursive functions into naturals.
[Numeric specialization](../computability/pr-specialize-code.elf) computes
an encoding of a program whose first argument has been fixed.

## Checked diagonal construction

[The fixed-point construction](../computability/pr-fixed-point.elf) takes a
binary partial-recursive program \(U\) and a unary transformer \(T\). It builds
a unary program \(F\) and its code \(e\). The builder is total in the empty LF
context. Whenever \(T(e)\) evaluates to \(c\), the checked forward and back
theorems translate derivations between \(F(x)=r\) and \(U(c,x)=r\), for every
input \(x\) and result \(r\).

The binary program used in the construction evaluates
\(H(n,x)=U(T(s(n,n)),x)\), where \(s\) is numeric specialization at unary
arity. Specializing \(H\) at its own code gives \(F\), so the value of the
self-specialization inside \(H\) is the code of \(F\). The back theorem uses
determinism to align both numeric computations in an arbitrary derivation.

For the extensional recursion theorem, \(U\) must implement the intended
interpreter for valid unary codes, and \(T\) must map such codes to valid unary
codes. If \(c\) encodes \(G\) and interpreter evaluation at \(c\) agrees in both
directions with evaluation of \(G\), the checked construction gives
extensionally equal programs \(F\) and \(G\). The construction alone supplies
neither a numeric interpreter nor its correctness theorem.

Load `computability/pr-fixed-point.elf` after `computability/rice-gate.elf`.

## Reading positive pair codes

[The pair reader](../computability/pr-universal-pair.elf) decomposes every
positive natural into an exponent and an odd factor of the form (2y+1).
Its output is a proof of the existing prime-power pair relation. The reader
checks parity, returns (y) immediately for an odd number, and recursively
reads the positive half of an even number. A weak order proof bounds each
recursive call by one less unit of fuel. The totality theorem takes the
predecessor of the positive input, with no LF context assumptions.

Load `computability/pr-universal-pair.elf` after
`computability/tm-to-pr-injective.elf`.

## Arity-indexed syntax and evaluation

[Encoding injectivity](../computability/pr-universal-injective.elf) proves
that two programs of a fixed input arity with the same numeral are the
same syntax. It also proves that equal tuple codes with the same input
arity determine equal tuples, including their widths. That width
recovers the input arity of the outer function in a composition.

[The Twelf decoder](../computability/pr-universal-decode.elf) takes an
arity and a numeral. A successful call produces a well-scoped program
and a certificate that this program has the supplied code. The decoder
reads the tuple before the outer function when it sees a composition tag.
The decoder has mode checks and a concrete query. Its specification
does not include a total rejection procedure for malformed codes.

[Evaluation indexed by code](../computability/pr-universal-eval.elf)
holds when an encoding and an evaluation derivation exist. The checked
forward and back metatheorems connect this relation to evaluation of
any program encoded by that numeral at the arity of the given argument
tuple. They also give determinism. A separate executable Twelf query
decodes and runs the code for unary successor. These results live in LF
and do not yet supply a single object-language partial-recursive evaluator.

After `pr-universal-pair.elf`, load `pr-universal-injective.elf`,
`pr-universal-decode.elf`, and `pr-universal-eval.elf` in that order.
