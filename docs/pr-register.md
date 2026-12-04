# Partial-recursive functions compiled to registers

[The register language](../computability/pr-register.elf) gives programs an
input and output register count. Register banks are arity-indexed tuples
of natural numbers. Its instructions clear, copy, discard, and increment
registers, run instructions in sequence, and preserve a register while
operating on the remainder of the bank. A local instruction evaluates a
one-result subprogram on a copy of the bank and pushes its result.
A counted loop consumes a bound and supplies each successive iteration
index to its body. An unbounded loop tests the current bank in a local
frame, exits on zero, and runs its body before trying again on a
positive result.

The compiler maps each partial-recursive function to a one-result
register program. Strict composition uses a local frame for each
argument, so each argument program sees the original inputs. Primitive
recursion initializes the accumulator with the base program and runs
the step program in a counted loop. Minimization initializes the search
index to zero and increments it whenever the test evaluates to a
positive number.

[The correctness proof](../computability/pr-register-correct.elf) shows
that every terminating source derivation gives a register execution
with the same result. Its loop invariant says the accumulator after
iteration `k` equals the source recursion at `k`, with original fixed
inputs preserved. Search preservation consumes the source proof that
each skipped candidate terminates at a positive result. Twelf checks
compiler totality and preservation for every construct, including
unbounded minimization. The checked
[reflection theorem](../computability/pr-register-reflection.elf) reconstructs
a source evaluation from any terminating compiled execution, including both
loop constructs. Together the two directions give agreement on whether
evaluation terminates and on its result. A query compiles a minimization
that skips zero and returns one, then checks preservation and reflection.
Register-to-tape compilation is a separate development.

Load the core [natural numbers](../math/nat.elf), the
[partial-recursive model](../computability/partial-recursive.elf),
the register language, preservation, and reflection in that order.

## Register control machine

[The control machine](../computability/pr-register-control.elf) handles
compound instructions by pushing typed continuation frames and dispatching
one instruction or returning through one frame at a time. A frame saves
a register, an input bank, or a reference to a pending subprogram. For a
fixed source program, the set of frame tags and referenced subprograms
is finite. The banks and continuation stack carry the unbounded state.

`rr-run-path` turns a big-step register run into a transition path that
leaves the caller's continuation intact. The
[reflection development](../computability/pr-register-control-reflection.elf)
runs a continuation interpretation backward through a finite path ending
at halt, reconstructing a big-step run. The composed theorems
`rr-compile-path` and `rr-compile-path-back` give agreement between
partial-recursive evaluation and terminating register-machine control
paths for compiled programs. The control step for copying a register
uses indexed lookup, and frame transitions treat banks as tuples.

[Determinism](../computability/pr-register-determinism.elf) proves that two
terminating runs of any structured register program on the same input
produce the same bank. Load determinism anywhere after the register
language. Load control and control reflection after the source compiler
and its preservation and reflection proofs.
