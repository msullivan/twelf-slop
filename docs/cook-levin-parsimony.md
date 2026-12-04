# Cook–Levin tableau assignment uniqueness

A tableau assignment is a concatenation of full Boolean machine
rows. Each row stores a one-hot control vector and three bits per
tape cell. The initial formula fixes the machine state, input, head,
and blank padding. Each binary certificate slot permits exactly
the two symbol encodings. Transition and acceptance clauses refer
to these coordinates directly. No separate gate or witness variable
family is allocated.

For a represented initial row, a satisfying transition block
reconstructs a valid successor frame. A checked determinacy proof
shows that the scanned bits, selected native action, full tape
update, and successor control bits are unique. Consequently,
satisfying histories with the same represented initial row have
equal assignments across all rows.
[Transition and history uniqueness](../computability/cook-levin-tableau-deterministic.elf)

Every satisfying compiled verifier formula decodes a binary
certificate from its oldest row. The input-fill and code lemmas
show that two models of the same compilation carrying the same
certificate agree on every bit of their initial rows. The history
theorem then identifies their entire assignments. Thus each
certificate has at most one satisfying extension for that fixed
verifier compilation.
[Full assignment uniqueness per certificate](../computability/cook-levin-tableau-certificate-unique.elf)

For the fixed verifier table, initial state, input, and bounds, an
exact-length binary certificate is accepted when its native run
halts within the supplied moving-time limit. The forward theorem
carries that same certificate into its satisfying assignment. The
reverse theorem carries the decoded certificate into an actual
bounded native halt. Reading the same assignment twice recovers
the same certificate.
[Exact native certificate and CNF assignment](../computability/cook-levin-tableau-bijection.elf)

The packed interface composes this correspondence with exact native
SAT certificate verification. Accepted source certificates and
accepted literal SAT assignment words are in bijection for the fixed
packed compilation. This counts distinct words across the two stages.
[Packed certificate bijection](../computability/cook-levin-packed-bijection.elf)

## Finite-menu occurrence paths

A fixed tableau for the masked finite-menu controller accepts
exactly the canonical certificates for bounded source paths. The
path-to-model and model-to-path theorems retain the same encoded
certificate at the concrete halting verifier and the same literal
SAT word at the packed tableau. One path determines one SAT word
and one SAT word determines the exact source occurrence path,
including duplicated actions at different menu positions.
[Bounded occurrence path and packed SAT word](../computability/finite-branch-tm-parsimonious.elf)

The occurrence catalog and exhaustive model census rank both
sides of the correspondence. The same source index identifies
one model index, and an equal model index identifies the same
source index. These proofs use exact source halt equality and
do not identify different menu entries with equal native actions.
[Exact source and model ranks](../computability/finite-branch-tm-parsimonious-rank.elf)

The rank correspondence materializes as a finite map. The
checked injection and surjection proofs give equality of the
original run count and the independent census of all satisfying
assignments of the fixed tableau. The count builder obtains both
censuses directly from that same packed compilation.
[Exact equality of the two counts](../computability/finite-branch-tm-parsimonious-count.elf)

The fixed single-tape reducer computes the ordinary packed word
on its native output tape within its checked polynomial clock.
Its execution witness retains the exact tableau used in that
run. The emitted-word count theorem uses that retained tableau,
so its model count is the bounded source occurrence count.
[Exact count for the native emitted word](../computability/finite-branch-tm-parsimonious-native.elf)

## Unique-extension 3-CNF

At each long-clause split, two binary guards force the fresh bit
to be the negation of the disjunction of the first two literals.
The guarded chain preserves satisfiability, determines every
fresh bit from the original assignment, and recovers the original
assignment as the exact variable suffix. For an input of S packed
bits, the guarded normalizer emits at most (16S+1)(2S+2) packed
bits and every output clause has width at most three.
[Unique assignment extension](../logic/sat-three-unique-formula.elf)
[Packed normalization and quadratic size](../logic/sat-three-unique-packed.elf)

The original and normalized assignments have independently
computed exhaustive census ranks. Their index map is injective
because restriction is unique and surjective because every
model extends and every normalized model restricts. The checked
finite cardinality argument equates the two numeric census counts.
[Equal exhaustive model counts](../computability/sat-three-unique-census.elf)

