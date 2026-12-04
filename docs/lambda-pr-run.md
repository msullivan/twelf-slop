# Partial-recursive runner for tagged machines

[The tagged-machine runner](../computability/lambda-pr-run.elf) translates
any unary partial-recursive transition program into a unary
partial-recursive program that searches for a halt. The input is an encoded
pair. A zero tag halts and returns the payload. A positive tag passes that
payload to the transition program to obtain the next tagged pair. The
runner uses the total numeric projections from
[the pair development](../computability/lambda-pr-pairs.elf).

`db-pr-iter` uses object-language primitive recursion to compute the
tagged state after a given number of transitions. `db-pr-tag-at` reads the
resulting tag. `db-pr-runner` uses object-language unbounded minimization
on that tag, repeats the iteration for the halting index, and projects the
payload. Strict minimization requires every earlier test to terminate
with a positive tag. It therefore probes the transition program only as
far as the first halt in any successful search. The transition program
can itself be partial.

`db-pr-run` specifies finite executions directly using projection
evaluations and transition derivations. `db-pr-run-compile` constructs a
runner evaluation for each finite execution. `db-pr-run-reflect`
reconstructs a finite execution from every terminating runner evaluation
and preserves the payload. The two proofs are checked by Twelf totality
in the empty world. Reflection uses evaluation determinism to align
repeated iteration derivations at each search index.

Load after `math/nat.elf`, `partial-recursive.elf`, `tm-to-pr-code.elf`,
and `lambda-pr-pairs.elf`.
