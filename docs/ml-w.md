# Inference with independently instantiated closed schemes

The starting fragment uses the let-free expressions and
first-order types from [ML inference](ml-inference.md). A body
may use polymorphic variables supplied by an enclosing
environment of closed schemes. Lambda parameters inside a body
remain monomorphic. Each use of a scheme receives its own
fresh type slots.

After the monomorphic inference files, load
`pl/ml-w-body.elf`, `pl/ml-w-substitution.elf`,
`pl/ml-w-sound.elf`, `pl/ml-w-complete.elf`, and
`pl/ml-w-principal.elf`. The body generator is sound and
complete against declarative typing under the same schemes.
`mw-body-infer` runs the checked unification solver.
`mw-body-principal` states that every declarative body type
is an instance of the inferred type, and `mw-body-refutes`
refutes any purported declarative typing after rejection.

## Sequencing let inference

Next load `pl/ml-w-widen.elf`, `pl/ml-w-let.elf`,
`pl/ml-w-instances.elf` and `pl/ml-w-examples.elf`.
The program syntax includes a checked pure monomorphic
subprogram, a body with independently instantiated schemes,
and a polymorphic let. The inference algorithm first infers the
right-hand side under the preceding closed schemes, generalizes
its residual variables, and extends the scheme environment
before inferring the body. A right-hand side can refer to
earlier let bindings and can itself be a let program.

The declarative let rule can choose any type of its right-hand
side. `mw-program-principal` uses the checked fact that
widening an environment's schemes preserves typing. That
allows an alternative declaration to be transported to the
inferred, more general binding before applying the body
induction hypothesis. `mw-program-sound` returns typing
evidence on success, `mw-program-instance` proves that every
instance of the inferred type is a declarative type of the
same program, and `mw-program-refutes` excludes any typing
after rejection.

The examples check independent instantiation at self-application
of let-bound identity, a nested let, factorization through a
less general declarative binding, and rejection of Boolean
negation applied to a function. Another example infers
`let id = ... in let alias = id in alias alias true` with
`id` in scope in the second right-hand side.

The inference theorem covers let programs over closed schemes.
Lambdas, applications and conditionals occur in let-free bodies
and in let-free right-hand sides. General Algorithm W for lets
inside these expression forms, including captures of monomorphic
lambda parameters, is outside this theorem.

## Generalization under environment substitution

`pl/ml-w-generality.elf` uses the first-order instance
characterization in `pl/ml-generalization-correct.elf`.
It defines substitution on a scheme's free variables and
checks its interaction with instantiation in both directions.

`mw-generalization-widen` proves the generality direction
used when later unification refines a let's environment.
Given an environment Γ, type T, and substitution S, the
scheme obtained by applying S to the free variables of
`generalize(Γ, T)` admits every instance of
`generalize(S(Γ), S(T))` under the same ambient assignment.
It can admit additional instances because earlier quantified
variables are preserved. `pl/ml-w-generality-examples.elf`
checks this construction with one captured variable and one
quantifiable variable.

## Principal pairs for open environments

With `pl/ml-w-generality.elf` loaded before
`pl/ml-w-body.elf`, the body engine also handles open
schemes whose free metavariables belong to the symbolic
environment. Load `pl/ml-w-open.elf` after the body
generation and completeness files. It reserves distinct
coordinates for the existing metavariables and for new
inference slots, so a solver substitution can be restricted
to a substitution on the input environment.

`mw-open-infer` returns a declaratively typed pair
consisting of an environment substitution and a result type,
or a rejection trace. `mw-open-principal` proves that any
typing under any instance of the input environment factors
through this pair. The same factor applies to the inferred
result type and composes with the inferred substitution on
the environment. `mw-open-refutes` excludes a typing under
any instance of the input environment after rejection.
`pl/ml-w-open-examples.elf` checks constraining a captured
monomorphic function parameter, and separately constraining
only the free part of an open scheme.

## One open let with monomorphic capture

Load `pl/ml-w-capture-support.elf`, `pl/ml-w-capture.elf`,
`pl/ml-w-capture-principal.elf`, and
`pl/ml-w-capture-examples.elf` after the open principal-pair
and scheme-widening files. The support file also uses
`pl/ml-let.elf` for support types of scheme bodies.

