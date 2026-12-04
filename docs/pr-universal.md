# Numeric interpretation and Kleene's recursion theorem

[Program encoding](../computability/halting-code.elf) packs the syntax of
arity-indexed partial-recursive functions into naturals.
[Numeric specialization](../computability/pr-specialize-code.elf) computes
an encoding of a program whose first argument has been fixed.

## A partial-recursive universal interpreter

[The object-language interpreter](../computability/pr-universal-object.elf)
defines a single binary partial-recursive program `pr-u-interpreter`. Its
inputs are the numeric code of a partial-recursive program and the
numeric code of an argument tuple. Its correctness theorems apply
to any arity when the argument tuple has the encoded program's arity.
They convert derivations in both directions for every scalar result.
In particular, the interpreter terminates with a value exactly when
the encoded program terminates with that same value on those arguments.
The unary-arity entry `pr-u-universal` takes the program code and its
scalar argument directly.

The [typed continuation machine](../computability/pr-universal-machine.elf)
evaluates programs and tuples left to right. Its
[reflection proof](../computability/pr-universal-machine-back.elf)
reconstructs source evaluations from terminating runs. The
[configuration encoding](../computability/pr-universal-machine-code.elf)
assigns numeric representations to states, argument tuples, and
continuations. The
[object-language tick](../computability/pr-universal-tick.elf)
uses arithmetic and numeric dispatch, and its
[one-step correctness proof](../computability/pr-universal-tick-correct.elf)
covers all typed transitions. The tick is total on numeric inputs.
The [runner proof](../computability/pr-universal-machine-run.elf)
relates typed runs to executions of the existing numeric runner, which
uses minimization to find the first halt tag. Interpreter correctness
assumes witnesses for valid program and argument encodings.

## Kleene's recursion theorem

[The checked fixed-point theorem](../computability/pr-fixed-point-checked.elf)
builds a unary program (F) with code (e) from any unary partial-recursive
transformer (T). If (T(e)) returns a valid code for a unary program
(G), then (F(x)) and (G(x)) evaluate to the same result in both
directions. In particular, any total transformer of valid unary codes
to valid unary codes has such a fixed point.

The parameterized version needs only a binary partial-recursive
program (P). It constructs a unary (F) and a code (e) for (F)
such that (F(x)) and (P(e,x)) have exactly the same evaluation
results. This statement needs no code-preservation hypothesis. The
transformer used in its proof computes the code of (P(e,-)) by
numeric specialization.

[The specialization construction](../computability/pr-fixed-point.elf)
works for any proposed interpreter (U). It builds the binary program
(H(n,x)=U(T(s(n,n)),x)), where (s) is numeric specialization at unary
arity, and specializes (H) at its own code. The resulting (F) has code
(e), so the self-specialization inside (H) computes (e).
The verified interpreter discharges the semantic condition on (U)
when applying the construction to derive the recursion theorem.

## Additional LF results about reading codes

[The pair reader](../computability/pr-universal-pair.elf) decomposes every
positive natural into an exponent and an odd factor of the form (2y+1).
Its output is a proof of the existing prime-power pair relation. The reader
checks parity, returns (y) immediately for an odd number, and recursively
reads the positive half of an even number using a decreasing fuel bound.

[Encoding injectivity](../computability/pr-universal-injective.elf) proves
that two programs of a fixed input arity with the same code are equal.
Equal tuple codes with the same input arity determine equal tuples,
including their widths. That width recovers the input arity of the
outer function in a composition.

[The Twelf decoder](../computability/pr-universal-decode.elf) takes an
arity and a numeral. A successful call produces a well-scoped program
and a certificate that this program has the supplied code. The decoder
reads the tuple before the outer function for a composition. It has
mode checks and a concrete query. A total decision procedure for
malformed codes remains open in this decoder.

[Evaluation indexed by code](../computability/pr-universal-eval.elf)
holds when an encoding and an evaluation derivation exist. The checked
forward and back metatheorems connect this LF relation to evaluation of
any program encoded by that numeral at the arity of the argument tuple.
They also give determinism. A separate Twelf query decodes and runs the
code for unary successor.

## Loading the signatures

The load order in `sources.cfg` starts immediately after
`computability/rice-gate.elf`:

1. `pr-fixed-point.elf`
2. `pr-universal-pair.elf`
3. `pr-universal-injective.elf`
4. `pr-universal-decode.elf`
5. `pr-universal-eval.elf`
6. `pr-universal-machine.elf`
7. `pr-universal-machine-back.elf`
8. `pr-universal-machine-code.elf`
9. `pr-universal-tick.elf`
10. `pr-universal-tick-correct.elf`
11. `pr-universal-machine-run.elf`
12. `pr-universal-object.elf`
13. `pr-fixed-point-checked.elf`

All the metatheorems use the empty LF context.
