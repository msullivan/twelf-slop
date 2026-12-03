# Bidirectional elaboration for System F

The surface syntax distinguishes expressions that synthesize a type
from expressions that check against a type. It uses the existing
System F types and LF binding for both sorts of variables.
[`system-f-elaboration.elf`](../pl/system-f-elaboration.elf)

| Surface form | Role |
| --- | --- |
| Variable | Synthesizes its context type |
| Term application | Synthesizes from the function and checks the argument against its domain |
| Explicit type application | Synthesizes by instantiating the function's universal type |
| Type ascription | Checks its term at the annotation and synthesizes that type |
| Term or type abstraction | Checks against an arrow or universal type, respectively |
| Use of a synthesizing expression | Checks that its synthesized type equals the expected type |

A term abstraction takes its parameter type from the expected arrow.
A type abstraction checks its body under a fresh type variable. To put
an abstraction directly in function position, give it an ascription.
Type applications remain explicit and can instantiate a universal type
with another universal type.

The elaborator inserts core annotations on term abstractions and removes
surface ascriptions. Its result is an ordinary explicit System F term.
Twelf checks that both elaboration judgments terminate by structural
descent. A successful elaboration yields both a declarative surface
typing and a typing of the exact emitted core term at the same type.
Conversely, any derivation in the declarative surface syntax produces a
successful elaboration at that type. These proofs also cover open terms
with paired assumptions for surface and core variables.

The executable queries cover polymorphic identity, impredicative
instantiation and application, instantiation at a type variable under
two binders, and rejection when checking would identify two distinct
abstract types. Load the file after `typecheck.elf`, whose type equality
check the elaborator reuses.
