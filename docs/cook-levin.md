# Bounded transition tableaux and SAT

The tableau compiler takes a row width, an exact step bound, and three
CNF predicates. The initial and accepting predicates each constrain
one row. The transition predicate constrains two adjacent rows, with
the new row first. The initial predicate can leave certificate bits
free, and the transition predicate can admit multiple successors.

The compiler stacks the rows in reverse chronological order. It imposes
the initial and accepting predicates at the ends and one copy of the
transition predicate on each adjacent pair. A zero-step execution has
a single row subject to both endpoint predicates. To express acceptance
within a bound using this interface, the source transition relation
must allow an accepting configuration to keep stepping in place.

- `tab-reduce` constructs a CNF and a certificate of compilation.
- `tab-to-model` turns an accepting source execution into a satisfying
  assignment for the compiled CNF.
- `tab-from-model` splits any satisfying assignment into rows and
  reconstructs an accepting source execution.

These theorems quantify over all widths, time bounds, and choice of
predicates, including width zero. They are checked with empty LF worlds.

Load these signatures after `logic/sat-circuit-clauses.elf` and its
prerequisites, in this order.

1. [Row shapes and assignment splitting](../logic/sat-tableau-rows.elf)
2. [Constraint renaming and truth preservation](../logic/sat-tableau-rename.elf)
3. [Compilation and correctness](../logic/sat-tableau.elf)

## Formula size and bit serialization

If the row width is `K` and the step bound is `T`, the formula has
declared arity `M = (T + 1) * K`. Each clause and each literal
occurrence contributes one item. The exact item count is
`W = AcceptWeight + T * StepWeight + InitWeight`. These formulas
also apply to empty rows, empty formulas, and zero steps.

The bit encoding uses a one-bit list tag for each clause and literal
list. Each literal has a sign bit and a unary zero-based variable index
terminated by a zero. The decoder's variable arity is supplied by the
surrounding interface. `tab-serialized` constructs the CNF, its
serialization, and proof of its exact bit length and the bound
`1 + W * (M + 2)`. The bound measures bits emitted. The LF checker
does not measure runtime on a tape machine.

Load these additional signatures after the preceding three, alongside
the arithmetic prerequisites in `math/euclid.elf` and
`math/graph-finite.elf`.

4. [Exact arity and formula item count](../logic/sat-tableau-size.elf)
5. [Bit serialization](../logic/sat-tableau-bits.elf)
6. [Exact output lengths and polynomial bound](../logic/sat-tableau-bit-bound.elf)
7. [End-to-end size theorem and one-bit examples](../logic/sat-tableau-bounded.elf)
8. [Self-delimiting serialization and SAT equivalence](../logic/sat-tableau-decode.elf)

The examples check that the one-bit flip system admits an accepting
one-step run and that its zero-step formula rejects both assignments.

For a standalone bitstring, the header writes the declared arity in
unary with a zero terminator. `tab-pack-bounded` checks the total bound
`M + 2 + W * (M + 2)` including the header. The body grammar determines
both the CNF and the unconsumed suffix uniquely for a fixed arity.
`tab-to-packed-sat` and `tab-from-packed-sat` translate witnesses in both
directions between a bounded accepting run and membership of the emitted
bitstring in the language of packed satisfiable CNFs.

## Compiler traversal work

The work model counts visits to syntax nodes in a persistent representation.
Each lift adds a fresh successor above a shared variable index. Widening
walks the original index, and concatenation walks the left formula's clause
list. For a formula of weight `W`, a lift visits exactly `1 + 2*W` nodes
and shifting past a row of width `K` costs exactly `1 + K*(2 + 2*W)`
visits, including the shift's own recursion. This accounting tracks compiler
traversal work separately from the size of the generated bitstring.

With pair width `J = 2*K`, endpoint weights `I` and `A`, step weight
`B`, and history ceiling `H = I + T*B`, `tab-compiler-work` gives
the following polynomial upper bound for the complete tableau compiler.

```text
Init  = 1 + (K + 1) + (1 + I*(K + 2))
Step  = 1 + 2*(K + 1) + (1 + B*(J + 2)) + (1 + B) + (1 + K*(2 + 2*H))
Final = 1 + (1 + A*(K + 2)) + (1 + A)
Bound = Init + T*Step + Final
```

Load these signatures after the previous eight.

9. [Exact and bounded primitive traversals](../logic/sat-tableau-traversal.elf)
10. [Compiler work and the accumulated stage bound](../logic/sat-tableau-compiler-cost.elf)

