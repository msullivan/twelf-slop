# Direct single-tape compilation to lambda calculus

The [indexed lambda compiler](indexed-tm-lambda.md) translates a sized
single-tape machine to a pure call-by-value lambda program. It encodes
the full table, takes a lambda encoding of the initial configuration,
and returns a lambda encoding of the exact final configuration if the
machine halts. Both directions of the simulation are checked.

## Composition through lambda into partial recursion

Load `tm-lambda-direct-denote.elf` after `indexed-tm-lambda.elf` and
`lambda-first-order.elf`. For any indexed single-tape compilation
witness and encoded configuration, `tl-db-application` constructs a
closed de Bruijn term and a denotation witness for their application.
The proof follows the evaluator's binders and recursively reifies
table rows, finite symbols, and tape stacks.

Load `tm-lambda-direct-pr.elf` after the denotation file,
`indexed-tm-lambda-run.elf`, and `lambda-to-pr.elf`. The total relation
`tl-pr-input-build` computes the initial interpreter code from a table
and configuration. For that code, `tl-pr-preserve` turns any source
halt into a partial-recursive evaluation, and `tl-pr-reflect` recovers
the source halt from any terminating partial-recursive evaluation.
The returned natural codes a closure whose quote is the exact
structured encoding of the final Turing configuration.

The [staged compiler](pr-staged-to-lambda.md) uses these same indexed
compilation and denotation judgments for its ternary-machine output.
