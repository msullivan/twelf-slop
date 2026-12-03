# Constructive Myhill–Nerode classification

For a binary DFA, minimize it with `dm-minimize`. The resulting
`dm-quotient` certificate supplies a finite class index for every prefix.
The class of a word is the state reached on that word in the minimized
machine.

[The residual classification](../computability/automata-nerode-residual.elf)
gives the exact meaning of these classes in the original language.

- `mn-prefix-class-build` computes the class, and
  `mn-prefix-class-unique` proves that it is independent of the run proof.
- `mn-prefix-class-represented` supplies a prefix for every class.
- `mn-prefix-class-extend` proves that equal classes stay equal when
  both prefixes are extended by the same letter.
- `mn-prefix-class-sound` proves that any common suffix gives equal
  acceptance bits when the prefixes have the same class.
- `mn-prefix-class-apart` supplies a concrete suffix with opposite
  original-language acceptance bits when the classes are distinct.
- `mn-residual-compare` gives either two paths to a common class
  or a distinguishing suffix.

Load the [minimization development](automata-min.md), followed by
`computability/automata-complement.elf` for the explicit DFA path builder,
then load `computability/automata-nerode-residual.elf`.
