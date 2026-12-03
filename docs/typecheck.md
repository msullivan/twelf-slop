# Algorithmic synthesis for System F

[Type synthesis](../pl/typecheck.elf) uses the explicitly annotated
[System F syntax and declarative typing](../pl/system-f.elf). In the
mode `sf-synth +E -A`, Twelf receives a term and searches for its type.

- For a term abstraction, the argument annotation supplies the type of
  the bound variable. The inferred body type gives the arrow codomain.
- For a term application, synthesize the operator and match its type
  against an arrow. Synthesize the operand and compare its type to the
  arrow domain by LF equality, which respects renaming under type binders.
- For a type abstraction, synthesize the body under a fresh type variable
  and bind that variable in the result type.
- For a type application, synthesize the operator and match its type
  against a universal type. LF application substitutes the supplied
  type argument into the result.

Twelf checks that synthesis terminates by structural descent on the
input term. An untypable closed term exhausts this search without a
result. The metatheorems establish the following properties.

- `sf-synth-sound` constructs a declarative derivation from successful
  synthesis.
- `sf-synth-complete` constructs a synthesis derivation for the same
  term and type from any declarative derivation.
- `sf-synth-unique` uses
  [declarative typing uniqueness](../pl/system-f-unique.elf) to show
  that two successful derivations give the same type.

Soundness and completeness also hold in open contexts where each
term variable has matching synthesis and declarative assumptions
and the two conversions are available on those assumptions.
Under a term binder the proof adds such a variable to the
context, and under a type binder it adds a fresh type variable.
The closed theorems are instances with no free variables.

The checked queries cover polymorphic identity, instantiation at a
polymorphic type, rejection of self-application at an abstract type,
and rejection of an operand whose type differs from the arrow domain.

Load `system-f.elf`, `system-f-unique.elf`, then `typecheck.elf`.