`mw-capture-infer` infers a let-free right-hand side under
a symbolic environment, generalizes its type under the
refined environment, then infers the let-free body with the
new open scheme. The right-hand side can capture a monomorphic
variable. The returned substitution combines the two
environment refinements.

The separate declarative relation `mw-capture-of` permits
an intermediate environment substitution before
generalization and another substitution of the free
scheme variables before typing the body. The checked
`mw-capture-from-fixed` embeds direct let typings with no
post-generalization refinement. `mw-capture-sound`
produces a staged declarative typing,
`mw-capture-principal` factors every such typing through
the returned environment/type pair, and
`mw-capture-refutes` rules out every such typing on rejection.
The principal proof uses widening after environment
substitution to transport the alternative body typing
to the inferred binding.

The examples infer `let f = (fn y => x) in if f true then
f (fn z => z) else x`, using the parameter of `f`
polymorphically while constraining the captured `x` to
Bool. They also reject `let f = x in f f` when `x`
has a monomorphic type. This theorem covers one open let
with let-free subexpressions and its staged declarative rule.

## Syntactic scheme subsumption

Load `pl/ml-w-morphism.elf` and
`pl/ml-w-morphism-compose.elf` after the generalization and
ambient substitution files, before `pl/ml-w-widen.elf`.
A subsumption witness supplies a body for each quantified
position of the more general scheme and leaves its free
positions intact. The generalization theorem constructs these
replacements explicitly from the generalized images of the
substitution. Every syntactic subsumption gives semantic
instance inclusion. Subsumption is reflexive, transitive, and
preserved after substituting the ambient variables of both
schemes. The captured-let principality proof uses these
witnesses to transport body typings.

`pl/ml-w-morphism-support.elf` uses `pl/ml-let.elf` and
proves that scheme specialization retains all free-variable
positions of the general scheme. It also proves that
generalizing over a smaller environment support gives a more
general scheme. Load `pl/ml-w-widen-compose.elf` after this
file, the widening files, and `pl/ml-w-capture-support.elf`.
It lifts composition, stability under substitution, and the
support inclusion theorem to whole environments.

## Recursive open lets

Load `pl/ml-w-recursive.elf`,
`pl/ml-w-recursive-principal.elf` and
`pl/ml-w-recursive-examples.elf` after the earlier widening,
capture, and instance files. The recursive syntax permits
lets in both right-hand sides and bodies. Its leaves are
let-free expressions that can use captured monotypes and
instantiate earlier open schemes.

`mwr-infer` is total on those programs.
`mwr-principal` factors any staged declarative typing under
any substitution of the original environment through the
inferred pair. `mwr-instance` produces a staged typing for
every instance of that pair. `mwr-refutes` rules out every
such typing after rejection. Widening a scheme environment
preserves recursive staged typing. At nested lets, the proof
uses support inclusion to generalize under the widened
environment and transports the body typing under that scheme.

The checked examples generalize two successive bindings that
capture the same monomorphic parameter and test independent
instantiation of the second binding. They also reject
self-application through nested aliases of a captured
monomorphic parameter. The inference theorem is for recursive let, lambda,
and application trees with let-free leaves and staged
declarative typing. Lambda
inference adds a fresh monomorphic parameter and restricts the
body's substitution back to the outer environment. Load
`pl/ml-w-recursive-lambda-examples.elf` after the capture
examples. Its query checks a closed lambda in which a let
captures the enclosing parameter.

Load `pl/ml-w-apply.elf` before `pl/ml-w-recursive.elf`.
Application inference first infers the function and argument
in order, then uses the checked local arrow match with a
fresh result variable. The local factorization theorem
connects this match to the principal pair of the entire
application. `pl/ml-w-recursive-application-examples.elf`
checks a let in each operand and a rejected nonfunction
application. Conditionals are still available in let-free
leaves.

Load `pl/ml-w-conditional.elf` before
`pl/ml-w-recursive.elf` for recursive conditionals. The
guard and both branches are inferred in sequence, propagating
type refinements, then the checked unifier enforces a Boolean
guard and equal branch types.
`pl/ml-w-recursive-conditional-examples.elf` checks lets
in all three positions and rejection of incompatible branch
types. The recursive grammar permits every arrangement of
lambda, application, conditional, and let nodes. Principal
pairs and definitive failure are checked relative to the
staged declarative rules above.

