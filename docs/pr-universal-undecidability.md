# Undecidability from the object-language recursion theorem

## Numeric halting

[The numeric halting theorem](../computability/pr-universal-halting.elf)
applies to a binary partial-recursive candidate decider. Its inputs are
a valid unary function code (e) and a scalar (x). A yes answer must
return one and provide a terminating evaluation of the actual numeric
interpreter `pr-u-universal(e,x)`. A no answer must return zero and
refute every terminating evaluation of that interpreter call.

The parameterized recursion theorem produces a unary program with its
own code (e), whose evaluation on (x) repeatedly searches the
candidate's answer at ((e,x)) for zero. Its behavior on (x=e) gives
a contradiction for either certified answer. The Twelf theorem
`pr-u-halting-no-decider` turns the candidate decider's total
correctness witness into the empty type `halting-false`.
The correctness premise applies only to valid codes.

Load `computability/pr-universal-halting.elf` after
`computability/halting-diagonal.elf` and
`computability/pr-fixed-point-checked.elf`. All checked judgments
use the empty LF context.

The strict object-language program `pr-u-halt-test` gives the positive
semidecision. It runs the universal interpreter first and returns zero
exactly when that application terminates. Its two checked directions
apply to every numeric pair of inputs.
