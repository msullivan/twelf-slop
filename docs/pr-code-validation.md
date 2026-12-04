# Deciding which numerals encode partial-recursive programs

For every numeric arity and program-code candidate,
`pr-code-fn-decide` returns either a program with an exact
`halting-fn-code` derivation or a rejection certificate.
The theorem `pr-code-reject-fn` turns the rejection and
any purported encoding at that arity into a contradiction.
`pr-code-args-decide` similarly validates a tuple of argument
programs and reports its width, or refutes encodings at
all widths. [Decision procedure](../computability/pr-code-check-total.elf),
[rejection soundness](../computability/pr-code-check-reject.elf)

The numeric decoder first unfolds a finite pair tree.
Every nonzero numeral decodes to a unique pair and both
coordinates are strictly smaller than the whole code.
Scope validation then recurses on the tree, checks projection
indices against arity, and obtains the required arity of a
composition head from the parsed argument count. Recursion
and minimization check their subprograms at the arities set
by their constructors. [Pair trees](../computability/pr-code-check-tree.elf),
[tag-index decisions](../computability/pr-code-check-basic.elf),
[tagged encodings](../computability/pr-code-check-tagged.elf)

The LF decoder and the object checker concern the syntax
and scope of encoded programs. The universal evaluator
covers the running behavior of those programs.
[Universal evaluation](pr-universal.md)

Successful validations of the same input agree on program
syntax or on tuple syntax and width. Rejections are exclusive
with success. Two closed queries exercise the composition
head check. One accepts a nullary zero head with an empty
argument tuple, and the other rejects unary successor in
the same position. [Agreement and examples](../computability/pr-code-check-unique.elf)

The rectangular dependency bound uses rows for code numbers
and columns for input arities. For an initial arity \(A\)
and code \(C\), width \(A+3C+1\) covers the original
cell and every grammar dependency. A smaller code can pay
for an increase of up to two in arity. Composition instead
uses the argument tuple's inferred width, which is bounded
by the tuple code. [Table capacity](../computability/pr-code-check-bounds.elf)

The object-level checker is itself primitive recursive.
It computes the entire bounded numeric table, stores both
results in each cell, and reads the requested code and arity.
`pr-code-program-valid` returns one for valid programs and
zero for invalid ones. `pr-code-tuple-width` returns the exact
width plus one for a valid tuple and zero for an invalid tuple.
Totality constructs an actual object run for each input.
The correctness theorems recover the precise encoding or
rejection from any actual run. The current table represents
all cells explicitly as packed numeric histories.
[Object checker](../computability/pr-code-check-numeric.elf),
[cell correctness](../computability/pr-code-check-table-correct.elf),
[numeric histories](pr-course-values.md)

The argument-value counter measures the arity of any raw
numeric list, returning the exact unique argument encoding.
It supports a guarded universal evaluator for arbitrary
raw input pairs. On valid inputs, the guarded evaluator
replays every source evaluation. Any actual guarded run
recovers a program and its arguments at a common arity,
together with the source evaluation at the same output.
If the program code is rejected at the measured arity,
a guarded evaluation would contradict that rejection.
[Argument arity](../computability/pr-code-arg-count.elf),
[Guarded universal evaluation](../computability/pr-universal-checked-input.elf)

## Inferring all admissible arities at once

A numeric program code has either no admissible arity,
exactly one, or every arity at or above a least value.
A single run of `pr-code-arity-infer` returns this class.
Every member of the inferred class has a scoped encoding,
and every scoped encoding belongs to the class. Tuple
inference also determines the actual width at every
admissible ambient arity.
[Inference](../computability/pr-code-arity-infer.elf),
[soundness](../computability/pr-code-arity-sound.elf),
[completeness](../computability/pr-code-arity-complete.elf)

The inferred class is unique for each numeric code. The
tuple class and structural width are also unique, including
when the tuple has no valid ambient arity. An existence
decision returns a valid program at the least admissible
arity or shows there is no admissible arity. Closed
queries exercise projection at index two, minimization with
a successor body, and recursion with a successor step.
[Class and width uniqueness](../computability/pr-code-arity-unique.elf),
[Least arity and examples](../computability/pr-code-arity-minimum.elf)

A nonempty class's least arity is at most the raw code.
The primitive-recursive object search therefore checks
only the arities from zero through that code. It returns
zero when no arity is valid and the least arity plus one
otherwise. The result certificate is recovered from any
actual run. [Endpoint bound](../computability/pr-code-arity-bound.elf),
[Numeric least-arity search](../computability/pr-code-arity-numeric.elf)

The primitive-recursive class reporter runs that search and
checks the successor of the least arity. With no least arity
it returns zero. At a least arity \(N\), it returns the pair
\((1,N)\) for an exact arity or \((2,N)\) for a lower range.
Every actual classifier run yields the inferred class and
its exact numeric encoding.
[Numeric class reporter](../computability/pr-code-arity-classify-numeric.elf)
