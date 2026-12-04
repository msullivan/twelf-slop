# Native pushdown homomorphic image

For a finite native binary pushdown automaton and two finite binary words
`H(0)` and `H(1)`, the direct compiler `phd-compile` produces a native
automaton for the exact image of the source language. Both image words can
be empty. The witness `rh-word` records each individual letter image and
the append evidence producing the full word.

A source command compiles to a quiet rewrite that places the image of its
input token above the ordinary rewritten stack, using two reserved
pending-bit stack symbols. A quiet source command places no markers. A
pending marker can only read its designated bit and pop itself, preserving
the current control. Thus every emitted block must be consumed before the
next ordinary command executes. Long pushes are compiled by the existing
stack-segment construction. The source initial and final controls and
empty-entry policy are preserved.

- `phd-language-forward` maps a source accepting run and a supplied exact
  image witness to a native acceptance.
- `phd-language-reflect` recovers the original accepting run, including the
  actual original ordinary command occurrences, and a letterwise image
  witness. Even when a source letter is erased, its quiet compiled rewrite
  carries the original command occurrence through the reflection.
- `phd-language-image` computes the image word, its witness, and the
  accepting native run from the source run alone.

The separate grammar-based route in
[pda-homomorphism.elf](../computability/pda-homomorphism.elf) composes the
native PDA-to-CFG compiler, the exact CFG image compiler, and CFG-to-PDA
compilation. Its `pdh-language-forward` and `pdh-language-reflect` prove
the same language characterization, recovering a source accepting run and
exact append witnesses from a compiled acceptance.

Load the direct modules in order after the native long-push compiler and
run reflection, the finite control enumeration, and the existing word
image and word equality lemmas.

1. [pda-homomorphism-direct.elf](../computability/pda-homomorphism-direct.elf)
2. [pda-homomorphism-direct-table.elf](../computability/pda-homomorphism-direct-table.elf)
3. [pda-homomorphism-direct-lookup.elf](../computability/pda-homomorphism-direct-lookup.elf)
4. [pda-homomorphism-direct-stack.elf](../computability/pda-homomorphism-direct-stack.elf)
5. [pda-homomorphism-direct-forward.elf](../computability/pda-homomorphism-direct-forward.elf)
6. [pda-homomorphism-direct-back.elf](../computability/pda-homomorphism-direct-back.elf)
7. [pda-homomorphism-direct-language.elf](../computability/pda-homomorphism-direct-language.elf)
8. [pda-homomorphism-direct-examples.elf](../computability/pda-homomorphism-direct-examples.elf)

The closed example maps the source word `01` to `101` by erasing `0`
and mapping `1` to `101`. It checks the reflected original command trace
and the exact letterwise image witness.