The emitted-word composition preserves the fixed native
Cook–Levin run and its exact packed CNF output. Its guarded
3-CNF normalization carries the same bounded source occurrence
count, the exhaustive normalized model census, and the quadratic
bound on normalized serialized length. The checked native
execution covers the original packed CNF emission. The guarded
normalization is a separate checked transformation of that word.
[3-CNF count for the emitted packed word](../computability/finite-branch-tm-parsimonious-three.elf)

## Signed exact-one gadgets

`logic/sat-exact-one-gates.elf` checks two Boolean gadgets for the
version of exact-one 3SAT that allows negated literals. An OR gadget
introduces an output and three slack bits. The checked truth table
computes all four values uniquely from its two input literal values.
A true pin uses three slack bits. It is satisfiable precisely when
its input literal is true, and every satisfying assignment sets all
three slack bits false.

The assignment-level OR and pin compilers in
`logic/sat-exact-one-or-box.elf` and `logic/sat-exact-one-pin-box.elf`
shift the original literal indices over the allocated cells. Their
forward and backward theorems use evaluations of the original literals
and the actual exact-one clauses on the extended assignment.
`logic/sat-exact-one-formula.elf` defines exact-one truth on
three-literal clauses and checks how truth behaves under appending
formulas and shifting indices across an assignment prefix.
`logic/sat-exact-one-compose.elf` checks the forward and backward
assembly of consecutive constraint stages.

`logic/sat-exact-one-disjunction.elf` compiles any nonempty
disjunction into a network of these OR gadgets. In
`logic/sat-exact-one-clause.elf` a pin forces its result true.
An empty clause compiles to two incompatible constraints on three fresh
variables. The clause theorems check restriction, extension, and
agreement on the whole auxiliary assignment.

`logic/sat-exact-one-cnf.elf` lifts those results to entire formulas.
Every source model extends, every target model restricts at the
original-variable boundary, and two extensions of the same source
model necessarily agree at every variable. Together with the
functionality of suffix restriction, these theorems give a bijection
of satisfying assignments for ordinary CNF, including 3-CNF, and
its compiled signed exact-one formula.
`logic/sat-exact-one-syntax.elf` checks that every emitted clause
contains exactly three literals.

`logic/sat-exact-one-size.elf` certifies the exact structural size.
An empty source clause contributes three variables and two clauses.
For a source clause of length \(w>0\), the OR stages contribute
\(4(w-1)\) variables and \(3(w-1)\) clauses, and the pin adds three
of each. The whole-formula certificate sums these budgets and counts
the clauses on the actual output. Hence a source with width at most
three adds at most eleven variables and nine clauses per input clause.
`logic/sat-exact-one-packed.elf` serializes the checked compiler result
using the ordinary packed syntax, with its header updated for the new
variable arity. The emitted clauses use exact-one semantics.

The signed exact-one census in
`computability/sat-exact-one-census.elf` enumerates both values of
every free variable. At a complete assignment it uses the checked
exact-one truth table from `logic/sat-exact-one-eval.elf`.
The census ranks all satisfying assignments, there is one assignment
per rank, and any two censuses of the same formula and frame have
the same count.

`computability/sat-exact-one-count-equal.elf` compares the ordinary
CNF census and the independent exact-one census. The checked unique
extension and restriction induce a bijection between their bounded
rank sets. The corresponding counts are equal, including for the
decoded formula certified by the packed serializer.

`computability/finite-branch-tm-parsimonious-exact-one.elf` composes
the independent census equality with the actual single-tape
Cook–Levin run for a fixed finite-menu machine. The result retains
the native ordinary packed emission and its bounded accepting-path
catalog. Its packed exact-one formula has that same model count, with
an exact clause budget and complete arity header.

## Monotone exact-one 3SAT

`logic/sat-exact-one-monotone-gates.elf` checks three positive
exact-one clauses that pin four anchors to one true and three false
bits. With a false anchor, one positive clause forces a pair of
variables to be Boolean complements. The layout in
`logic/sat-exact-one-monotone-layout.elf` interleaves one such pair
per source variable and fixes the four anchor cells. The primary
cells recover the source model, while each complement and anchor
has a unique value.

`logic/sat-exact-one-monotone-literals.elf` maps positive literals
to primary cells and negative literals to complement cells.
`logic/sat-exact-one-monotone-compiler.elf` proves that every
source model extends to a target model and every target model
projects back through that same pairing. The layout uniqueness
theorems give the bijection of assignments. The syntax and size
files check the positive-only output and its exact shape. An input
of \(N\) declared variables and \(C\) three-literal clauses produces
\(2N+4\) variables and \(C+N+3\) clauses.

