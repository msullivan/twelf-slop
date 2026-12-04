# Concrete runtime components for the SAT compiler

## Native output readout

`ro-table` is a concrete seven-tape ternary table. It consumes an
interleaved binary stack encoding on tape one, preserves tapes two
through six, and writes an ordinary binary word onto tape seven. The
input stack's logical contents end in an explicit blank payload.
Tape seven starts with a blank left sentinel and a blank-only right
stack. Its scanned symbol can initially be any ternary symbol.

`ro-copy-rewind` constructs the copying and rewind path in exactly
`3*n+2` moves, for a word of `n` binary bits. It finishes one cell
before the output. `ro-copy-halt` moves to the first cell and stops,
giving `3*n+3` moving ticks and one final stop. The output has an
explicit terminal blank with optional trailing blank padding. The
readout retains the single blank anchor immediately to its left.

Load [the readout controller](../computability/cook-levin-readout-table.elf)
and [its timed correctness proof](../computability/cook-levin-readout.elf)
after `register-mt-cost.elf` and `logic/sat-tableau-bit-bound.elf`.
## Linked generator and decoder

The readout remains executable when other rows follow its explicit stop.
[The linker](../computability/cook-levin-readout-link.elf) places the
decoder at addresses zero through three and shifts generator states
accordingly. It changes an explicit generator stop to one decoder
entry tick. At that entry it blanks all seven scanned cells while
preserving every head position and both side stacks.

[The composition proof](../computability/cook-levin-readout-compose.elf)
checks the complete linked runtime from a certified structured generator.
A generator that finishes with a packed binary output stack on its
first bank and an empty seventh bank yields a conventional binary output
word on the seventh tape. The moving-tick count is the weighted
structured cost plus the compiler root jump, one decoder entry tick
and the decoder's 3*n+3 moves. The final stop costs one tick. These
theorems use the encoded initial stack machine configuration.

Load the linker and composition signatures in order after the readout
and register structured cost files. These are concrete runtime
components conditional on the structured generator's evaluation and
output correctness.

## Native phase composition

`ml-link-build` constructs a single native table for two controllers
of the same arity. It relocates upstream states after downstream rows
and replaces explicit upstream stops with a one-tick handoff that
preserves all tapes and head positions. `ml-link-halts` composes
halting executions with matching tapes at the handoff and explicit
terminal rows, and counts the handoff tick.

`cl-runtime-link-build` constructs the initialization, emission, and
readout pipeline from the three tables and their entry states, before
any input is supplied. `cl-runtime-run` composes their witnessed
executions. For a packed word of length `n`,
`cl-runtime-seven-readout` supplies the readout witness on the
seven-tape layout described above.

`cl-runtime-certified` takes a designated-exit SAT reduction witness,
matching native initialization and emission executions, polynomial
bounds `i` and `e` for their moving ticks, and a readout witness for
that same packed word. It derives a bound of `i+e+3w+6` ticks including
the final stop, where `w` is the checked packed-word bound. The
witnessed output word is the one used by the existing source-to-SAT
correspondence in `cl-exit-sat-forward` and `cl-exit-sat-back`.

These theorems take the initialization and emission executions and their
bounds as hypotheses. An unconditional native polynomial-time reduction
requires fixed controllers with those executions and bounds for every
valid raw input.

Load [the native linker](../computability/multitape-sequential-link.elf)
after `register-mt-cost.elf`. Load
[the runtime composition](../computability/cook-levin-native-runtime.elf)
after the linker, readout signatures, and
`cook-levin-verifier-exit-interface.elf`.

## Literal-input single-tape simulation

`cls-build` uses the verified multitape compiler and the literal
initializer to select one ternary table for a fixed positive-arity
controller and arbitrary source entry state. `cls-run` transfers
any halting execution of that controller on a literal binary input
and blank work tapes. It gives a single-tape run on the same raw
input, the complete encoded final multitape configuration, and a
fixed polynomial in the input length from the supplied native time
polynomial. The bound includes initialization and the entry handoff.

The final tape uses the compiler's marked-block encoding. The
existing native decision reader exposes one bit. Converting the
whole packed SAT word in the designated output tape to raw
single-tape cells requires a whole-word reader.

