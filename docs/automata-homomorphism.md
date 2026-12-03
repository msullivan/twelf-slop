# Homomorphic images of binary regular languages

A letter homomorphism assigns an arbitrary binary word to zero and
another to one. Either image may be empty. A word maps to the
concatenation of its letter images.

- [Expression construction](../computability/regex-homomorphism.elf)
  replaces each literal by an expression for its singleton image.
- [Exact expression semantics](../computability/regex-homomorphism-correct.elf)
  proves that every accepted word maps to a match and that every match
  has an accepted preimage. In the forward star case, an erased
  iteration contributes the same word as its remaining iterations.
- [DFA construction](../computability/automata-homomorphism.elf)
  combines state elimination, expression substitution, and Thompson
  subset compilation. It preserves the same two witness directions.
- [Examples](../computability/regex-homomorphism-examples.elf) erase
  zero and replace one by `11`, then check both witness directions
  from the source expression `(0|1)*`.

Load the four signatures in this order after the existing DFA
minimization, canonical word equality, and regex conversion signatures
through `automata-regex-dfa.elf` and `automata-complement.elf`.

[The inverse-image construction](../computability/automata-homomorphism-inverse.elf)
preserves the source DFA's number of states, accepting bits, and initial
state. Each new transition runs the entire image of that letter in the
source DFA. `rh-dfa-inverse-forward` and `rh-dfa-inverse-back` transport
acceptance derivations at the same Boolean bit in both directions. The
computed DFA accepts a word exactly when the original DFA accepts its
image. A query checks erasure and doubling against the DFA for even
parity of ones. Load this signature after `regex-homomorphism.elf` and
the two Myhill–Nerode utility signatures.
