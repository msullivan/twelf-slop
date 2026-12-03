# Direct single-tape compilation to lambda calculus

The direct compiler translates each finite transition table into a pure
lambda term. It represents the tape by two Scott lists and a scanned
symbol, with the nearest neighbor first on either side. The state uses
a Scott numeral. Symbols and actions use selectors with delayed
branches, so call-by-value evaluates only the selected branch. The
empty stack supplies an implicit blank, while encoded explicit blanks
stay in the list.

The table compiler consumes one row for each successor constructor in
the state. A missing row selects stop. Twelf checks totality of the
data encoders and table compiler, and checks that evaluating the table
selector on any encoded state and symbol yields the encoding of the
source lookup result.

Load `tm-lambda-direct.elf` and `tm-lambda-direct-data.elf` after
`nat.elf`, `turing.elf`, `lambda.elf`, and
`lambda-determinism.elf`.

Then load `tm-lambda-direct-tick.elf` and `tm-lambda-direct-run.elf`.
The tick proof checks both directions of travel, including reads off
either finite edge, and preserves both stacks exactly. A delayed
call-by-value fixed point recurs on the resulting configuration.
`tl-compile` and `tl-input` are total. `tl-preserve` constructs
a terminating evaluation with an encoding of exactly the final Turing
configuration from any source halting run. `tl-reflect` recovers the
finite source run and the exact result encoding from any terminating
target evaluation. The induction measure for reflection is the target
evaluation proof. Determinism identifies the operator and operand
values at each administrative beta step and gives the smaller proof of
the selected branch.

The query simulates a move left into an implicit blank, a write and
move right, and a halt at a missing row. It checks preservation and
translates the resulting lambda evaluation back to a source halt.

## Composition through lambda into partial recursion

Load `tm-lambda-direct-denote.elf` after the direct compiler and
`lambda-first-order.elf`. The relation `tl-db-application` constructs
a closed de Bruijn term and a denotation witness for every compiled
application. Each proof follows the compiler's binders and leaves
subterms representing machine data or table rows to recursive calls.

Load `tm-lambda-direct-pr.elf` after the denotation file and
`lambda-to-pr.elf`. The total relation `tl-pr-input-build` computes
the initial interpreter code from a table and one initial configuration,
using its closed lambda application. For that code, `tl-pr-preserve`
turns any source halt into a partial-recursive evaluation.
`tl-pr-reflect` recovers the source halt from any terminating
partial-recursive evaluation. Each proof relates the returned natural
to a closure whose quote is the exact structured encoding of the final
Turing configuration. The input builder specializes the closed term at
the initial configuration. The partial-recursive runner itself is
the existing unary lambda interpreter.