`logic/sat-exact-one-monotone-distinct.elf` also checks the convention
that the three variables in a clause are distinct. Every added guard
satisfies this condition. If the signed input satisfies it, then the
whole monotone output satisfies it.

The signed exact-one compiler itself always uses distinct variables in
each emitted clause, as checked in
`logic/sat-exact-one-monotone-upstream.elf`. The composition in
`logic/sat-exact-one-monotone-from-cnf.elf` therefore takes arbitrary
ordinary CNF to monotone exact-one clauses on three distinct positive
variables. Its model correspondence applies directly to the original
ordinary formula, including uniqueness at both ends.
`logic/sat-exact-one-monotone-packed.elf` serializes the signed-to-
monotone stage and checks the arity header and exact structural size
of its decoded output.

`computability/sat-exact-one-monotone-count.elf` compares independent
complete censuses for the signed and monotone formulas. It counts
all assignments to the monotone formula's actual variables with the
same checked exact-one evaluator, including complements and anchors.
The proven pairing gives a bijection on census indices, so the two
numeric counts agree. The packed theorem ties the monotone census to
the serialized target formula.

`computability/sat-exact-one-monotone-packed-compose.elf` applies the
monotone compiler to the exact signed word retained by the previous
stage. Its result proves positivity, distinctness, the independent
model count, and the exact monotone arity and clause count. The packed
census constructors explicitly tie their target census to the same
formula that the encoder serialized.

`computability/finite-branch-tm-parsimonious-monotone.elf` retains
the actual single-tape Cook–Levin emission and its bounded accepting
path count. The two packed postprocessing certificates link that
original word to the final monotone word. They certify independent
model counts, positive clauses with three distinct variables, and
the exact structural budgets of the signed and monotone stages.

## Exact cover

`logic/exact-cover-compile.elf` compiles a monotone exact-one
formula to a finite set family represented by incidence rows. An
element is one row. Its entries are the indices of the sets that
contain it. For each variable the compiler emits four private
elements \(a,b,c,d\) and four sets whose private parts are
\(ab,cd,ac,bd\). The set with private part \(ab\) also contains
each clause element in which the variable occurs. The checked local
gadget has exactly two private covers, choosing \(ab,cd\) for true
and \(ac,bd\) for false. The private parts distinguish the four
sets even for a variable that occurs in no clause, and private parts
of different variables use disjoint elements.

The forward theorem builds a cover from a model, and the backward
theorem recovers a model from any cover. The source and target
uniqueness theorems in `logic/exact-cover-private.elf` rule out
extra choices in either direction. For \(N\) variables and \(C\)
clauses, `logic/exact-cover-size.elf` checks the exact counts
\(4N\) sets and \(4N+C\) elements. The simplicity theorem in
`logic/exact-cover-simple.elf` checks that private elements each
belong to two different sets and distinct-variable clause elements
each belong to three different sets.

### Triple-size regularization

Two checked components support a reduction to sets of size three.
`logic/exact-cover-tripling.elf` makes three copies of each universe
element, preserving exactly the original selections. Each set then
has size divisible by three. For an original set of size \(k=3r\),
use a private cycle with \(2k\) vertices. Attach each original element
to one active edge, and attach a fresh filler to each inactive
edge. Partition the fillers into \(r\) balancing triples.

`logic/exact-cover-triple-cycle.elf` checks the local constraints for
the cycle vertices and fillers. It proves that the active edges,
inactive edges, and balancing triples are all forced by the original
binary choice, and that a satisfying selection of these constraints
recovers that choice. The active mode chooses every active edge
and balancing triple. The inactive mode chooses every inactive edge.

`logic/exact-three-cover-columns.elf` verifies the transpose from
source incidence rows to complete per-set occurrence lists.
`logic/exact-three-cover-family.elf` uses those lists to assemble
an actual finite family of triples and its universe. Each active
triple names the copy of its original incident element using a
global row index. All sets incident on the same source element
therefore refer to the same three copied elements. Each cycle closes
by connecting its final inactive edge to its first vertex. Empty
source columns receive a separate six-vertex block and no real
element incidences.

`logic/exact-three-cover-semantics.elf` defines ordinary exact cover
for the emitted list of triples. It decides element membership by
comparing the actual tagged identifiers, counts occurrences among
selected triples, and requires count one for every universe element.
`logic/exact-three-cover-count-unique.elf` checks determinism of these
counts. `logic/exact-three-cover-selection.elf` links the seven
selection slots in a cycle group to the actual emitted triple list.

