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

## Constructing a DFA from finite classes

[The Gelf template](../templates/nerode.gelf) takes a finite class count,
a total functional classifier for binary prefixes, a representative for
each class, and a Boolean language with a total evaluator. It requires
proofs that the language bit is constant within a class and that
appending either letter preserves equality of classes.

The compiler evaluates one representative per class and classifies its
two one-letter extensions. These three results become the accepting bit
and two transition targets of one row. The empty prefix determines the
initial state. The generated proofs give agreement on every word and
show that a prefix reaches its supplied class. In particular, the
representatives reach all states. A presentation may distinguish
prefixes with the same residual. The exact classification above follows
by minimizing the generated DFA.

The [parity instance](../instances/automata-nerode.elf.in) checks the
construction using the number of zero letters modulo two. Its queries
check acceptance by the generated DFA and compare two equal residuals
of the universal language. Load `computability/automata-nerode-table.elf` after
`automata-canonical-order.elf`, then load the expanded parity signature
after both the table utilities and the residual classification.
