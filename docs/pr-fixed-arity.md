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

## The arbitrary-arity recursion theorem

[The fixed-point construction](../computability/pr-fixed-point-arity.elf)
takes (n) and a unary partial-recursive code transformer (T).
It constructs an (n)-ary program (F) and its code (e). If
(T(e)) returns a valid code for an (n)-ary program (G), the
conversion theorems show that (F) and (G) compute the same
partial function on all (n)-tuples. The construction specializes
the first input of its diagonal body at that body's own code.
The remaining scalar inputs are passed through the tuple packer.

The parameterized statement takes any ((n+1))-ary program (P)
and constructs (F) and (e) such that, for every tuple (ec x),
both of these applications have exactly the same results:

```text
F(x₁, …, xₙ)
P(e, x₁, …, xₙ)
```

This statement needs no separate hypothesis on the validity of a
transformer's output. The transformer is the numeric specializer
for (P), and its result is a code for (P) with the first input
fixed at (e). It includes (n=0), where the tuple is empty.

Load `computability/pr-fixed-point-arity.elf` after
`computability/pr-universal-arity.elf`.