`logic/exact-three-cover-row-provenance.elf` checks that each source
set incidence yields exactly one matching occurrence group and
that an absent incidence yields none. The real-count, coherent, and
assembled-real files connect the groups' actual emitted triples to
source selections. For any coherent expansion of a source selection,
`x3-compiled-real-count` proves that the number of selected triples
containing each copy of an original element equals the number of
selected original sets containing that element. The proof counts
memberships in the actual emitted triples.
`logic/exact-three-cover-coherent-unique.elf` proves both directions of
uniqueness for coherent selections of the assembled family. The
source choice fixes the actual emitted triple selection, and each
coherent emitted selection determines its source choice.
`logic/exact-three-cover-private-isolation.elf` shows that a set's
private vertices cannot be covered by triples from another set's
block, even for arbitrary selections. Finally,
`logic/exact-three-cover-size.elf` checks the exact total size:
seven triples and nine private vertices per source incidence, four
triples and six private vertices per empty source column, and three
real vertices per source element.

The private-mask, private-sum, raw-cycle, and private-profile files
check the algebra of an arbitrary selected subset of a compiled
cycle. The mask is indexed by the actual triple list. For each
private query, the profile specifies exactly which of the seven
slots in each group may contribute. The closing edge's zero-wire
slot compares against the next group's row, and the last such
edge compares against the first group's row. The checked profile
sum equals the actual selected-triple count, including any suffix
contribution.

The local-equations, profile-unique, and internal files reduce the
actual count at each internal private vertex to the two choices that
can cover it, then recover the exact-one equation on those choices.
The five internal wire equations and one filler equation force the
whole seven-slot group into one of the two coherent modes.
`logic/exact-three-cover-entry.elf` checks that the actual count at
an ordinary cycle boundary forces agreement across the adjacent groups.
The private-scope file certifies private vertex membership in the
emitted universe and zero contribution from all later set blocks.

The order, group-back, adjacent-back, cycle-back, and block-scope
files connect these equations to arbitrary exact-cover witnesses.
Each occurrence row is uniquely located in the sorted source
column. From an actual cover of a nonempty set block,
`x3-nonempty-cover-back` recovers one coherent Boolean choice and
the literal suffix of the actual selection. This theorem allows
arbitrary choices in later blocks. The coverage projection theorem
can then remove an earlier set block when restricting to later
private elements.

`logic/exact-three-cover-empty.elf` verifies the actual empty-column
block by counting incidences in its emitted four triples. It recovers
one of the two exact choices from any cover. The whole-family
`x3-back-selection` theorem in `logic/exact-three-cover-back.elf`
now extracts the coherent source selection from any actual exact
cover of the compiled universe. It checks each block against the
projected private coverage and preserves the literal suffix of the
target selection through each step.

The entry-forward and private-forward files check actual coverage by
coherent selections, including the edge that closes a cycle. The
active mode covers each entry through its current active edge. The
inactive mode covers entries through their predecessor's outgoing
edge, with the first entry supplied by the last edge. The complete
private forward theorem covers both empty and nonempty blocks and
preserves all later private coverage.

`logic/exact-three-cover-source-count.elf` identifies selected-set
counts with exact coverage of simple incidence rows.
`logic/exact-three-cover-correct.elf` combines the private and
shared-element proofs. Its `x3-cover-forward` and `x3-cover-back`
theorems give a bijection between original exact covers and covers
by the actual emitted triple family. The uniqueness results for
coherent selections apply to both maps. The distinct-triples proof
checks that every emitted set has three different elements.

## Actual two-symbol reduction

`finite-branch-tm-parsimonious-binary.elf` fixes a two-symbol single-tape
table with `fps-b2-build`. For each input, `fps-b2-counted-word` pairs
the independent packed SAT census with a binary simulation of the same
ternary execution used to establish the census. Its packed output therefore
has exactly the original number of bounded accepting finite-menu paths.
`fps-b2-counted-output` exposes the actual binary halt, its decoded packed
word and exact clock, and the time bound evaluated on the physical input
frame length.

## Independent exact-3-cover census

`exact-three-cover-census.elf` independently counts and ranks the
occurrence subfamilies of a literal triple list that cover every listed
element exactly once. Its decisions use the literal triples' membership
counts. The enumeration works for arbitrary finite lists, and the
compiler supplies distinctness for each triple it emits.

