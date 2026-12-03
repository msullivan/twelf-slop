# Numeric unary program index sets

## Checked classifications

The claims below concern valid numeric encodings of unary
programs. Pair classifications use valid encodings of both
programs. A positive domain claim supplies actual evaluation
witnesses. A witnessed gap supplies a scalar and a refutation
of every evaluation at that scalar.

| Property | Checked result |
| --- | --- |
| Nonempty domain | Recognizable and primitive-recursively one-one complete for unary recognizable predicates, with reductions that strictly grow and return valid codes. [Recognizer](../computability/pr-domain-nonempty.elf), [one-one completeness](../computability/pr-domain-nonempty-injective.elf) |
| Empty domain | A recognizer complete for certified empty domains cannot even be sound for missing inputs or refuted totality. [Empty-domain theorem](../computability/pr-domain-empty-unrecognizable.elf) |
| Pointwise totality | Constructive Pi-2 completeness. [Totality](../computability/pr-totality-pi2.elf) |
| Witnessed gap | Constructive Sigma-2 completeness. [Gap index set](../computability/pr-gap-sigma2.elf) |
| Equal graphs | Pi-2 matrix and packed many-one hardness. [Fixed matrix](../computability/pr-extensional-uniform.elf), [hardness](../computability/pr-extensional-pair-hardness.elf) |
| Witnessed graph disagreement | Sigma-2 matrix and packed many-one hardness for an actual pair missing on one side. [Fixed matrix](../computability/pr-extensional-disagreement.elf), [hardness](../computability/pr-extensional-disagreement-hardness.elf) |
| Unbounded domain | Constructive Pi-2 completeness and nonrecognizability. [Completeness](../computability/pr-domain-unbounded.elf), [nonrecognizability](../computability/pr-domain-unbounded-unrecognizable.elf) |
| Bounded domain | Constructive Sigma-2 characterization and a one-sided bounded-prefix reduction. [Characterization](../computability/pr-domain-bounded.elf), [prefix images](../computability/pr-domain-bounded-prefix.elf) |
| Cofinite domain | Constructive Sigma-3 characterization. [Tail matrix](../computability/pr-domain-cofinite.elf) |
| Witnessed arbitrarily far gaps | Constructive Pi-3 characterization using the same tail matrix. [Gap witnesses](../computability/pr-domain-coinfinite.elf) |

## Diagonal halting and productivity

[Productivity](../computability/pr-halting-creative.elf) uses the
primitive-recursive identity map. Given a valid unary code (c)
for a recognizer disjoint from diagonal halting, the map returns
(c). A proposed diagonal halt at (c) reflects to acceptance
by the supplied recognizer at (c). Conversely, that recognizer's
acceptance at (c) implies a diagonal halt. Disjointness refutes
either proposed evaluation. Thus the productive output comes
with two checked exclusion judgments, without choosing a side
of a halting dichotomy. Together with the diagonal halting
semidecision, this gives the creative-set certificate.

Load `pr-halting-creative.elf` after `pr-gap-sigma2.elf`.
All theorems use the empty LF context.

## Diagonal output sets

[The diagonal output recognizers](../computability/pr-diagonal-output.elf)
recognize a specified output of the universal application of
a code to itself. The output-zero and output-one sets are
disjoint. No total Boolean program can return one throughout
the first set and zero throughout the second. Evaluating a
proposed separator at its own valid code puts it in one of
the two sets while contradicting that set's required value.

[The numeric chooser](../computability/pr-diagonal-chooser.elf)
uses the fixed Kleene witness predicate to search both supplied
recognizer codes on a scalar query. If either recognizer
accepts, the chooser returns a Boolean along with evidence of
acceptance on the indicated side. When the recognizers are
disjoint, acceptance on the left forces one, and acceptance
on the right forces zero.

Load `pr-diagonal-output.elf` and `pr-diagonal-chooser.elf`
after `pr-halting-creative.elf`.

[The uniform diagonal code producer](../computability/pr-effective-inseparability-code.elf)
is primitive-recursive. It uses the numeric prefix specializer
to fix two recognizer codes in a shared body, then specializes
that body at its own resulting code. Its returned unary code
comes with a checked fixed-point witness. A choice computed at
that index is the result of evaluating the returned program on
any scalar input.

Load `pr-effective-inseparability-code.elf` after
`pr-diagonal-chooser.elf`.

