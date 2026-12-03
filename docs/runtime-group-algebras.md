# Runtime finite group algebras

An `rga-group N` is a finite group on the bounded ordinals
`bc-index N`. Its certificate stores a square product table, an
identity position, an inverse vector, and exhaustive witnesses for
associativity and both identity and inverse laws. The checked domain
enumeration gives access to the witnesses at every ordinal. A
consumer can multiply with `rga-group-multiply` or inspect the
tables with `rga-group-data`.
[Runtime group signature](../math/runtime-group-algebra.elf)

`rgq-algebra-build-${mul}` exports any checked normal quotient to
this algebra interface. Each product and inverse entry retains its
corresponding quotient derivation. The construction verifies the
algebra laws using representative-level proofs and transport along
bounded index equality.
[Quotient table reflection](../templates/group-runtime-algebra-quotient-table.gelf) ·
[Law transport](../templates/group-runtime-algebra-quotient-laws.gelf) ·
[Algebra export](../templates/group-runtime-algebra-quotient.gelf)

`rgp-step-build-${mul}` computes one central-series step for an
enumerated finite group of order \(p^{e+1}\). It constructs a
central subgroup of order \(p\), takes its quotient, exports the
quotient as a runtime algebra, and returns a certificate that its
order is \(p^e\). The \(C_4\) example uses the resulting
two-element algebra to compute the square of the nonidentity
ordinal with the generic runtime multiplication operation.
[Central-series step](../templates/group-runtime-algebra-p-step.gelf) ·
[Checked instance](../instances/group-runtime-algebra.elf.in)
