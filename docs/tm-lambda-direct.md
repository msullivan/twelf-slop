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
