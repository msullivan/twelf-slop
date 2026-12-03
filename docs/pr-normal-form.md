# Primitive-recursive arithmetic for normal form

[The primitive-recursive fragment](../computability/pr-primitive.elf)
certifies that a program's syntax contains no minimization. Every
certified program evaluates on every argument tuple of its arity.
The primitive-recursion case uses a separate induction on its counter.

[Bounded minimum](../computability/pr-bounded-minimum.elf) scans all
candidates strictly below its fuel. The scan returns one plus the
first successful candidate when a zero occurs, and the accumulator
starts at zero. The checked success theorem compares it with an
unbounded search from zero when the given fuel exceeds the first
successful candidate. The scan itself has a minimization-free
certificate whenever its test does.

[Primitive-recursive pair projections](../computability/pr-primitive-pair.elf)
recover the components of the project's prime-power pair code. The
input code bounds the exponent, so scanning below the code suffices
to find the first odd iterated half. The safe versions return zero
on the empty code and have a checked agreement theorem with the
earlier numeric projections for all natural inputs.

Load `computability/pr-primitive.elf`,
`computability/pr-bounded-minimum.elf`, and
`computability/pr-primitive-pair.elf` in that order. All theorems
use the empty LF context.

[The tick compiler](../computability/pr-primitive-tick.elf) rewrites the
total numeric expression grammar by substituting the bounded pair
projections. The rewrite produces a primitive-recursive syntax
certificate and preserves the result on all inputs, including
malformed state codes. Applying it to the universal interpreter's
tick yields a checked primitive-recursive tick for the continuation
machine. Load this signature after `pr-primitive-pair.elf`.

[The equality test](../computability/pr-primitive-equality.elf) uses
two directed truncated subtractions. It returns zero exactly for
equal naturals and is certified minimization-free.

[Bounded iteration](../computability/pr-normal-form-iteration.elf)
runs the primitive-recursive tick for a supplied number of rounds.
A positive tag triggers another tick. A zero-tag action remains
fixed. The forward theorem uses a halting trace to find a number of
rounds with the same result. The back theorem prepends a bounded
iteration to a halting suffix from its final action and recovers a
trace of the original runner.

Load `pr-primitive-equality.elf` and
`pr-normal-form-iteration.elf` after `pr-primitive-tick.elf`.

## Kleene normal form

[The witness predicate](../computability/pr-normal-form-test.elf)
takes three natural inputs in this order: a witness code, a program
code, and an encoded argument tuple. The witness stores a number of
iteration rounds and a claimed scalar result. The test returns zero
exactly when the iteration at that bound has a zero tag and its
payload equals the claimed result. The forward theorem obtains an
accepted witness from a terminating numeric trace. The back theorem
recovers a terminating trace from an accepted witness and identifies
its result with the witness payload.

[The normal-form theorem](../computability/pr-normal-form.elf)
constructs a fixed unary primitive-recursive decoder `U` and a fixed
ternary primitive-recursive test `T`. It certifies both as
minimization-free. For every source partial-recursive program of
finite arity, let `c` encode its syntax and let `a` encode an argument
tuple of that arity. The following binary object program evaluates
to exactly the source result, including agreement on termination:

```text
U(least w such that T(w, c, a) = 0)
```

The least witness exists for every terminating source evaluation.
The proof uses totality of the primitive-recursive test to turn any
accepted witness into a successful search from zero. The decoder
receives only the least witness, and the program uses just one
unbounded minimization. The universal interpreter and the normal
form also agree in both directions on arbitrary numeric inputs.
Agreement with an encoded source function uses program and tuple
encoding witnesses.

Load `pr-normal-form-test.elf` and `pr-normal-form.elf` after
`pr-normal-form-iteration.elf`.
