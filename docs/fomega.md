# System Fω

[The core signature](../pl/fomega.elf) defines kinds, types, explicitly typed
terms, and left-to-right call-by-value reduction. Operators at function kind
have lambda abstraction and application. Universal types and term-level type
abstraction bind variables at any kind. LF binding supplies capture-avoiding
substitution for type and term binders.

Typing uses β-conversion between types that reduce to a common type.
Reduction contracts type-level β-redexes and acts under all type
constructors. The conversion rule requires a kinding derivation for the
new type at kind `*`.

## Checked results in load order

1. [Parallel reduction](../pl/fomega-par.elf) proves simultaneous substitution
   into a parallel reduct and the diamond property in contexts of type
   variables.
2. [Conversion](../pl/fomega-conversion.elf) proves confluence of finite
   parallel reductions and transitivity of conversion. It proves that arrows
   and universal types have distinct outer constructors under conversion.
   Conversion between arrows gives conversion of their domains and
   codomains. Conversion between universal types identifies the binder
   kinds and gives conversion between their bodies after instantiation at
   any given type.
3. [Congruence](../pl/fomega-congruence.elf) checks that conversion respects
   type contexts, including both argument positions of type application
   and both binding constructors. A single type-level β-contraction also
   gives conversion.
4. [Kinding](../pl/fomega-kinding.elf) proves preservation of kinding under
   type reduction, uniqueness of kinds, and regularity of term typing.
5. [Progress](../pl/fomega-progress.elf) checks that a closed, well-typed
   term is either a value or can take a step. The proof inverts
   typing through conversion and uses the distinction between arrows
   and universal types to exclude the wrong kind of value in an application.
6. [Preservation](../pl/fomega-preservation.elf) checks that one evaluation
   step preserves the type of a closed term, including through conversion.
   Ordinary β uses arrow injectivity to convert the argument's type to the
   annotated domain. Type β uses universal-type injectivity to match binder
   kinds and instantiate conversion between the bodies.
7. [Finite safety and determinism](../pl/fomega-safety.elf) prove that every
   finite evaluation prefix of a well-typed closed term preserves its type
   and ends at a term that satisfies progress. One-step evaluation of any
   closed term has at most one result.
8. [Higher-kinded identity example](../pl/fomega-example.elf) specializes a
   polymorphic identity term to a unary type operator and a proper type.
   A query checks preservation across two type applications. Their result
   type converts by β-reduction in both the domain and codomain.

## Bidirectional elaboration with conversion annotations

The annotated surface shares the core Fω types. Type abstractions
carry their binder kinds explicitly, and term abstractions acquire
their domain annotations from the expected arrow type. Applications,
explicit type instantiations, ascriptions, and conversion annotations
synthesize types. A synthesizing term can check against the same type
up to LF equality, including renaming of binders.
[`fomega-elaboration.elf`](../pl/fomega-elaboration.elf)

A conversion annotation supplies a `fo-conv A B` derivation. The
elaborator checks that its argument synthesizes exactly `A` and that
`B` has kind `star`. It synthesizes `B` and keeps the argument's
core term. Soundness uses the core's existing conversion rule to type
that term at `B`. This interface makes conversion proofs inputs to
elaboration. Completeness ranges over the declarative surface
judgments with those same proof-bearing annotations.

`fo-elab-kind` reconstructs kinds of annotated types, terminates by
structural descent, and returns the original declarative kinding
derivation. `fo-elab-kind-complete` recognizes every declarative
kinding derivation with matching assumptions for free types.
[`fomega-algorithmic-kinding.elf`](../pl/fomega-algorithmic-kinding.elf)

Twelf checks termination of both elaboration modes, soundness for
declarative surface typing and core typing, and completeness for the
annotated surface syntax. The proofs admit open terms in paired
variable contexts. The examples check higher-kinded identity,
specialization, an explicit β-conversion proof, and rejection at
a wrong kind or a missing conversion annotation.
[`fomega-elaboration-examples.elf`](../pl/fomega-elaboration-examples.elf)

Load algorithmic kinding after the Fω core, elaboration after
algorithmic kinding, and the elaboration examples after both
elaboration and `fomega-example.elf`.

## Scoped code annotations

The coded surface uses de Bruijn indices for type and term variables.
Type arguments, ascriptions, and the two endpoints of a conversion
annotation are scoped constructor codes. A conversion annotation gives
the source code and the target code. The source code must denote exactly
the type the argument synthesizes, up to LF equality. Intermediate
synthesized types elsewhere in the term use the original elaborator's
representation.

A terminating planning pass computes conversion certificates before
introducing LF variables. It closes each pair of codes by abstracting
the shared type scope, including all declared binder kinds, then runs
the checked closed conversion decision. The total translation pass
specializes the resulting proof at the actual shared variables and
constructs the original surface's explicit conversion annotation.
[`fomega-code-conversion.elf`](../pl/fomega-code-conversion.elf)

`fo-coded-elaborate-infer` and `fo-coded-elaborate-check` run the
whole pipeline on closed terms. A prepared plan can also be run under
shared open type and term environments by the corresponding `-with`
judgment. These open judgments use the original elaborator's paired
kind and term-variable assumptions. Soundness proves that the output
has both an original declarative surface typing and a typing for its
exact emitted Fω core term. The checked examples exercise a conversion
under both kinds of binders, a conversion in a genuinely free context,
a mismatch between the declared source code and the inferred type,
and rejection of two distinct abstract type variables.
[`fomega-coded-elaboration.elf`](../pl/fomega-coded-elaboration.elf)

Load the code conversion bridge after `fomega-beta-code-input.elf`
and `fomega-congruence.elf`. Load the coded elaborator after the
bridge and `fomega-elaboration.elf`.
