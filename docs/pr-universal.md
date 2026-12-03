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