[Effective inseparability](../computability/pr-effective-inseparability.elf)
gives one primitive-recursive map on two recognizer codes. Suppose
the first recognizer extends the diagonal output-zero set, the
second extends the output-one set, and the two are disjoint.
The map returns a valid index outside both extensions. If the left
recognizer accepts it, the chooser makes the indexed program return
one on itself, so the index belongs to the right extension. If the
right recognizer accepts it, the chooser makes the indexed program
return zero and puts the index in the left extension. The two checked
exclusion judgments reject these acceptances by disjointness.
Load this file after the uniform diagonal code producer.

[Simultaneous many-one completeness](../computability/pr-inseparable-pair-complete.elf)
uses a single primitive-recursive index map for both sides of any
pair of disjoint recognizable predicates. On a query (x), the
returned code lies in the diagonal output-zero set exactly when
the left recognizer accepts (x), and in the diagonal output-one
set exactly when the right recognizer accepts (x). The ternary
producer takes both numeric recognizer codes and the query. Fixing
the codes gives a unary primitive-recursive reduction with both
equivalences. The backward directions inspect an actual chooser
evaluation to recover a source recognizer witness.

[Numeric padding](../computability/pr-padding.elf) inserts a total
discarded constant into the encoded program. The padded program
has exactly the same evaluations on each scalar input. Equality
of padded codes implies equality of their source code payloads
and of the numeric tags. The padding map is primitive-recursive.
[One-one completeness of diagonal halting](../computability/pr-halting-injective-complete.elf)
uses the original query as the tag, so equal outputs of the map
force equal queries while preserving membership in both directions.

[Simultaneous one-one completeness](../computability/pr-inseparable-pair-injective.elf)
strengthens the pair reduction. The original chooser program ignores
its scalar argument, so changing the diagonal argument from the old
code to the padded code preserves both membership equivalences.
Both sides use the same unary primitive-recursive map, and equality
of two outputs forces equality of the original queries.

## Unary extensional equality

[Unary graph equality and domain normalization](../computability/pr-extensional-zero.elf)
defines graph inclusion by transfer of input-output evaluations.
A fixed primitive-recursive code map takes a valid unary program
to one that evaluates the original program and then returns zero.
A pointwise totality certificate gives equality of the normalized
graph with the everywhere-zero graph. From that equality, at any
supplied scalar input the checker constructs a source evaluation.

[Exact numeric graph witnesses](../computability/pr-extensional-witness.elf)
retain the output of the Kleene decoder. Any accepted witness
with decoded value V gives a source evaluation with output V,
including witnesses that are larger than the least accepted one.
Every source evaluation yields such a numeric witness.

[Primitive-recursive inclusion matrices](../computability/pr-extensional-pi2.elf)
fix the two valid unary code parameters and inspect a scalar input,
a source witness, and a proposed target witness. The matrix accepts
when the source witness fails or the target witness accepts with the
same decoded output. A graph inclusion supplies an accepted target
witness at every scalar and source candidate. Conversely, a
pointwise witness supplier transfers every source evaluation to the
target. Two opposed matrices give the corresponding two directions
for graph equality.

[One fixed inclusion matrix](../computability/pr-extensional-uniform.elf)
makes both program codes free numeric arguments of a single
primitive-recursive predicate. Its first two arguments can be
swapped to state graph equality. The transport between this matrix
and the code-specialized version preserves every numeric result.

[Hardness of equality with zero](../computability/pr-extensional-hardness.elf)
composes the specialized minimization compiler with the
domain-normalizing code map. For any primitive-recursive
witness predicate, every parameter admitting a witness at each
scalar input maps to a program whose graph equals everywhere-zero.
From equality for an actual image, the checker constructs a
witness of the original predicate at each queried scalar input.

[Packed equality hardness](../computability/pr-extensional-pair-hardness.elf)
makes the reduction's single numeric output a pair of program codes.
The forward proof produces equality of the two decoded graphs.
The backward proof accepts any valid decoding of the actual output
and recovers a source witness from equality of its decoded graphs.

## Effective finite graph predicates

[Finite graph containment](../computability/pr-finite-graph.elf)
compiles a finite graph specification to a unary partial-recursive
recognizer on valid unary program codes. A listed pair requires the
source evaluation to return exactly the listed value. The recognizer
returns zero when every listed pair is witnessed. Any evaluation
of the recognizer supplies all those source evaluations. The empty
list compiles to constant zero.