`exact-three-cover-monotone.elf` gives the two directions of the model
bijection for monotone exact-one formulas with distinct variables in each
clause. `x3-mono-count-build` in `exact-three-cover-count-equal.elf`
constructs the independent census of the emitted triples at the source
model count and retains the exact triple and universe sizes.

`x3-packed-pipeline-build` in `exact-three-cover-packed-compose.elf`
starts with the ordinary packed SAT formula and its exact assignment
census. It carries the count through the signed and monotone formulas
to the independent exact-3-cover census. The returned family and
universe are literal lists from the structural compilation.

`bna-x3-word` in `exact-three-cover-shared-binary.elf` retains the
actual two-symbol halt on the shared nondeterministic source frame and
attaches the exact-3-cover instance to that halt's packed output.
The machine's polynomial runtime certifies the ordinary packed SAT
emission. The later SAT normalizations and triple-list construction
have structural compilation and size witnesses.

`fps-native-x3-word` and `fps-b2-x3-word` expose the same structural
pipeline for the native ternary and physical binary finite-menu
interfaces. In either case the run still emits its ordinary packed SAT
instance, and the triple-list result carries the exact number of
bounded accepting menu-occurrence paths.

### Exact-3-cover wire word

`exact-three-cover-wire.elf` serializes the universe list followed by the
triple list. Each list uses one for an entry and zero for its end. The
three literal elements of a triple appear in order. Every element has
four unary fields, each terminated by zero. The fields are namespace,
set, row, and slot. A real element has namespace zero and a zero set
field. Private vertices have namespace one and fillers namespace two.
Copy slots range from zero through two. Private vertex slots range from
zero through five. `xw-instance-read-unique` proves that two valid
decodings of the same word agree on the literal instance.

For an incidence instance with (N) sets and (R) rows, the serializer
has a checked cubic bound in (X=N+R). It uses at most (N(4+7R))
triples and (N(6+9R)+3R) vertices. All natural labels are at most (X).
If (E=2X+11), the bound is
`2 + X(4+7X)(1+3E) + (X(6+9X)+3X)(1+E)`, including both list
terminators. `xw-compiled-word-build` returns the exact measured
bit length with a certificate for that bound.

`xw-packed-result-build` retains the independent count in the wire
word and certifies the same cubic evaluated at eight times the sum of
monotone variables and clauses. `xw-wire-census-unique` shows that the
word determines one exact cover count. This is a structural
serialization and size bound.

`xw-packed-original-bound` in `exact-three-cover-ordinary-size.elf`
bounds the same wire length in the original ordinary packed SAT bit
length (L). It certifies the cubic above at (144L+56), using the
exact packed header and body lengths and the measured signed and
monotone compilation sizes.

`bna-x3-wire-word` retains the actual shared-frame binary SAT halt and
constructs the exact counted X3C wire word from its packed result.
`bna-x3-wire-input-bound` additionally bounds the wire length in the
physical launch size. A binary move can materialize at most one cell,
so the ordinary SAT bit length fits the sum of the checked input
footprint and the reducer's time envelope. The bound then applies the
affine scale and cubic above. The runtime theorem covers the binary
SAT reduction. The X3C serializer is a separate structural computation.

### Native assembly of staged X3C components

`jx-table` in `exact-three-cover-native-join.elf` is a fixed seven-state
single-tape machine. Its start head scans a blank separator. The universe
wire prefix is to its left, with the nearest cell at the top of the left
stack. The triple list is to its right in ordinary order, ending in an
explicit blank. The machine shifts the right list left one cell, removes
the internal separator, and stops with the head on the first cell of the
contiguous result. Exterior blank padding may remain.

`jx-x3-input-build` constructs that staging witness from the literal X3C
encoding. `jx-x3-run` proves the actual tape effect and exact clock
(N+4M+5), where (N) and (M) count the universe prefix bits and
triple list bits. `jx-x3-linear-run` certifies (4L+5) as a bound at
the actual wire length (L). The empty-instance query checks that two
list end flags become `00` in ten ticks.

The staging witness is a structural construction. This native stage
starts with the two component lists already on the tape.

`jx-x3-binary-wire` also executes the assembled stage on an actual
two-symbol tape. Its launch is the paired block encoding of the staged
tape, including the separator and both component lists. Its halt tape
decodes to the exact X3C wire. The measured clock retains the compiled
step overhead and meets (16L+20) at logical wire length (L).

