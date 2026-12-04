# Native pushdown inverse homomorphism

Given a finite native binary pushdown automaton `P` and two finite bit
strings `H(0)` and `H(1)`, `pih-compile` constructs a native pushdown
automaton for the words `w` whose letterwise image `H(w)` is accepted by
`P`. Either image can be empty. This construction applies to the entire
native model, including nondeterministic commands, quiet transitions,
and optional empty-stack entry.

The compiler converts the source PDA to an exact finite context-free
grammar, constructs the inverse homomorphic image of that grammar using
the checked suffix-transducer product, and converts the result back to a
native PDA. The compiler certificate retains all three transformations.

- `pih-language-forward` takes a word image witness and an accepting
  original run on that image. It produces an accepting compiled run on the
  input word.
- `pih-language-reflect` starts from an actual compiled accepting run. It
  recovers the exact image, the `rh-word` witness that gives each letter's
  output and each append boundary, and an actual accepting original PDA
  run on that image.

Load [pda-inverse-homomorphism.elf](../computability/pda-inverse-homomorphism.elf)
after the PDA-to-general-CFG, general CFG inverse homomorphism, and general
CFG-to-PDA developments. Load
[pda-inverse-homomorphism-examples.elf](../computability/pda-inverse-homomorphism-examples.elf)
next.

The mixed example uses `H(0) = ε` and `H(1) = 11`. Its checked closed
theorem constructs a compiler certificate, builds an inverse run on
`010`, and reflects it to an accepting source run on `11`. A second
closed theorem compiles a source accepting only the empty word, erases
both letters, and reflects an inverse run on `010` to a source run on
the empty word. The executable queries check both exact image witnesses.
The closed compilation theorems are checked for totality.