## Relation to fixed-environment declarative typing

`pl/ml-w-fixed.elf` adds the ordinary fixed-environment
rank-one typing rules for the recursive syntax. Its lambda
and application premises use the same ambient context,
and its let rule generalizes relative to the current
environment before typing the body. `mwr-fixed-embed`
embeds every such typing in the staged system using identity
substitutions.

Consequently `mwr-fixed-principal` factors every fixed-environment
typing through the inferred pair, and `mwr-fixed-refutes`
excludes fixed-environment typings after rejection. The theorem `mwr-sound` produces a staged typing. The
normalization theorem below turns staged typings into ordinary
derivations after a finite ambient context extension. Load
`pl/ml-w-fixed-examples.elf` after the captured-lambda example
to check a direct fixed-environment derivation of that program
and its factorization through inference.

## Freshening a generalized binding

`pl/ml-w-freshening.elf` checks a local step for
reconstructing a direct let typing. A freshness chart
supplies distinct fresh names for quantified positions,
evidence that these names are absent from the substituted
environment, and an inverse map on the bound positions.
`mw-fresh-generalization-build` constructs a substitution
that agrees with the given ambient substitution on the
environment and uses the fresh names at the generalized
positions. Generalizing the resulting type produces a
scheme that subsumes the original scheme with only its
free variables substituted. Load this file after the
morphism development, followed by its checked chart example
in `pl/ml-w-freshening-examples.elf`.

`pl/ml-w-freshening-prefix.elf` constructs the freshness
chart for any finite context and requested number of fresh
variables. `mw-prefix-chart` shifts the environment into the
suffix, populates the disjoint prefix with distinct variables,
and supplies the inverse bound map and absence witnesses.
`pl/ml-w-freshening-prefix-examples.elf` uses this builder
in the captured-let freshening example.

`pl/ml-w-support-substitution.elf` checks that two substitutions
which agree on a symbolic environment's support produce the
same monomorphic entries and open schemes. In particular,
`mw-freshening-preserve-env` reconstructs a generalized type
while preserving the entire transformed environment, including
its open scheme entries. Its example follows the earlier
freshening example and checks a changed quantified image
while preserving a captured free variable.

## Weakening ordinary typing

`pl/ml-w-fixed-raise.elf` checks ordinary fixed-environment
typing under scheme widening and under extension by one
fresh ambient metavariable. For the extension's let case,
`mw-raise-generalization` computes an inverse bound map.
It proves that generalizing the raised monotype under the
raised environment subsumes the original generalization with
its free variables raised.


## Ordinary Hindley–Milner soundness

Load `pl/ml-w-fixed-extension.elf` after
`pl/ml-w-fixed-raise.elf` and the prefix chart. It composes
finite extensions, transports ordinary typing and generalization
through them, and proves that a substitution on the old
variables can be extended to the new context.

Load `pl/ml-w-fixed-normalize.elf` after the fixed extension
and support substitution files. `mwr-staged-fixed` turns
every staged typing into an ordinary fixed-environment
Hindley–Milner typing after a finite extension of its final
ambient type context. The extension raises the final
symbolic environment and result monotype together. When
normalizing a let, the proof freshens its quantified
positions, preserves captured variables and the complete
transformed environment, and widens the fixed body typing
to the scheme reconstructed from the normalized RHS.

`mwr-sound-fixed` obtains that ordinary typing from successful
inference. `mwr-sound-fixed-principal` proves that the extended
pair is still principal among ordinary typings, using the
extension factorization theorem. Together with
`mwr-fixed-refutes`, these results give ordinary soundness,
principality, and definitive rejection for the entire recursive
lambda, application, conditional, and let grammar. The finite
extension is part of the soundness theorem's statement.

Load `pl/ml-w-fixed-normalize-example.elf` after the captured
lambda, recursive conditional, and fixed typing examples.
Its queries construct ordinary typings for both the
captured lambda and the conditional with nested lets. The
first also checks principality of the extended pair against
the earlier direct fixed-environment derivation.