### Native access to the packed SAT body

`nsh-table` in `sat-packed-single-tape-header.elf` starts at the first
bit of an ordinary packed SAT word. For arity (N), it preserves the
(N) header ones, turns the header's terminating zero into a blank
separator, and stops at the first body cell. The halt has the unchanged
body under the head. Its left stack starts with the separator, followed
by the unary arity and the producer's original exterior padding.

The exact clock is (N+2) ticks, including the stop, and is bounded by
the measured packed word length plus one. The concrete example starts
from `11010` and checks that the machine leaves the two arity ones
and body `10` on the resulting tape in four ticks.

`nsh-native-sat-project` extracts the actual ordinary Cook–Levin halt
and its exact formula header and body. `nsh-native-sat-link-run`
executes the producer and header splitter in a linked single-tape table.
Its exact clock is the producer's standalone ticks plus (N+3),
including the handoff. `nsh-binary-link-run` compiles that linked
execution to the physical two-symbol tape and retains the block-aligned
split layout and exact binary clock. The binary clock is at most four
times the linked ternary clock.

### Packed SAT body traversal

`nbs-table` traverses the body in place from the header splitter's
cursor. It preserves the bits and the arity bank below the separator.
`nbs-literal-boundary` advances from a literal entry flag across its sign
and unary index. `nbs-clause-boundary` advances from an outer entry flag
to the next outer flag. Both proofs retain the exact residual word and
take one moving tick per consumed bit.

`nbs-body-run` stops on the first exterior blank after the final outer
list flag, taking exactly the serialized body length plus one tick.
`nbs-syntax-reflect` recovers the complete lexical grammar from an actual
halt at the designated exit on blank. The typed `tab-code` witness
supplies the variable-arity bounds. The scanner itself checks the
placement of flags, signs and unary terminators. The one-literal example
checks six moving ticks and one stopping tick.

`nbs-header-body-run` joins the two fixed tables on one tape. The
body's first flag and explicit following cell make the handoff
tape-preserving. The linked halt takes exactly (N+B+4) ticks for arity
(N) and body length (B), including the extra handoff tick.

### Packed SAT literal complement

`nfl-at-literal` flips the sign of a literal in place on the ternary
single tape. It preserves the unary variable index and the unread
suffix, then stops on the next literal flag. Its proof returns the
opposite typed literal and its exact wire encoding. For a sign and
index field of length (L), the clock is (L+2), including the entry flag
and stopping tick.

`nfl-first-from-formula` starts on the first clause flag after the
arity splitter. It requires a nonempty first clause, preserves the
arity bank below the separator, and takes (L+3) ticks. The checked
example flips a positive variable-zero literal in five ticks.

`nfl-linked-from-packed` joins the arity splitter and complement
controller into one fixed table. It runs on the ordinary packed input
and produces the same final tape as the local complement proof.
For arity (N), the exact linked clock is (N+L+6), including the
handoff.

### Whole packed SAT sign complement

`naf-formula-build` pairs a formula with its elementwise literal
complement and exact encoding at the same arity and body length.
`naf-body-run` carries out this transformation in place from the
header-split cursor. It flips each sign while retaining the unary
indices, list flags, separator, and arity bank. It handles empty
clauses and an empty formula. The head stops on the first exterior
blank after the transformed body, with the transformed bits in reverse
stack order above the original arity bank. The body operation takes
exactly one moving tick per body bit and one stopping tick.

`naf-linked-from-packed` launches the fixed header splitter and
complement controller on an ordinary packed formula. It returns the
same exact output layout in (N+B+4) ticks for arity (N) and body
length (B), including the header/body handoff.

### Complement with ordinary packed output

`nar-run` rewinds the actual complemented body, restores the
separator as zero, and positions the head on the first packed bit.
It returns the exact complemented body with the original unary
arity and with blank exterior padding. The rewind takes (B+N+4)
ticks for body length (B) and arity (N), including the stop. The
arity-zero empty formula example checks restoration of its two
zero bits in five ticks.

`nar-packed-run` links the header splitter, complement, and rewind
into one native single-tape table. It accepts ordinary packed input
and supplies an ordinary packed output witness for the same arity
and body length. The total clock is (2N+2B+9) ticks, including both
handoffs. The rewind may expose an extra blank outside the word
when an adjacent blank was implicit.

### Ordinary complemented output on the two-symbol tape

