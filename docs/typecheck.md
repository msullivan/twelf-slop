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

## Operational erasure

[The erasure relation](../pl/typecheck-erasure.elf) translates explicit
System F into the untyped call-by-value lambda calculus. It discards
type annotations, represents each type abstraction as a thunk with an
unused parameter, and represents type application by forcing that
thunk with the closed identity value. A type abstraction remains a
value even when its body can step.

Twelf checks total erasure by structural descent, including free type
variables and paired variables in the source and target. It also
checks that each closed source value erases to a target value and
that every closed source step is matched by one target step to an
erasure of the reduct. The step proof does not require typing.
For term beta the erasure hypothesis under the binder takes the
argument erasure as input. For type beta its premise is instantiated
with the type argument in LF.

Load `system-f.elf`, `system-f-unique.elf`, and
`computability/lambda.elf` before `typecheck-erasure.elf`.

[Operational reflection](../pl/typecheck-erasure-reflection.elf)
strengthens the result for a closed well-typed source term. Every step
from its target erasure has a matching source step of the same type
whose reduct erases to that exact target. The proof uses source progress
and preservation, plus the checked small-step determinism of the target.
It rejects the source value case because a target value cannot step.

Load `system-f-safety.elf` and
`computability/lambda-determinism.elf` before the reflection file,
and load the forward erasure file first.

The same reflection file relates finite source evaluation to target
big-step evaluation. Source evaluation means a finite call-by-value
reduction to a source value. `sf-erase-eval-forward` takes such a
reduction and derives target evaluation to the corresponding erased
value. `sf-erase-eval-reflect` takes target evaluation and a typing
derivation for the source, and produces a source evaluation whose
final value still has the original type and erases to the actual
target result. Thus a closed well-typed System F term converges to a
value exactly when its erased term converges to a value.
