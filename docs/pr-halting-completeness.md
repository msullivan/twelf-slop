# Primitive-recursive completeness of numeric halting

## Paired instances

[Paired numeric halting](../computability/pr-halting-complete.elf)
is a unary recognizer that reads a pair of a unary program code
and a scalar input, then runs the checked numeric universal
interpreter. Its positive semidecision returns zero when that
application terminates.

The uniform reducer is the primitive-recursive pairing program.
On a valid source code and an input, the forward theorem
constructs an evaluation of the reducer and acceptance of its
image from a terminating source evaluation. The back theorem
reflects acceptance of any actual image of the reducer to a
terminating source evaluation. Fixing the recognizer's code
gives a unary primitive-recursive many-one map. These reductions
apply to any recognizable set of numeric inputs.

A checked query pairs code one and input zero to give the
numeric instance two. Code one encodes the zero program.

Load `computability/pr-halting-complete.elf` after the primitive
arithmetic and enumeration signatures. The metatheorems use
the empty LF context.
