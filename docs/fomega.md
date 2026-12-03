# System Fω

[The core signature](../pl/fomega.elf) defines kinds, types, explicitly typed
terms, and left-to-right call-by-value reduction. Operators at function kind
have lambda abstraction and application. Universal types and term-level type
abstraction bind variables at any kind. LF binding supplies capture-avoiding
substitution for type and term binders.

Typing uses conversion between types that reduce to a common type. Reduction
contracts type-level β-redexes and acts under all type constructors. The
conversion rule requires a kinding derivation for the new type at kind `*`.

## Checked results

- [Parallel reduction](../pl/fomega-par.elf) proves simultaneous substitution
  into a parallel reduct and the diamond property in contexts of type
  variables.
- [Conversion](../pl/fomega-conversion.elf) proves confluence of finite
  parallel reductions, then uses confluence to prove transitivity of
  conversion. It proves that arrows and universal types have distinct
  outer constructors under conversion. Conversion between arrows gives
  conversion of their domains and codomains. Conversion between universal
  types identifies the binder kinds and gives conversion between their
  bodies after instantiation at any given type.
- [Progress](../pl/fomega-progress.elf) checks that a closed, well-typed
  term is either a value or can take a step. The proof inverts
  typing through conversion and uses the distinction between arrows
  and universal types to exclude the wrong kind of value in an application.

Load the core signature first, followed by parallel reduction, conversion,
and progress.

- [Congruence](../pl/fomega-congruence.elf) checks that conversion respects
  type contexts, including both argument positions of type application
  and both binding constructors. A single type-level β-contraction also
  gives conversion.
- [Preservation](../pl/fomega-preservation.elf) checks that one evaluation
  step preserves the type of a closed term, including through conversion.
  Ordinary β uses arrow injectivity to convert the argument's type to the
  annotated domain. Type β uses universal-type injectivity to match binder
  kinds and instantiate the conversion between the bodies.

Load congruence anywhere after conversion. Preservation needs progress
for the typing inversion lemmas and kinding metatheory for regularity.