[Existential projection](../computability/pr-recognizable-exists.elf)
turns any unary recognizer on paired numeric inputs into a unary
recognizer on the second coordinate. It searches a
primitive-recursive test for a packed first coordinate and Kleene
witness. Acceptance in either formulation yields acceptance in
the other, and projection acceptance produces an actual first
coordinate.

[Effective unions of finite graph conditions](../computability/pr-finite-graph-unions.elf)
use a partial-recursive enumerator of compiled finite graph check
codes. Each emitted code comes with a certificate identifying its
finite graph and checked compilation. A uniform object recognizer
accepts a valid source code exactly when an emitted graph is
contained in the source graph. The reverse direction returns the
actual enumeration evaluation and finite graph witnesses. The
enumerator may diverge at some or all ranks.

[Raw finite graph cells](../computability/pr-finite-graph-raw.elf)
use nested numeric pairs for points and the remaining graph.
The checked object operation reads one cell, requires the exact
listed result, and returns the remaining payload.
[Counted traversal](../computability/pr-finite-graph-prefix.elf)
iterates the cell operation by a supplied count. At the encoding's
exact count its successful run witnesses every listed point.

[Uniform raw graph checks](../computability/pr-finite-graph-raw-check.elf)
take the packed graph and numeric source code as ordinary inputs.
For valid encodings, zero-valued evaluation follows from graph
containment, and any evaluation proves containment.

[Effective unions from raw graph codes](../computability/pr-finite-graph-raw-union.elf)
apply the same fixed checker to every output of a partial-recursive
graph-code enumerator. A validity certificate identifies a finite
graph for each emitted number. At valid unary program codes,
acceptance is equivalent to containing one of those emitted finite
graphs. A successful recognizer evaluation gives the rank and
emission evaluation of the witness graph. This is the effective
finite-witness direction of Rice–Shapiro.

The checked boundary cases distinguish an enumerator with no
outputs, which yields a recognizer with no accepting runs, from
an enumerator emitting the empty graph, which accepts every valid
program code.

[Directed unions of finite graph conditions](../computability/pr-finite-graph-directed.elf)
require an actual common-stage operation and a stage witness for
each point of a candidate union. Containment is upward closed.
Each finite graph contained in the union is contained in one
stage, so the same emitted witness proves the family property at
that stage. A witness from a stage transfers back to the union.

[One bound for a finite graph](../computability/pr-finite-graph-clock.elf)
bounds all listed inputs and their accepting Kleene witness
numbers by one natural. The bound may be increased, and the
bounded witnesses recover the original exact containment.

## Constructive converse

[Racing a program and an index recognizer](../computability/pr-rice-shapiro-race.elf)
builds a binary object program from the two unary programs.
Termination of either branch supplies a terminating race, and
any race result identifies the winning branch with its actual
source evaluation. The property branch receives the numeric
index and the other branch receives the scalar input.

[Race-controlled interpretation](../computability/pr-rice-shapiro-body.elf)
selects a program code after the race and interprets just that
code. Termination returns an exact evaluation of the original
program or of the extension. The extension branch also yields
the recognizer evaluation that selected it.

[Self-referential switching](../computability/pr-rice-shapiro-switch.elf)
uses the checked numeric recursion theorem to run the race
against the switch program's own code. If this code is accepted
and the original graph is included in the extension, every
extension evaluation is an evaluation of the switch program
with the same result. In that case the reverse transfer follows
from the two possible body branches.

[Constructive upward closure under double negation](../computability/pr-rice-shapiro-upward.elf)
assumes recognition is preserved under the certified graph
equalities at valid unary codes. The checker verifies graph
transfer in both directions for those equality certificates.
If the recognizer accepts a program and its graph is included
in an extension, a refutation of recognition at the extension
would refute self-recognition of the switch. The quiet switch
has the original graph, so extensionality contradicts that
refutation. An actual recognition run follows when a local
recognition decision for the extension is supplied.

[Bounded scan cutoffs](../computability/pr-rice-shapiro-bounds.elf)
show that a zero scan result bounds its fuel by any known
accepting candidate. Equivalently, a supplied accepted candidate
strictly below the fuel forces a positive scan result.

[Finite cutoff body](../computability/pr-rice-shapiro-freeze.elf)
checks a source computation witness only while the bounded scan
of the property recognizer has found no hit. A successful run
reflects to an exact source evaluation. Once recognition at the
supplied self-index is witnessed, every successful body run has
both its scalar input and source witness bounded by one
recognizer witness independent of the input.

