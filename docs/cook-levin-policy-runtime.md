# Executable Cook–Levin input preparation

The fixed stack programs in `cook-levin-policy-eval.elf` evaluate any
fixed natural-coefficient polynomial on a unary input length. The
program syntax depends on the polynomial and is independent of the
runtime input. `cp-policy-run` proves that evaluation pushes the
number-theoretic result and preserves the input counter.

`cook-levin-policy-geometry.elf` applies this evaluator to the
tableau geometry. `cp-width-eval` uses the existing source-layout
equations to identify the width polynomial. `cp-geometry-run`
initializes six banks with the row offset `T*J`, row width `J`,
and countdown `T`, each in blank-terminated unary notation. The
same file defines the total arity polynomial `(T+1)*J`.

`cook-levin-policy-native-input.elf` gives a fixed native two-tape
machine that computes the unary length directly on binary input.
It restores the input tape and head and writes the length in the
stack compiler's tape representation. Its exact cost is `3n+3`
ticks including stop.

`cook-levin-policy-native-packets.elf` uses a second fixed native
two-tape machine to translate literal input cells into three reversed
pin packets per input bit, appending the packets to a supplied
nonempty encoded stack. It restores the literal tape and head and
uses exactly `27n+3` ticks including stop. Both native routines
use a blank anchor to the left and an explicit terminal blank.

The exact step counts here cover the two native passes. The
polynomial arithmetic and geometry theorems establish execution
and results in the structured stack semantics.

The packet-bank program writes the fixed control prefix, left blank
margin, and marked head before the native input pass. Its suffix
program writes the delimiter, the certificate slots, and the right
blank margin. `cp-open-layout-execute` constructs the three execution
witnesses from a literal input, three supplied unary counters, and
the existing layout. Its resulting `ce-open-template` witness is the
format consumed by the initial-row emitter.

`cp-policy-budget-build` and `cp-geometry-budget-build` compile a
fixed polynomial for the exact structured instruction count.
`cp-policy-priced` and `cp-geometry-priced` attach its evaluation
and the corresponding `rg-structured-cost` evidence to the same
executions that produce the unary values. The cost includes
assignment-copy loops, arithmetic, counter transfers, and cleanup.
The weighted count supports the existing stack-to-native timing
bridge.

`cp-open-prefix-priced` and `cp-open-suffix-priced` count the
structured packet-setup runs as well. With fixed control width
`K`, their exact counts are `8K + 26T + 27` and
`18P + 26T + 27`, respectively.

`cp-subtract-left-placed` and `cp-subtract-right-placed` implement
bounded unary subtraction on any two selected stack banks, in
either direction. A proof of `subtrahend + difference = minuend`
ensures there are enough cells to remove. The routine consumes the
subtrahend to blank and counts exactly `2*subtrahend + 1`
structured instructions.

`cp-transfer-left-placed` and `cp-transfer-right-placed` send a
measured unary prefix between chosen active banks, strip its source
delimiter, and preserve other banks in `2*n+3` instructions.
`cp-export-build` compiles a policy and its transfer to a reusable
workspace. `cp-export-placed` uses that workspace to evaluate into
an earlier selected target bank, preserving the input length and
restoring the scratch banks. It returns the exact fixed polynomial
price for the calculation and transfer together.

`cp-geometry-export-placed` initializes `J`, `T*J`, and `T`
in that order on three selected early banks. Its six later work
banks are reusable and the source input length remains in place.
The other active compiler banks can keep their existing data,
including the packed output and scratch registers used by the
emitter.

`cp-cell-geometry-placed` extends the priced setup with the
immutable tape-cell count `C`. The four ordered outputs are
`J`, `T*J`, `T`, and `C`, intended for head-controller banks
9–12. The same six work banks and unary input length are restored.

`cg-native-init-run` links the four-move boot, native length
controller, and priced geometry arithmetic on eleven active tapes.
Its initial tape order places the literal input after the four
destination lanes. All work tapes start physically blank. Its final
encoding contains `J`, `T*J`, `T`, and `C` in the first
four lanes, the anchored literal input, and the measured unary
length followed by the reusable workspace. Its returned polynomial
bounds the complete execution including the two phase handoffs,
compiler overhead, and final stop. Compilation takes the checked
structured-to-native table witness for the fixed arithmetic program.

The fixed relocation controller `cf-launch-run` moves a canonical
binary literal from the first tape to a fresh second tape and
initializes the first as an encoded blank output register. The
copy has the original nil-left representation, including the
terminal blank. Clearing the source may leave explicit blank right
padding, which the output register encoding allows. The linked
controller uses exactly `2n+7` ticks including its handoff and stop.

`cg-front-run` takes the literal on the first tape, with all others
physically blank. It links relocation, output-register boot, and the
native geometry initializer. Its output retains a `red-word-stack`
witness for the exact original word on the anchored literal tape.
`cg-front-placed-run` embeds that same
fixed controller in a larger host while preserving its count, output
encodings, and all unselected tapes.

`ch-controller-run` specializes this front end to the transition
controller's 21 physical tapes. It boots banks 1–8 and 13 in their
agreed mixture of unary blanks and empty scratch stacks, in four
parallel moves. The canonical input starts on bank zero, the
initialized output stays on bank zero, (J,TJ,T,C) occupy 9–12, and
the anchored raw input is on bank 14 with unary length on bank 15.
The final native polynomial bound includes this boot and handoff.

`ct-transition-entry` extracts the exact register encoding of the
transition compiler's first fourteen tapes from the initialized
host. It supplies the four geometry stacks and a placement proof
preserving the seven later tapes.

`cp-packet-counter-placed` fills the three initial-template
counters with `T`, `P`, and `T` from the retained unary source
length. It initializes the formerly empty right-margin bank,
preserves all other banks, and returns the exact structured cost.

`cp-native-input-packets-padded` also accepts arbitrary explicit
blank right padding on the input packet stack, as supplied by a
prior compiled stack phase. It checks the same reversed packet
sequence and preserves the same `27n+3` tick count.

The initial-row packet initializer uses 22 native lanes. The
geometry front end retains an anchored copy of the literal in lane
15 and its unary length in lane 16. It leaves geometry in lanes
9–12 and reserves lane 14 for the packed header's arity.

`ip-pre-run` begins the formula output with its terminating
zero bit and prepares the fixed control, left margin and head
packets on lane 4. It fills the certificate and right-margin
counters and computes the protected header arity `(T+1)*J`.
The native reversed copy uses the packet lane before the raw
input lane. `ip-packet-native-run` preserves the raw literal and
all other lanes and counts exactly `27n+2` moves.

`ip-post-run` appends the certificate slots and right margin,
clears the right-margin scratch lane and leaves another unary
copy of `(T+1)*J` on lane 1 for the initial-row writer. These
structured programs each supply a checked polynomial bound on
their structured step count.

`ip-init-build` builds one fixed native table and entry from the
verifier's control width and state and the two polynomial policies.
`ip-init-run` executes that table from the canonical literal launch,
returns an explicit stop and counted halt, and bounds all five
phases and their four handoffs by a polynomial in the raw length.
The returned `ip-ready` witness relates the encoded tapes to the
verifier's initial template and its exact row and tape dimensions.
The ready witness retains the exact raw-word encoding on the
protected tape, the source verifier's same-bit input stack, and
the canonical launch tapes indexed by the original literal.
