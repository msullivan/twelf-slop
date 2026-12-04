# Partial-recursive round trip through Turing machines and lambda calculus

The staged compiler lowers a partial-recursive function to structured
register code, then to an indexed stack table and a multitape table.
Register lowering uses three stacks, while the stack-to-tape compiler
works for every finite arity. The multitape compiler emits a ternary
single-tape table. The direct tape-to-lambda compiler then represents
that table as a call-by-value lambda program. [Staged tape compiler](register-multitape.md) · [Direct lambda compiler](tm-lambda-direct.md)

Load [pr-staged-to-lambda.elf](../computability/pr-staged-to-lambda.elf)
after `register-mt-to-turing.elf` and `tm-lambda-direct-pr.elf`.
The latter supplies total construction of a lambda encoding witness for
the initial tape configuration. The following judgments are total in
closed worlds.

| Judgment | Inputs | Outputs |
| --- | --- | --- |
| `sl-compile` | Partial-recursive function | Lambda program |
| `sl-encode` | Compiler derivation, initial stack store | Input witness pairing the native tape and lambda encodings |
| `sl-preserve` | Compiler, source evaluation, packed bank, input witness | Result register, final encoding, lambda evaluation |
| `sl-reflect` | Compiler, packed bank, input witness, lambda evaluation | Source evaluation, result register, final encoding |

The final encoding `sl-output` relates the lambda value to the exact
halting tape configuration and result store. Both directions allow
arbitrary stack tails and preserve them.

Load [pr-staged-roundtrip.elf](../computability/pr-staged-roundtrip.elf)
next. It builds a closed de Bruijn term for the application of the
compiled lambda program to its encoded input. The existing
`db-pr-runner db-pr-tick` evaluates that application from its initial
numeric state. The initial numeric code is built from the compiler
derivation and input store in LF. The runner's result is a code for a
closure. The final witness `sr-output` shows that the closure quotes
to the exact lambda encoding of the final tape configuration and
result store.

| Closed-world total judgment | Inputs | Outputs |
| --- | --- | --- |
| `sr-encode` | Compiler, initial stack store | Initial numeric code and its input witness |
| `sr-encode-args` | Compiler, input tuple, three stack tails | Packed bank, initial numeric code, input witness |
| `sr-preserve` | Compiler, source evaluation, packed bank, input witness | Original numeric result's register, runner result and evaluation, final encoding |
| `sr-reflect` | Compiler, packed bank, input witness, runner evaluation | Original source evaluation, numeric result's register, final encoding |

These directions establish agreement in termination and in the original
numeric result. In the reflected direction the numeric result is
recovered in the register representation inside the encoded closure.