`nbc-after-native` appends the fixed packed complement controller
to an actual ordinary SAT producer halt. It retains the original
launch, the exact input and output formula codes, and all phase clocks.
`nbc-binary-run` simulates that linked execution on a physical
two-symbol tape and reads the complemented packed word at the
block-aligned halt.

`nbc-shared-build` extends the fixed shared-frame SAT reducer.
`nbc-shared-word` starts the extended program on the same physical
frame as the original reduction and recovers its ordinary complemented
output and exact binary clock. It also retains the original path census
and the exact formula pairing. If (P) is the native producer's clock
polynomial evaluated at the physical input length (m), the extended
native clock is at most (3P+2m+8). The binary simulator multiplies that
bound by four. The clock proof uses the fact that a native tick adds
at most one represented tape cell, so the length of the emitted word
is at most the represented launch size plus the producer clock.

### Model count of the actual packed complement

`npc-model-forward` and `npc-model-back` map satisfying assignments by
flipping every assignment bit. `npc-assignment-inverse` checks that the
two maps recover the original assignment exactly. `npc-census-equal`
compares independent exhaustive censuses by swapping the zero and one
children of each assignment branch.

`npc-actual-count` recovers the original model census from the shared
Cook–Levin result, aligns it with the formula read by the controller,
and builds an independent census for the complemented packed word
at the actual two-symbol halt. This gives the original bounded
accepting-path count for the emitted formula.

### Native interleaved variable occurrence

`npl-run` executes one packed occurrence on a fixed two-tape machine.
The first tape starts at the sign bit. The second starts on a blank
append cursor. A source variable (i) maps to the positive target
variable (2i) or (2i+1) according to its original sign, matching the
existing `em-slot` layout. The proof preserves the input bits and
returns the exact positive-literal code written above the old output
stack. The input head stops on the first unread suffix cell.

The machine spends one moving tick per emitted bit and one tick to
stop. Thus a source field of length (C) uses (2C−1) total ticks for
a positive source sign and (2C) total ticks for a negative source
sign. The checked variable-one example emits `01110` for a negative
occurrence. This is the literal emitter stage of the monotone
compiler.

### Native interleaved clause and body emission

`npl-clause-run` starts at a packed clause's first literal-list flag.
It emits the entire rewritten clause, including its final zero, and
leaves the input head on the next outer-list flag. The target tape
remains at its blank append cursor. Existing output cells and the
unread source suffix are preserved.

`npl-formula-run` applies the same transition logic to every clause,
copying both levels of list flags and stopping on the first unread
cell after the outer zero. It covers empty clauses and empty bodies.
Both controllers return the exact code and appended span, and use
one moving tick per output bit plus one stopping tick.
`npl-exact-three-body` identifies the resulting body with the body
graph of the existing signed-to-monotone exact-one compiler. This
two-tape phase handles the body. The standalone wire header and
complement guards are subsequent emission work.

### Native enlarged arity header

`nph-run` starts at the ordinary packed input's unary arity, appends
the ordinary target header for the `em-layout` arity (2N+4), and leaves
the input head at the first unchanged body bit. It copies the original
header bits unchanged on the input tape and preserves the existing
output prefix underneath the appended header. The output head stays
at its blank append cursor for subsequent guard or body emission.

The moving clock is exactly (2N+5), followed by one stopping tick.
`nph-link-phase` passes the exact two output tapes and the explicit
termination row to the native phase linker. The arity-one example
checks the header `1111110` and the first unread source body bit.

### Native shifted anchor occurrence

`npa-run` emits the positive occurrence at index (2N+K) for any of
the four fixed anchor offsets (K) in the existing `em-layout`.
`npa-false-anchor` identifies offset zero with the false variable
designated by `em-guards`. The two-tape controller scans back over
the original unary arity, writes two ones per source one, and
returns to the unchanged body cursor. It appends the exact index
and delimiter at the target's blank cursor. When the source's left
exterior was implicit, the return leaves one explicit blank there.

The exact overhead is (3N+K+5) moving ticks and one stopping tick.
`npa-after-header` recovers the actual source and output cursors from
the native enlarged-header stage. `npa-link-phase` exports the anchor
run with its explicit stop row to the native phase linker. The
arity-one, offset-three example checks output `0111110` in eleven
moves. The result is one anchor occurrence so it can be called when
emitting any of the three fixed anchor clauses.

### Linked native anchor clauses

