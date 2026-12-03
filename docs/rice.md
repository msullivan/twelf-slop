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