[Finite freeze tables](../computability/pr-rice-shapiro-freeze-scan.elf)
fix the self-index parameter and enumerate all successful
bounded scans at inputs below a chosen count. Every point
recorded by the table carries an actual evaluation of the
freeze body.

[Exact finite support after self-recognition](../computability/pr-rice-shapiro-freeze-exact.elf)
builds the freeze fixed point and extracts a finite list from any
accepting run of the recognizer on that point's own code. The
list contains only actual evaluations, and every evaluation of the
fixed point occurs in the list. The fixed point's graph is always
included in the original graph.

[Replay under a zero scan](../computability/pr-rice-shapiro-freeze-replay.elf)
constructs a source witness from any original evaluation and
replays the freeze body at the same exact output when the
corresponding bounded property scan returns zero.

[Finite support under double negation](../computability/pr-rice-shapiro-compactness.elf)
assumes recognition transports across the supplied verified graph
equalities. If an accepted original program had no accepted
finite subgraph of the constructed form, the freeze fixed point
could never be recognized, since recognition computes its exact
finite graph. In that case the fixed point has the original
graph. Extensionality yields recognition at the fixed point and
contradicts the refutation. The theorem refutes absence of finite
support without extracting a positive witness from double
negation.

## Numeric realization and canonical enumeration

[Tagged finite graph lookup](../computability/pr-finite-graph-lookup.elf)
compiles a finite list to a primitive-recursive program. It
returns zero for a missing key and the successor of the first
matching output otherwise. Every positive result has an exact
listed-pair witness.

[Finite graph realization](../computability/pr-finite-graph-realizer.elf)
turns tagged lookup into a unary partial-recursive program.
Every evaluation gives a listed pair. If the list lies in the
graph of a unary program, every listed pair is realized,
including repeated pairs, and deterministic source evaluation
resolves consistent duplicates.

[Numeric indexing of finite graph encodings](../computability/pr-finite-graph-index.elf)
checks counted dropping and key/value projection. A listed pair
gives an in-range index, and every in-range index has a listed
pair whose key and value are read by the numeric projections.

[Uniform realization of packed finite graphs](../computability/pr-finite-graph-numeric-realizer.elf)
uses a single binary partial-recursive program on the raw graph
code and queried scalar. Its minimization test checks that an
index is in range and that the decoded key matches. Every
evaluation gives a listed pair, and all listed pairs of a
consistent graph give the exact listed output.

[Primitive-recursive generation of graph realizer codes](../computability/pr-finite-graph-codegen.elf)
specializes the uniform binary realizer at its numeric graph
argument. On every numeral the generator returns a valid unary
code, and any actual generator evaluation supplies its exact
specialization certificate. The generated unary program
inherits the forward and backward realization results at valid
packed graph numbers.

[Canonical finite graph enumeration](../computability/pr-finite-graph-canonical.elf)
is a total primitive-recursive normalizer. Every numeral maps
to a valid packed finite graph, and every valid graph code is
returned at its own rank.
[Filtering that enumeration](../computability/pr-finite-graph-filter.elf)
requires recognition of the generated unary realizer and a
successful containment check of the emitted graph against that
realizer. Every actual output supplies all those witnesses.
Every valid graph whose generated code is recognized and whose
realizer contains it is emitted at its own code.

[Accepted finite support in the canonical family](../computability/pr-rice-shapiro-canonical-family.elf)
relates an accepted freeze program to the generated realizer of
its exact finite graph. The graph equality transfers evaluations
both ways. Recognition preserved across this equality yields an
actual canonical family emission, and its finite graph remains
contained in the original source.

[Canonical recognizer for the filtered family](../computability/pr-rice-shapiro-canonical-recognizer.elf)
turns an actual accepted finite support into an accepting
canonical run when the recognizer respects the equality with
the generated realizer. The reverse proof extracts an accepted
finite realizer with a checked embedding into the queried
program's graph. Positive upward closure for those embeddings
turns that certificate into an actual original-property run.

## Recognition equivalences

[Explicit recognition stability](../computability/pr-rice-shapiro-stability.elf)
identifies the particular freeze code whose recognition cannot
be refuted. A supplied stability operation that extracts
acceptance from that certified double negation yields an actual
accepted finite subgraph. With recognition preserved across
the generated-realizer equality, this also gives an actual
canonical recognition run. The stability operation is a
hypothesis of the positive result.

