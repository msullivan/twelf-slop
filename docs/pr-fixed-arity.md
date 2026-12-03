# Specialization and fixed points at arbitrary arity

## Packing scalar arguments

[The tuple packer](../computability/pr-universal-arity.elf)
constructs a primitive-recursive object program for every finite
arity (n). Its scalar inputs are the (n) arguments in order,
and its numeric output is their encoding for the universal
interpreter. The nullary program returns the empty tuple code.

The shifted packer ignores a leading scalar and packs the following
(n) arguments. Composing the shifted packer with the numeric
interpreter gives a flattened application whose first argument is
the program code. The forward and back theorems convert source
evaluations and flattened universal evaluations in both directions,
with the same result, for every valid source code of arity (n).

Load `computability/pr-universal-arity.elf` after
`computability/pr-primitive.elf` and
`computability/pr-universal-object.elf`.
All checked theorems use the empty LF context.