Load [the literal-input simulation](../computability/cook-levin-single-runtime.elf)
after `poly-time-raw.elf`.

## Canonical input bootstrap

`cl-anchor-literal` adds the explicit left blank required by the
native length and packet controllers in two moving ticks. The
ordinary literal input convention already supplies the terminating
blank. The theorem matches both literal-word representations and
all three length witnesses.

`cl-boot-empty-run` and `cl-boot-blank-run` initialize a fresh work
tape as the stack encoding of the empty list or the singleton
blank, respectively. They use two and four moving ticks. Each
routine is a one-tape controller with an explicit stop row so it can
be lifted into the required tape slot and linked to the next phase.

Load [the bootstrap](../computability/cook-levin-input-anchor.elf)
after `cook-levin-policy-native-input.elf` and
`poly-reduction-native.elf`.

## Readout arity

`cl-runtime-readout-lift` uses any order-preserving placement of the
seven readout tapes among a larger tape vector. It identifies the
output lane after insertion, preserves the extra tapes, and retains
the explicit stop and exact `3n+3` moving-tick count. The emitter can
keep additional counters on those extra tapes across readout.

Load [the lifted readout](../computability/cook-levin-runtime-lift.elf)
after `multitape-inert-placement.elf` and
`cook-levin-native-runtime.elf`.

## Polynomial evaluation witnesses

`cl-rp-packed-cap-eval` turns the checked tableau geometry into a
polynomial evaluation for the packed word cap, parameterized by the
control width of the given layout. `cl-rp-compose` combines that
evaluation with the two stage budgets and the exact readout clock,
returning a `red-poly-eval` witness and a bound on the native moving
count. The polynomial is fixed once the selected control width and
both stage polynomials are fixed. The preexisting single-tape
transfer consumes this form of moving-count budget.

Load [the polynomial budget proofs](../computability/cook-levin-runtime-polynomial.elf)
after `cook-levin-native-runtime.elf` and `cook-levin-policy-geometry.elf`.

`cl-length-controller-build` constructs one native controller that
adds the input anchor, initializes a blank unary counter, and counts
the literal bits. `cl-length-controller-run` proves that the raw
word remains intact, the counter encodes its length, and the machine
takes exactly `3n+10` moving ticks followed by its explicit stop.
`cl-length-poly-exact` gives the corresponding polynomial witness.
`cl-length-controller-lift` places the input and counter tapes
among any larger ordered layout and preserves every extra tape.

Load [the linked length controller](../computability/cook-levin-native-length-chain.elf)
after the input bootstrap, runtime-lift signature, and native
length routine.

`cl-packet-pass-lift` places the native input packet writer on any
ordered pair of tapes, preserves the raw input and every extra tape,
and returns the exact updated stack spine, explicit stop, and
`27n+2` moving-count polynomial witness. Load
[the packet-pass lift](../computability/cook-levin-native-packet-lift.elf)
after the native packet writer and linked length controller.

`ml-chain-build` also accepts a nonempty sequence of fixed native
controllers and entries. Its `ml-chain-run` theorem preserves the
last explicit stopping row and matches the sum of phase moving
ticks plus one per handoff. `ml-chain-cap-check` evaluates the sum
of the supplied phase polynomials, including the handoffs, and
bounds that combined moving count. Load
[the phase-chain proof](../computability/multitape-phase-chain.elf)
after the native linker and `poly-reduction-polynomials.elf`.

`cl-ro-after-emitter` removes the need for a separate physical
readout invariant when the emitter is a compiled stack program.
From its final store encoding and an ordered selection of seven
logical banks, it constructs the exact native readout execution.
The selected store needs a packed word first and an empty last
bank. The other banks may contain any stacks. Load
[the store projection](../computability/cook-levin-readout-projection.elf)
after the runtime lift and native SAT word signature.

`cl-stack-phase` compiles an arbitrary-arity structured stack
program to a native table with a fixed entry. Given an encoded
initial store and a structured execution, `cl-stack-phase-run`
produces the native halt, final store encoding, and explicit stop
row. The moving count is exactly the structured weight plus one
for the root jump. Load
[the structured phase interface](../computability/cook-levin-structured-phase.elf)
after `register-structured-cost.elf` and the runtime lift.