Generated finite realizers now supply ordinary checked graph
inclusions. Therefore a canonical recognition run contradicts
any explicit refutation of original recognition under
extensionality. The same explicit stability operation handles
both the freeze and finite-extension certificates. With that
operation and recognition transport across the verified graph
equalities, the canonical and original recognizers have
equivalent acceptance at every valid unary code.

Without stability, acceptance in either formulation contradicts
an explicit refutation of acceptance in the other. The forward
proof uses the exact finite support of the freeze program to
turn refuted canonical recognition into a refutation of finite
support. The backward proof uses the accepted finite realizer's
graph inclusion. The checked statements are
`pr-rs-canonical-forward-double-negation` and
`pr-rs-canonical-double-negation`.

[Functionality of finite graph lists](../computability/pr-finite-graph-functional.elf)
is decidable. A negative result identifies two listed points
with the same key and different values. Functionality guarantees
both the static and numeric realizers realize exactly the
listed pairs. A unary program containing the list supplies a
functionality certificate by deterministic evaluation.

[Deciding exact finite realization](../computability/pr-finite-graph-decision.elf)
combines functionality checking with numeric code generation.
For a functional list it returns a valid unary program code and
a certificate that program evaluations and listed pairs agree
in both directions. Otherwise it returns actual conflicting
listed pairs, which no unary program can contain together.

[Set equality of finite graph lists](../computability/pr-finite-graph-equality.elf)
decides exact pair membership, inclusion, and equality.
A failed inclusion or equality check identifies an actual pair
in one list and proves it is absent from the other. The decision
allows arbitrary order, repeated pairs, and nonfunctional lists.

[Equality of known finite realizations](../computability/pr-finite-graph-realizer-equality.elf)
transfers the finite-list decision to programs with supplied
exact realization certificates. A positive result transfers
evaluations in both directions. A disagreement carries one
actual unary evaluation and a refutation of that exact
input-output evaluation in the other program.

## Witnessed graph disagreement

A disagreement consists of an actual evaluation on one side
and a refutation of the exact input-output pair on the other.
The fixed primitive-recursive inclusion matrix characterizes
an oriented disagreement by an existential scalar and source
witness for which every proposed target witness gives a positive
result. This witnessed notion implies refuted equality. The
development does not identify refuted equality with witnessed
disagreement. [Witnessed graph disagreement](../computability/pr-extensional-disagreement.elf)

The same primitive-recursive reduction into packed graph pairs
used for equality also gives Sigma-2 hardness for witnessed
disagreement. A scalar with rejected witnesses yields a missing
point against the zero graph. In reverse, a disagreement at any
valid decoding of an actual image yields a scalar and a checked
refutation of every proposed source witness. [Disagreement hardness](../computability/pr-extensional-disagreement-hardness.elf)

The Sigma-2 certificate packages both existential numerals
and the verified universal check. Its symmetric form uses the
same fixed matrix with the two codes in either orientation.
The hardness reverse check also produces a positive result of
the original test for every supplied candidate at its
recovered rejecting scalar.

## Nonempty unary domains

One fixed unary object program recognizes the valid unary codes
whose programs have at least one defined value. Acceptance
produces a concrete input, output, and source evaluation. The
forward direction replays any such source evaluation.
[Nonempty domain recognition](../computability/pr-domain-nonempty.elf)

The nonempty-domain index set is complete for unary
recognizable predicates under primitive-recursive many-one
reductions. The reducer composes diagonal halting with
numeric specialization of a gate. Acceptance gives a
defined value at zero. Any defined value at an actual image
gives source acceptance. Explicitly refuted source acceptance
gives an empty-domain certificate for that image.
[Completeness of nonempty domains](../computability/pr-domain-nonempty-hardness.elf)

No recognizer complete for certified empty domains can require
even the weaker soundness condition that accepted programs have
a missing input or refute pointwise totality. The proof reduces
negative diagonal halting to actually empty specialized gates.
[Empty domains are unrecognizable](../computability/pr-domain-empty-unrecognizable.elf)

## Unbounded unary domains

The prefix program on a valid original code and a scalar N
evaluates exactly when the original program evaluates at every
input from zero through N. Its checked trace gives the exact
source evaluation at any chosen input below the prefix bound.
[Verified unary prefixes](../computability/pr-domain-prefix.elf)

A fixed primitive-recursive matrix tests a packed candidate for
a unary code and bound. An actual evaluation above the bound
supplies an accepted candidate, and an accepted candidate gives
a concrete input strictly above the bound and its source
evaluation. [Unbounded-domain witness matrix](../computability/pr-domain-unbounded-membership.elf)

