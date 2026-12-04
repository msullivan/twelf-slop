# Undecidability for partial recursive programs

The halting problem here asks whether a unary partial recursive program
evaluates on a given natural input. A proposed decider is a binary
partial recursive program. Its first argument is a code for the unary
program and its second is the input. It must terminate on every valid
pair, return a Boolean encoded by zero or one, and return one exactly
when the unary program evaluates.

[halting-code.elf](../computability/halting-code.elf) assigns natural
codes to programs and composition tuples using constructor tags and the
prime-power pairing from the machine encodings. Twelf checks that every
program has a code. The diagonal argument only needs existence of a code
for the program it constructs.

For a proposed decider `D`, [halting-diagonal.elf](../computability/halting-diagonal.elf)
constructs the unary program `P_D(x) = μk. D(x,x)`. The body ignores
the search counter. If the answer is zero, `P_D(x)` terminates at
candidate zero. If the answer is one, every candidate is positive.
Twelf checks that no finite minimization derivation can terminate in
the latter case. The proof rules out its final zero candidate by
determinism of partial recursive evaluation.

[halting-undecidable.elf](../computability/halting-undecidable.elf) uses
the natural code `c` of `P_D` for both arguments of `D`.
`halting-diagonal-mismatch` takes any terminating evaluation of
`D(c,c)` and returns one of three failure witnesses.

- Zero produces a derivation that `P_D(c)` terminates.
- One gives the positive premise from which
  `halting-diagonal-positive` refutes every terminating derivation
  of `P_D(c)`.
- Any other result violates the Boolean output specification.

If evaluation of `D(c,c)` diverges, `D` fails totality at the same
valid input. The checked theorem `halting-no-decider` also expresses
the contradiction directly inside LF. It consumes a certificate that
supplies a correct answer for every valid program and input, applies it
at the generated diagonal instance, and produces a term of the empty
family `halting-false`. The concrete mismatch theorem only requires
one evaluation derivation of the candidate decider.

The scope is the natural-code halting problem for the partial recursive
syntax in [partial-recursive.elf](../computability/partial-recursive.elf).
The proof uses a partial recursive self-application program and does
not depend on the general register-to-tape compiler.

Load `halting-code.elf`, `halting-diagonal.elf`, and
`halting-undecidable.elf` in that order after `lambda-to-pr.elf`.
The encoding reuses the checked index and pair witnesses from
`lambda-to-pr.elf` and its prerequisites.

## Lambda programs as candidate deciders

[halting-lambda.elf](../computability/halting-lambda.elf) transfers
the same impossibility to lambda programs presented as closed de Bruijn
terms. Its calling convention supplies one Scott numeral containing the
packed pair of partial recursive program code and natural input. The
lambda program must answer with a canonical Scott bit.

Twelf checks that each such answer transfers to the binary partial
recursive program obtained by composing numeric pairing with the
specialized lambda interpreter. The hypothetical lambda decider must
answer at the code of that translated program's diagonal. Its
answer transfers to precisely the impossible partial recursive self
instance. This rules out lambda deciders for the same partial recursive
halting problem using the checked calling convention.

Load after `halting-undecidable.elf` and
`lambda-pr-scott-decode.elf`.

## Single-tape Turing machines as candidate deciders

[halting-turing.elf](../computability/halting-turing.elf) rules out
single-tape Turing deciders for the same partial recursive halting
problem. Its input is the unary representation of the packed pair
immediately to the right of the initial blank. A terminating Boolean
answer leaves zero or one under the head.

The transfer uses a partial recursive program that builds the
numeric code of the initial tape by primitive recursion, runs the
verified Turing interpreter, and extracts the final head symbol.
Twelf checks the tape input encoding and output projection as well
as the use of the existing compiler. The transferred decider's
answer at the diagonal again produces a contradiction.

Load after `halting-undecidable.elf` and `tm-to-pr-run.elf`, in a
configuration containing the index and pair witnesses used by the
program encoder. This result concerns Turing *deciders* for the PR
halting problem. It leaves the reduction of arbitrary PR halting
instances to the halting of single-tape machines to the general
PR-to-Turing development.