`cl-er-build` links a fixed compiled emitter to its chosen packed
readout layout. Given one structured emitter run from the encoded
initial store, `cl-er-run` returns a native execution through both
phases. The moving count is the emitter's structured weight, one
root jump, one handoff, and `3n+3` readout moves. Its final state
selects an explicit stop and its output tape holds the literal word.
This linking lemma takes a structured run producing the
designated packed word and preserving an empty destination bank.

Load [the emitter phase](../computability/cook-levin-emitter-phase.elf)
after the stack phase interface and readout projection.

## Linked reduction correctness

`cl-nr-build` links the initializer with the compiled emitter and
literal readout. `cl-nr-run` starts that fixed native table on
canonical raw input and blank work tapes. Given a bounded native
initializer run and a bounded structured emitter run, it obtains the
actual literal output tape and a polynomial evaluation bounding native
moving ticks. The word on the output tape is the same word certified
by the designated-exit SAT reduction, so its satisfiability corresponds
to the original verifier reaching its accepting exit.

`cl-nr-single` transfers a timed packed-output reduction to a
literal-input single tape with its final tapes in the compiler's
encoding. The direct multitape theorem supplies the ordinary packed
output. The single-tape theorem supplies the full encoded output.

Load [the correctness interface](../computability/cook-levin-runtime-correctness.elf)
after the native emitter phase, runtime polynomials, input bootstrap,
and single-tape simulation.

## Exact clause order

The runtime writer prepends each block. It writes the shifted
initial row first, then transition rows from offset `(T-1)*J`
through zero, then the accepting row at offset zero. The header
comes last. `cl-ser-history-code` proves that this transition
schedule serializes the declarative tableau in its original order,
including all variable indices. `cl-ser-verifier-packed` combines
the exact writer relations and header into the ordinary packed
verifier-reduction witness.

Load [the numeric clause maps](../computability/cook-levin-emit-order-map.elf)
after the literal, block, and guard writer signatures, then
[the clause-order proof](../computability/cook-levin-emit-order.elf)
after the transition-row and open-header writers and verifier size
lemmas.

`cl-ser-verifier-packed-fixed` retains the exact selected control
width when connecting the emitter to the declarative reduction.
`cl-rpw-exit/at` carries that width through the designated-exit
wrapper, and `cl-nr-run-fixed` uses it in the final polynomial.
This interface lets the same width and stage polynomials apply
across every input to a fixed controller.

`cl-ro-host-place` selects lane zero as the packed source and lane
thirteen as the raw output destination in the fixed 15-bank emitter.
`cl-ro-host-plan-build` extends that selection to any number of
protected trailing banks. `cl-ro-host-place-extended` connects the
extended placement directly to the actual final emitter store.
Load [the emitter-host projection](../computability/cook-levin-readout-host.elf)
after the readout projection and initial/header host signatures.

`cl-fixed-transducer-build` compiles the concrete 15-bank writer,
seven protected lanes, the fixed initializer supplied by its table
and entry, and the native reader into one fixed 22-tape controller.
`cl-fixed-assembled-run` gives its actual run from native
initialization and priced structured writer executions, retaining
the packed word and fixed-width polynomial clock. `cl-fixed-result-build`
turns that run into a fuel-bounded native halt. The forward and back
theorems on this result give native SAT acceptance exactly when the
original source reaches its accepting exit with a valid certificate.

Load [the fixed transducer](../computability/cook-levin-fixed-transducer.elf)
after the native correctness interface, 22-bank emitter lift,
and emitter-host readout projection.


## Complete reducer on literal words

The [fixed native reducer](../computability/cook-levin-fixed-native.elf)
combines the exact native initializer with the complete priced
15-stack writer and the ordinary packed readout. The compiled native
writer preserves the seven protected tapes through inert insertion.
In particular, the preserved raw tape carries an ordinary literal word
throughout that phase.

`cl-native-reducer-build` fixes a 22-tape table and fuel polynomial from
the source verifier and policies. `cl-native-reducer-word` executes
that fixed reducer on any binary word, supplies the bit-for-bit
correspondence with the source verifier input, and returns an actual
clocked halt with the ordinary packed SAT word. The
[literal-language theorems](../computability/cook-levin-literal-language.elf)
prove both directions of the acceptance equivalence for that result.