At valid unary codes, a universal supply of accepted matrix
candidates certifies actual unboundedness, and actual
unboundedness produces a candidate for each bound. The
primitive-recursive hardness map compiles the source
minimization program and specializes the prefix checker at its
numeric code. An unbounded image gives a genuine accepting
witness of the original test at every queried scalar.
[Pi-2 completeness of unbounded domains](../computability/pr-domain-unbounded.elf)

## Bounded unary domains

A supplied upper bound on the domain is equivalent to a
constructive Sigma-2 certificate for the same matrix used for
unbounded domains. The certificate gives a bound and positive
matrix evaluations at every proposed far-input candidate.
Unboundedness yields an actual counterexample to any such
upper bound. [Bounded-domain characterization](../computability/pr-domain-bounded.elf)

For the prefix reduction, a source parameter with a witnessed
gap maps to a positively bounded domain. In the reverse
direction a bounded image refutes the universal source witness
condition. The reverse conclusion supplies a refutation,
without selecting an individual missing input.
[Bounded prefix reductions](../computability/pr-domain-bounded-prefix.elf)

A finite list covering every evaluation supplies a concrete
upper bound on the domain. The checked proof works for exact
realization certificates, finite freeze supports, or a supplied
pointwise list coverage witness.
[Finite graph bounds](../computability/pr-domain-finite-bound.elf)

An upper bound and supplied termination decisions at every
input through that bound compute an exact finite graph. The
tabulation records source evaluations and absence at each
inspected input. Every recorded pair is genuine and every
actual evaluation occurs in the table.
[Exact bounded tabulation](../computability/pr-domain-bounded-tabulation.elf)

No unary recognizer can certify a farther defined input upon
acceptance and be complete even just for pointwise total
programs. The reduction maps negative diagonal halting to
total programs and uses an actual positive-halting witness
to bound the opposing image's domain.
[Unboundedness is unrecognizable](../computability/pr-domain-unbounded-unrecognizable.elf)

## Cofinite domains and witnessed arbitrarily far gaps

One fixed four-argument primitive-recursive matrix characterizes
cofinite domains as an existential cutoff, a universal scalar,
and an existential candidate. The checker accepts automatically
through the cutoff. Above it, every accepted candidate yields a
genuine terminating evaluation. A cofinite program has an
actual evaluation above any requested bound.
[Cofinite-domain matrix](../computability/pr-domain-cofinite.elf)

The same matrix characterizes positively witnessed coinfiniteness
by reversing the quantifiers and using positive results. For
every bound the certificate supplies a concrete input above it
where every proposed witness fails. An upper bound on the domain
gives such gaps, and positive cofiniteness contradicts them.
[Witnessed coinfinite-domain matrix](../computability/pr-domain-coinfinite.elf)

The parity program gives a concrete example with both arbitrarily
far defined values and arbitrarily far certified gaps. At each
bound it exhibits a larger even input evaluating to zero and the
following odd input with no evaluation. It refutes either a
bounded-domain certificate or a cofinite-domain cutoff.
[Parity example](../computability/pr-domain-parity-example.elf)

## Unions and intersections of unary domains

Strict composition implements domain intersection, and a
binary dovetail implements domain union. Each operation has both
operational directions checked. A successful union evaluation
identifies the source branch and its actual evaluation.
[Boolean domain operations](../computability/pr-domain-boolean.elf)

A domain union preserves unboundedness or cofiniteness of
either source. Intersecting two cofinite domains gives a
computable common cutoff. A bound for one input domain refutes
a farther intersection run. Two upper bounds give a
computable common bound that refutes every farther union run.
[Boolean domain tail and bound laws](../computability/pr-domain-boolean-closure.elf)

The complementary parity program is defined at odd inputs.
Their compiled union terminates everywhere, while no evaluation
of their compiled intersection is possible. At each scalar the
proof gives the actual evaluation and opposite gap.
[Parity complement](../computability/pr-domain-parity-example.elf)

A bounded or cofinite tail, together with supplied termination
decisions through the cutoff, compiles to a unary
primitive-recursive characteristic function. Every run returns
a Boolean. A yes yields an actual source run and a no refutes
any source run. The same construction gives an object program
for the complement, with both operational directions checked.
[Characteristic programs for finite exceptions](../computability/pr-domain-characteristic.elf)