`naa-run` uses a fixed two-tape table to append all three shifted
anchor clauses in their original order. Each outer entry flag,
literal entry flag, positive anchor occurrence, and clause-end zero
has an exact native witness. The final output stays at the blank
append cursor, and the input head returns to its unchanged body.
An initially implicit left blank may become explicit.

The prefix is open at the outer clause boundary, ready for subsequent
body emission. `naa-prefix-close` joins it to a supplied body code
and certifies the serialization of the concatenated formula.
`naa-anchor-moves` proves the linked run takes exactly (27N+98)
moving ticks and one stopping tick. This includes twenty-three
one-move handoffs between the twenty-four constituent phases.

### One native marked complement-slot guard

A marked header replaces one of its unary ones with a zero, keeping
the original delimiter and body. The index (I) is the number of unary
ones to the left of the mark, and (J) is the number to its right, so
(N = I+J+1). `nsc-seek` moves from the body to just after the mark.
`nsc-return` returns to the body. These moves preserve the target
append tape and the original header cells.

`nsg-marked-anchor-run` counts both unary blocks and the marked
cell when writing the false anchor at index (2N). It restores the
marked source cursor, with at most one newly explicit exterior blank,
and takes (3N+5) moves plus a stop. The interior-mark example checks
the exact field `01111110`.

`nsg-guard-run` links ten fixed two-tape phases to emit one complete
monotone complement guard. Its exact packed clause contains the
positive occurrences at (2I), (2I+1), and (2N), and the input head
returns to the original body with the marker in the same slot.
The clock witness `nsg-guard-clock` adds each measured phase and
all nine handoffs. Its component sums give (6I+2J+3N+34) moves
and one stopping tick. The stage consumes an already marked source
header.

### Native slot-marker control

`nsm-init` starts from the unmarked source body cursor. It returns
to that body, with the first slot marked for a nonzero arity and
with no mark for arity zero. It preserves the target append tape and
takes exactly (2N+4) moves plus a stop. Crossing an implicit exterior
can expose one blank. The empty and marked exits have distinct
native labels.

`nsa-run` links a seek to one marker update. It restores the old
marked cell to one, marks the next position if present, and returns
the source head to its original body. At the final slot it restores
the full unary arity bank and exits at a separate clear state. Both
branches preserve the exact target append tape and take (2J+7)
moves plus a stop, where (J) is the number of slots to the right of
the old mark. The zero-arity bootstrap and last-marker clear have
concrete checked examples.

`nsr-run` links one exact guard emission to one marker update on
the emitted tapes. It preserves the appended span and retains the
clear or continue label of the update. `mfb-build` patches one
explicit native all-stop row with a tape-preserving jump. Its
checked run theorems preserve all original moving steps, retain an
earlier stopping row, or add exactly one feedback tick at the
patched row before the continuation.

`nsl-from-first` uses one fixed feedback table to emit every
slot guard from the first marked position in increasing order.
The controller returns to its own entry at each continuing verdict
and halts at the clear verdict. Its exact native trace restores the
unmarked source header and body cursor at completion. The output
remains at its blank append cursor and `nsl-close` combines its
exact guard prefix with a supplied packed suffix. The clock
`nsl-clock` measures every round and each one-tick feedback edge.
The loop starts from the positive-arity bootstrap's marked tape.
The bootstrap's zero-arity exit emits no guards.

`nbl-build` joins the native marker bootstrap and guard loop into one
fixed two-tape table. `nbl-run` starts at the unmarked source body
and appends the exact slot guards. It restores the unmarked header
and original body cursor. The zero-arity input instead halts at
the bootstrap's relocated empty exit, adding no guards and making
exactly four moves before its stop. A positive input incurs its
measured bootstrap and loop clocks plus one identity handoff move.
The selective native linker preserves all other explicit stop rows.

### Linked native monotone emission

`nap-body-plan-build` constructs the exact paired body and puts the
three anchor clauses and the slot guards in front of it. The
`em-clauses` witness identifies the paired body with the body used
by the exact-one compiler. Each stage is given the wire suffix it
will hand to the next stage.

`nap-build` links the native arity header, slot guards, anchor clauses,
and paired body into one fixed two-tape table. `nap-run` starts with an
ordinary packed exact-three formula and appends the exact complete
target word above the original output prefix. Its counted native run
includes the three one-tick handoffs. `nap-clock` retains the exact
phase sums. The target head remains at the
blank append cursor, with the output in reverse order on its left
stack.
