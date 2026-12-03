# Parameter specialization and Rice's theorem

[Parameter specialization](../computability/pr-specialize.elf) fixes a
leading argument of partial-recursive syntax. For every arity `N`,
function `F` of arity `N+1`, and natural number `X`,
`ps-specialize` constructs a function `G` of arity `N`. It composes
`F` with a constant function returning `X` followed by the tuple of
input projections. The transformation includes the case `N = 0`.

`ps-specialize-forward` and `ps-specialize-back` transform evaluations
at `(X, A)` and `A` in both directions and preserve the result. The
reflection proof uses uniqueness of strict composition's evaluated
argument tuple. These judgments are total in the empty LF world.

Load `computability/pr-specialize.elf` after
`computability/tm-to-pr-code.elf`.

[The numeric transformation](../computability/pr-specialize-code.elf)
uses the syntax codes from `halting-code.elf`. For each arity,
`ps-numeric-build` constructs a binary object-language program. Its
first input is the code for `F` and its second is the value to fix.
It computes the constructor code of the constant by primitive
recursion and packs it with the fixed arity's projection tuple.
`ps-numeric-specialize` constructs the specialized syntax with its
exact code and an evaluation derivation for that code. The generated
binary program uses composition and primitive recursion, with no
minimization in its code transformation. Load the numeric
development after `computability/halting-code.elf` and the
specialization signature.

## Specialization on a finite prefix

[The prefix development](../computability/pr-specialize-prefix.elf)
iterates specialization for any number `M` of leading parameters and
any remaining arity `N`. `ps-prefix-build` takes evidence that the
source arity is `M + N`, a source program, and a tuple of `M` fixed
values. It constructs a program of arity `N`.
`ps-prefix-forward` and `ps-prefix-back` transfer evaluations in
both directions and preserve their result.

`ps-prefix-operator-build` constructs an object-language program of
arity `M + 1` from the addition witness. Its inputs are the source
program code followed by the `M` fixed values as separate arguments.
`ps-prefix-number` proves that it computes the exact code for the
specialized program. This is the finite-prefix s-m-n transformation.
It builds its program by composition of the verified one-parameter
operators, so its code contains no minimization. A query specializes
both inputs of a projection and checks the resulting nullary value.
Load this development after `computability/pr-specialize-code.elf`.

## Rice's theorem for unary programs

[The strict gate](../computability/rice-gate.elf) transforms a unary
program `P`, input `X`, and unary witness program `W` into a unary
program which first evaluates `P(X)`, discards the value, and then
runs `W` on its actual input. The two evaluation lemmas show that
every terminating run has both parts and that the parts suffice to
construct a run. The numeric transformation
`rice-code-gate` operates on program codes and `X` without
evaluating either source program.

[Extensional equality certificates](../computability/rice-property.elf)
provide the two gate cases used in the proof. A gate whose fixed
application terminates agrees with its witness. A gate whose fixed
application cannot terminate agrees with the everywhere-undefined
program. `rice-equivalent-forward` and `rice-equivalent-back` prove
that every certificate transports evaluations in both directions
with the same result. Invariance under all extensional equalities
implies invariance under these certificates.

[The diagonal proof](../computability/rice-undecidable.elf)
checks `rice-no-decider`. It takes a unary partial-recursive candidate
classifier and three hypotheses.

- The classifier computes zero or one at every valid unary code.
- Its result is invariant under the certified extensional equalities.
- At least one coded unary program receives each answer.

The proof evaluates the classifier at the everywhere-undefined
program and chooses a witness of the opposite class. It normalizes
the undefined program's bit to zero. Its diagonal program computes
the code of a gated copy of the witness. At the diagonal's own code,
classifying that gate with a zero bit makes the fixed application
terminate, so the gate equals the witness of the one class.
Classifying it with a one bit makes the fixed application diverge,
so the gate equals the undefined program of the zero class.
Extensional transport in either case yields two different results
of the same classifier application, which uniqueness refutes.

This uses the existing partial-recursive halting diagonal and an
explicit numeric gate compiler. It constructs no universal evaluator,
and the proof does not infer a terminating run from its double
negation. Load `computability/rice-gate.elf` after
`computability/pr-specialize-code.elf`, then load
`computability/rice-property.elf` and
`computability/rice-undecidable.elf` after
`computability/halting-diagonal.elf`.