The native-machine construction below verifies bounded ternary halting
and connects it to a [fixed polynomial-time reducer](#the-fixed-native-reduction).

## Native ternary traces in a finite window

A window records the native state and scanned symbol. Each side is
a fixed finite stack that extends the corresponding native stack with
explicit blanks. Internal moves pop an explicit cell and push the cell
just written. Window ticks preserve total width. At a native stop the
configuration stays fixed, so traces can be padded to any later bound.

- `cl-build-initial` constructs a window from any native configuration
  by adding the requested number of blanks on each side.
- `cl-path-forward` embeds an exact `N`-step native trace when the
  initial window has at least `N` cells on both sides. `cl-path-back`
  recovers a native trace from any in-window trace and initial alignment.
- `cl-accept-forward` embeds a native halt within `N` moving ticks
  as an accepting window path of exactly `N` steps.
  `cl-accept-back` reflects an accepting path into a native halt and
  proves that its moving tick count is at most `N`.

If the initial native stacks contain `L` and `R` explicit cells,
padding both by `N` gives a window of width `L + R + 2*N + 1`,
including the scanned cell. This is the tape footprint of the finite
simulation. A Boolean row encoding must additionally represent the
state, symbols, and head location.

Load [the window relations](../computability/cook-levin-window.elf)
and [the trace theorems](../computability/cook-levin-trace.elf) in that
order after `computability/turing.elf`. The Boolean signatures below
encode the windows and their transition and acceptance predicates.

## Local Boolean tape transitions

The finite tape window can be flattened into a chronological
left-to-right row with exactly one marked head. A move writes at that
mark and changes it to the adjacent cell. All other tape symbols and
head bits are preserved. The checked linear model rejects moves past
the ends of the window.

Each row cell has one head bit and two symbol bits. A row of `K`
cells has exactly `3*K` tape bits. The encoding uniquely determines
its row at that width. `cl-bit-motion-forward` and
`cl-bit-motion-back` connect local moves to Boolean motion in both
directions. The reverse theorem starts from a valid encoded row and
a valid symbol code, and returns a valid next row. A Boolean scan
finds the code of the symbol at the marked head.

`cl-boolean-tick-forward` and `cl-boolean-tick-back` extend this to
one complete instruction lookup and local tape tick. These judgments
retain the native control state as a natural-number index.

Load the three signatures in this order, after the native window and
trace signatures and `logic/sat.elf`.

1. [Linear rows and local instructions](../computability/cook-levin-linear.elf)
2. [Fixed-width tape bit encodings](../computability/cook-levin-row-bits.elf)
3. [Correspondence of local and Boolean tape ticks](../computability/cook-levin-bit-motion.elf)

[The guarded block compiler](../logic/sat-tableau-guard.elf) prepends
a clause of escape conditions to every clause of an instruction body.
It preserves and reflects guarded satisfaction. When the escape
clause evaluates to false, every clause of the instruction body is
forced. Load it after `logic/sat-resolution.elf`. It provides one of
the building blocks for expressing the Boolean tick as a CNF.

## Full Boolean machine traces

The full row places a one-hot control vector before the Boolean tape
bits. `cl-control-width` constructs a common width that fits both the
initial state and every instruction destination. Control states and tape
payloads are uniquely determined by any row with a valid split.

`cl-boolean-start-build` constructs the initial Boolean row and its
fixed layout from the native table, input configuration and time bound.
The layout has one bit per control slot and three bits per tape cell.
`cl-halt-to-boolean` converts a native halting derivation within the
moving-tick bound into an accepting full Boolean trace.
`cl-halt-from-boolean` reconstructs a native halting derivation with
the same bound from any accepting full Boolean trace starting at that row.

After the Boolean tape signatures and `logic/sat-tableau-rows.elf`, load
[one-hot control](../computability/cook-levin-control.elf),
[Boolean configuration packing](../computability/cook-levin-frame.elf),
and [bounded Boolean traces](../computability/cook-levin-bit-trace.elf)
in that order. The uniform CNF compilers for initialization, transition,
and acceptance are described below.

[Initial-row pinning](../logic/sat-tableau-pin.elf) constructs a CNF
with one unit clause per Boolean bit. It is satisfied by exactly the
given row and has structural weight twice the row's arity. Thus the
Boolean initial configuration built from a native instance already
has a uniform CNF endpoint. Load it after `logic/sat-tableau-size.elf`.

## Acceptance CNF for full Boolean rows

The acceptance compiler emits a guarded clause for every moving action
that could apply at a marked tape cell. It uses the one-hot control
vector to select the predicate for the current state. On a row that
represents a finite native window, satisfaction is equivalent to the
native table selecting stop. The construction emits at most three
clauses per cell and state, and each final clause has four literals.
Those counts follow from the compiler clauses. The checked acceptance
theorems concern satisfaction and reflection.

Load the following files after
`logic/sat-tableau-guard.elf`, `logic/sat-tableau-rename.elf`,
`computability/turing-determinism.elf`, and the full Boolean trace
development.

1. [CNF selection by a one-hot control code](../computability/cook-levin-select.elf)
2. [Local stopping conditions](../computability/cook-levin-stop-cell.elf)
3. [Tape-wide stopping conditions](../computability/cook-levin-stop-tape.elf)
4. [Full acceptance predicates and correctness](../computability/cook-levin-accept-cnf.elf)

The initial and accepting predicates have uniform CNF compilers.
The next stages assemble the adjacent-row transition CNF.

The transition encoding also has checked primitives for
[one-bit writes and copies](../logic/sat-tableau-update.elf),
[typed register views](../logic/sat-tableau-registers.elf), and
[whole-row write/copy masks](../logic/sat-tableau-mask.elf).
The view theorem reads the original components of a joined assignment.
The mask compiler enforces each constant write or copy, and a model
reconstructs the corresponding update. Load these in that order after
`logic/sat-tableau-rows.elf` and `logic/sat-circuit-clauses.elf`.

## Transition clauses for a fixed source state

At each candidate head position the compiler generates one guarded
action for each of the three possible scanned symbols. A move's mask
writes the old head cell, changes the neighboring marker, and copies
all other cells. One-hot destination bits are written separately.
A move off the fixed window emits an empty action clause, and a stop
copies both control and tape. `cl-motion-mask-back` assumes the input
tape is a valid encoded row. In particular, that assumption ensures
that moving right never encounters a second marker. Its result is a
Boolean motion, which preserves validity by `cl-bit-motion-back`.
The initial encoding is valid by construction.

`cl-step-tape-build` constructs the complete transition CNF for a
fixed old state. `cl-step-tape-forward` and `cl-step-tape-back` prove
that, on a valid source row in that state, the CNF agrees with a native
Boolean tick. Reflection produces a destination control code. At the
top level the suffix is the entire old tape and the skipped-head prefix
is empty. The next layer will guard these state-specific CNFs by the
old control bits.

Load these files in order after the preceding Boolean trace and CNF
developments, including `logic/sat-tableau-pin.elf`,
`logic/sat-tableau-mask.elf`, and `computability/turing-determinism.elf`.

1. [Positional motion masks and boundary tests](../computability/cook-levin-motion-mask.elf)
2. [Native action classification and mask correctness](../computability/cook-levin-case-mask.elf)
3. [Selected instruction body CNFs](../computability/cook-levin-case-cnf.elf)
4. [Head and symbol guards over variable views](../computability/cook-levin-head-guard.elf)
5. [All guarded symbol cases at one head position](../computability/cook-levin-head-cnf.elf)
6. [All head positions at a fixed state](../computability/cook-levin-step-tape.elf)

## Complete adjacent-row transition CNF

Each source state's tape formula is guarded by its old one-hot control
bit. `cl-transition-build` uniformly compiles the two-row relation,
with the new row first in the paired assignment.
`cl-transition-forward` shows the compiled CNF is true for a full
Boolean tick from a represented old row. `cl-transition-back` recovers
a full Boolean tick from any satisfying pair with a represented old
row. It assumes no validity of the new assignment. The writes and
copies reconstruct a valid code for it.

Load [old-control selection](../computability/cook-levin-step-control.elf)
and [the paired transition CNF](../computability/cook-levin-transition-cnf.elf)
after `cook-levin-step-tape.elf`.

## End-to-end native halting reduction

`cl-machine-cnf-build` takes any ternary machine, initial
configuration, and bound `N` on moving ticks and constructs one CNF.
`cl-machine-to-sat` maps a native halt within that bound to a
satisfying assignment. `cl-machine-from-sat` reconstructs a native
halting derivation and checks that its moving tick count is at most
`N`. Reflection starts at the pinned valid row and reconstructs
successive valid rows from transition satisfaction.

Load [history correctness](../computability/cook-levin-history.elf)
then [the composed reduction](../computability/cook-levin-reduction.elf)
after the paired transition compiler. The reduction includes checked
queries for an immediate halt and for an unsatisfiable zero-tick
instance whose native machine must move before halting.

This construction supplies the structured reduction used by the
polynomial-size and concrete runtime theorems below.

[The packed native reduction](../computability/cook-levin-packed.elf)
combines the same bounded halting equivalence with a self-delimiting
SAT bitstring. `cl-machine-pack` gives the exact emitted length and
the bound `M + 2 + W*(M + 2)` for final formula arity `M` and
structural weight `W`. Load it after the structured native reduction
and `logic/sat-tableau-decode.elf`.

## Certified size of the native reduction

Let `T` be the moving-tick bound, `K` the number of one-hot control
slots, `C` the number of tape cells in the chosen window, and
`J = K + 3*C` the full row width. The checked endpoint and transition
bounds count each clause and each literal occurrence as one structural
item.

| Predicate | Clause bound | Width bound | Structural weight bound |
| --- | ---: | ---: | ---: |
| Initial | J | 1 | 2*J |
| Transition | 3*K*C*(2*J+1) | 6 | 7*3*K*C*(2*J+1) |
| Acceptance | 3*K*C | 4 | 5*3*K*C |

With weights `I, B, A` bounded by the right column, the whole CNF
has arity `M = (T+1)*J` and weight at most `Cap = I+T*B+A`.
`cl-machine-cnf-size` checks those bounds and
`cl-machine-packed-size` checks the standalone bound
`M+2+Cap*(M+2)` on emitted bits.

The chosen initial window has the initial explicit native footprint
plus `2*T` cells. For a fixed native table and fixed initial state,
`K` is constant. For a variable table, the control constructor starts
at one more than the initial state and adds one more than each move
destination, so the displayed bound is polynomial in those unary
quantities too. The claim uses the numeric step bound `T`. It does
not give a polynomial in the bit length of a binary time code.

Load these files in order after the packed native reduction,
`logic/sat-circuit-size.elf`, and `logic/sat-tableau-compiler-cost.elf`.

1. [Clause and guard size arithmetic](../computability/cook-levin-size-base.elf)
2. [Native transition count and width](../computability/cook-levin-transition-size.elf)
3. [Native acceptance count and width](../computability/cook-levin-accept-size.elf)
4. [End-to-end formula and packed-output bounds](../computability/cook-levin-native-size.elf)

## Verifier reduction with free binary certificates

The verifier starts at a blank scanned cell with an empty left stack.
The right stack contains the fixed input, a blank delimiter, and a
binary certificate of independently supplied length. The compiler
chooses the layout without seeing a certificate. The initial CNF pins
the state, head, input, delimiter and padding, and gives each
certificate cell its two valid binary encodings through two XOR
clauses.

`cl-verifier-cnf-build` takes the machine, initial state, input,
certificate length and moving-tick bound. `cl-verifier-to-sat` turns
a successful certificate into a satisfying assignment.
`cl-verifier-from-sat` recovers a binary certificate of exactly the
specified length, its actual native input configuration, and a
halting derivation within the supplied bound. A verifier accepts by
halting in this interface. The designated-exit compiler below connects
verifiers whose accepting and rejecting halts are distinct.

Load [open Boolean templates](../logic/sat-tableau-open.elf) after
`logic/sat-tableau-update.elf` and `logic/sat-circuit-clauses.elf`.
Then load the following after the existing native reduction.

1. [Symbolic right tape and binary certificates](../computability/cook-levin-certificate-tape.elf)
2. [Blank padding and the marked cell](../computability/cook-levin-certificate-left.elf)
3. [Initial verifier layout and certificate recovery](../computability/cook-levin-verifier-layout.elf)
4. [Free-certificate CNF and correctness](../computability/cook-levin-verifier.elf)

## Polynomial certificate and time policies

`cl-poly-verifier-build` evaluates two natural-coefficient
polynomials on the fixed input's symbol count using the project
reduction library. One gives the exact binary certificate length
`P`, and the other gives the moving-tick bound `T`. The compiler
emits one standalone SAT word.
`cl-poly-verifier-forward` and `cl-poly-verifier-back` establish
satisfiability exactly when there is a successful certificate under
these policies.

`cl-poly-verifier-word-size` returns the two polynomial evaluation
proofs, the exact tape geometry `C = input_length + P + 2*T + 2`,
and a certified bound on written bits. For full row width
`J = K + 3*C`, the open initial condition contributes at most three
items per row bit. Thus it adds at most `J` to the weight cap for
the pinned-input construction. This gives polynomial output size for
a fixed table and initial state. It also gives the displayed bound
with variable control width `K` for a variable table.

Load the following after the free-certificate reduction, native
size signatures and `computability/poly-reduction-polynomials.elf`.

1. [Packed SAT verifier reduction](../computability/cook-levin-verifier-packed.elf)
2. [Polynomial certificate and clock selection](../computability/cook-levin-verifier-polynomial.elf)
3. [Structural formula and packed-word bounds](../computability/cook-levin-verifier-size.elf)
4. [Exact verifier geometry and composed bound](../computability/cook-levin-verifier-geometry.elf)

The fixed native construction below executes this reduction on literal input.

## Packed SAT verification

The [native packed SAT verifier](sat-packed-verifier.md) recognizes the same
standalone format emitted by the reduction. For a word of length `n`,
`sv-native-clocked-complete` and `sv-native-clocked-sound` characterize
satisfiability by acceptance on a fixed two-tape machine within `4*n+2`
ticks with at most `n` certificate bits. The formula and certificate
start on separate raw tapes.

## Designated accepting exits

The [exit compiler and native SAT interface](cook-levin-native-sat-interface.md)
allow acceptance at a designated native state. The exit compiler redirects
all other stop actions to a fresh moving sink. It preserves the final
tape and exact moving tick count of an accepting halt, and a halt of the
compiled verifier recovers a halt at the designated source state.

## The fixed native reduction

`cl-native-reducer-build` takes a ternary verifier table, its entry and
accepting states, and fixed natural-coefficient certificate-length and
time policies. It constructs one 22-tape reducer, an entry state, and
one natural-coefficient fuel polynomial before receiving an input.

For every binary word, `cl-native-reducer-word` constructs the canonical
launch, with the literal word on the first tape and every work tape
blank. It returns a halting execution within the evaluated fuel and
certifies that the ordinary binary word written on an output tape is
the canonical packed SAT formula for that same input. The execution
certificate includes the native stop tick. `cl-native-result-output`
exposes the output tape and lane as witnesses. The refined
`cl-native-reducer-word-at` and `cl-native-designated-output` certify the
fixed zero-based output lane 13.

`cl-native-literal-forward` turns acceptance of the original word into a
short guess accepted by the clocked native SAT verifier on the actual
output. `cl-native-literal-back` recovers source acceptance from such a
run. Source acceptance uses a certificate of exactly the length
prescribed by the policy and counts moving ticks against the verifier's
time policy. Together with the checked two-tape verifier, this gives
Cook–Levin for the specified native verifier model and packed SAT.

The 22-tape reducer includes a checked static one-bit example. An
optional interpreted query for a two-cell simulation example timed out.
The suite includes the corresponding static transition theorem.

Load [the fixed reducer](../computability/cook-levin-fixed-native.elf)
after the fixed-layout proof, native core placement, complete priced
writer, native initial-packet controller, and designated-output proof.
Then load [the literal-language interface](../computability/cook-levin-literal-language.elf).
The [runtime documentation](cook-levin-runtime.md) describes the phases.

The native forward selector for tape 13 starts from the ternary simulation
output and reaches the designated terminal block while preserving the encoded
contents. Its tick bound is affine in the logical tape footprint.
[Single-tape output selector](cook-levin-single-selector.md)

From that terminal block, the standalone ternary compactor erases the
remaining encoded suffix, copies the exact selected bits into one
contiguous word, and removes the encoded prefix and temporary sentinel.
The head finishes on the first bit, or on a blank for the empty word.
The run witness includes the native stop and exact phase counts.
[Compactor](../computability/cook-levin-single-output-compactor.elf) ·
[Cleanup and cost](cook-levin-single-cleanup.md)

`cl-single-literal-reducer-build` constructs the multitape-to-ternary
compiler certificate and fixes a single-tape table and polynomial
from the source verifier and policies before the input is supplied. `cl-single-literal-reducer-word`
executes the table on an ordinary binary word and returns the exact
ordinary packed SAT word with a native halting and polynomial cost
certificate. `cl-single-literal-forward` and `cl-single-literal-back`
relate the actual output to acceptance by the original verifier.
[Single-tape literal reduction](cook-levin-single-literal.md)

## Certificates with a length bound

The bounded interface allows a certificate of any length at most
`P(n)` on an input of length `n`, with a moving-tick budget `B(n)`.
Encode a certificate by appending one bit set to one and enough
trailing zero bits to reach length `P(n) + 1`. The rightmost one
marks the end of the original certificate. The fixed seven-row
decoder rejects all-zero guesses.

`cn-normalize-forward` and `cn-normalize-back` prove equivalence
with exact-length designated acceptance. The prelude removes the
delimiter and padding, rewinds to the original input, and links
to the relocated original verifier. A padding simulation
preserves that verifier's exact moving count in both directions.
The new time policy is `B(n) + 2(n + P(n)) + 8`.
[Operational normalization](../computability/cook-levin-certificate-normalization-correct.elf)

The fixed native and single-tape reducers use this normalization to
produce a packed SAT instance for the original bounded-certificate
language.
[Bounded-certificate reducer](cook-levin-certificate-normalization.md)
