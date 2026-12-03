# Concrete structured Cook–Levin writer

`cook-levin-emit-concrete.elf` gives the fifteen-lane launch store
and compiles the initial writer, fixed row reducer, supplied fixed
one-row transition body, acceptance writer, and header as one
program. Lane 14 holds the protected variable arity. The packet
stream in lane 4 ends at an empty stack. Lanes 9–12 hold stride,
offset, remaining rows, and cells.

`ce-concrete-launch` computes the initial formula and the exact
shift to the high row, then runs the initial writer and cleanup.
`ce-concrete-transition-plan-run` specializes the checked outer
row loop to the resulting baseline. It takes a transition schedule
and returns exact shifted transition rows and the acceptance
baseline. `ce-concrete-transition-meter` embeds an independently
certified transition cap in the common stage meter.

`ce-concrete-finish` takes the exact initial and transition runs,
their clause encodings, and their meters. It constructs the
acceptance and header runs, joins the stages, and certifies that
the resulting native word is the canonical packed verifier
reduction for the supplied layout and selected control width.
The writer takes a supplied fixed row body and exact schedule and
cost certificates for that body.

Load the concrete writer after `cook-levin-emit-controller-rows.elf`,
the four-stage pipeline, the acceptance host and its meter, the
shifted action geometry, and the canonical serialization bridge.
[Concrete writer](../computability/cook-levin-emit-concrete.elf)

`ce-concrete-lift-build` appends the seven native input and
workspace lanes to the fixed program. `ce-concrete-lift-priced`
returns their unchanged suffix at exit and preserves exact
structured counts, native tick counts, and the supplied
polynomial price. Its proof is independent of the contents of
those lanes.
[Twenty-two-lane host lift](../computability/cook-levin-emit-concrete-lift.elf)

The priced variant evaluates each stage polynomial at the raw input
length. The initial cap is (195·Width+9)(Vars+1), and the header
uses exactly 5·Vars+6 ticks. The acceptance cap uses the static
setup and per-cell coefficients of its compiled program. The
whole-writer cap adds those three polynomials, the supplied
transition polynomial, and three sequencing ticks.
`ce-concrete-finish-priced` retains this polynomial while
certifying the exact canonical packed reduction.
[Stage prices](../computability/cook-levin-emit-concrete-price.elf) ·
[Priced canonical reduction](../computability/cook-levin-emit-concrete-priced-finish.elf)

`ce-verified-program-build` computes the fixed transition body and
outer row loop from the table and control width as well as the other
writer stages. `ce-verified-exact` executes that single compiled code
from prepared runtime geometry and packet stacks. It constructs
the exact ordered rows, native packed word, and canonical reduction
at the selected width. `ce-verified-host-meter` extends the whole
execution to the twenty-two-lane native ABI.

`ce-verified-transition-price` converts a priced transition schedule
to an exact transition execution and its fixed raw-length polynomial.
The current priced interface takes that schedule as evidence.
[Complete exact execution](../computability/cook-levin-emit-verified.elf) ·
[Transition price and host extension](../computability/cook-levin-emit-verified-price.elf)

`ce-complete-policy-build` selects the fifteen-bank structured
writer and its whole-writer polynomial for a fixed verifier,
control width, certificate policy, and time policy.
`ce-complete-writer-run` consumes the prepared packet stream and
geometry, constructs its own priced transition schedule, and
returns the exact fifteen-bank execution, packed word, selected
control width, and evaluation of the fixed polynomial at the raw
input length. The native compiler can preserve the literal input
and other tapes outside this structured core.
[Complete fixed priced writer](../computability/cook-levin-emit-complete.elf)

## Static one-bit example

`cl-example-build` specializes the fixed native reducer to a verifier
that takes one right move and reaches its designated accepting exit.
The input is the literal bit `0` and the source certificate is empty.
The result relates the canonical launch tapes, the fuel policy evaluated
at input length one, and the native output tape. It also supplies an
accepting SAT guess for the same packed output word. Twelf checks the
specialization as a totality theorem, without evaluating a query that
materializes the wide native transition table.
