# Polynomial bounds and costed reductions

[Polynomial bounds](../computability/poly-reduction-polynomials.elf)
are expressions built from the input length, natural constants,
addition, and multiplication. Twelf checks total evaluation,
monotonicity, and substitution. The substitution theorem evaluates
the substituted expression at the original input length and obtains
the same value as evaluating the outer polynomial at the inner
polynomial's value.

[A reduction bound](../computability/poly-reduction-bounds.elf) records
exact input and output bit lengths, a cost, and one polynomial bounding
both the cost and the output length. `red-bound-compose` works for any
two such witnesses on consecutive bitstrings. If the first envelope is
`p` and the second is `q`, the combined envelope is
`p(n) + q(p(n))`. The actual intermediate length is at most `p(n)`,
which is why monotonicity of `q` suffices. Substitution constructs the
combined expression in the original polynomial syntax.

[Reduction certificates](../computability/poly-reduction-example.elf)
record an execution, its bound, and equality of the source and target
acceptance bits. The language presentation in this example is by
binary DFA. DFA determinism lets `red-language-map-compose` join the
two semantic witnesses at the shared word. `red-certified-compose`
constructs a certificate for the two-stage script with the sum of
the actual component costs. The bound module itself is independent of
which Turing tables perform the bitstring transformations.

[Script determinism](../computability/poly-reduction-unique.elf) proves
that any two successful executions from the same word have the same
output and tick count. The terminal blank makes the word encoding
injective. The native case uses the checked uniqueness of both the
halt configuration and its exact tick count. The sequential case
aligns the intermediate words and adds the unique stage costs.

## Native example

[The prefix transformer](../computability/poly-reduction-native.elf)
is a finite table in the existing ternary single-tape machine. A
bitstring starts under the head and ends at an explicit blank. Its left
stack is empty. The machine moves left without altering the first
symbol, writes a one, then moves back onto that one and stops. It
executes exactly three moves and one stop, for every input including
the empty word. The final head points to the prefixed word under the
same tape convention.

The map `w ↦ 1w` is a reduction from odd parity to even parity and from
even parity to odd parity. The two DFAs use the same transition table
and start in opposite states. A leading one swaps those states.
`red-odd-to-even` and `red-even-to-odd` construct execution, bound, and
acceptance witnesses for every closed word. The bound is `n + 4`,
which covers four ticks and an output of length `n + 1`.
`red-odd-through-even` uses the composition theorem to certify an
eight-tick two-stage script with two added bits.

The native tick count assumes an input already stored on tape under
the specified convention. The staged script counts both component
halts and passes the same represented word between stages. A separate
handoff or tape-copy operation would need its own bound. The generic
composition theorem concerns certified executions and their cost
model. It does not compile an arbitrary staged script to a single
transition table. The SAT development currently checks a different
cost measure, counting [Tseitin clauses and their widths](sat.md).

Load `math/graph-finite.elf`, `computability/automata.elf`, and
`computability/turing-determinism.elf` with their prerequisites.
Then load the reduction signatures in this order.

1. `poly-reduction-polynomials.elf`
2. `poly-reduction-bounds.elf`
3. `poly-reduction-native.elf`
4. `poly-reduction-example.elf`
5. `poly-reduction-unique.elf`

## Exact-cover incidence counts

`logic/exact-three-cover-source-count.elf` connects the source
assignment scan used by the exact-three-cover compiler to exact
coverage of a simple incidence row. An edge row has two distinct
positive set positions, and a triangle row has three. A scan over
the original set numbering counts one selected incidence exactly
when the assignment covers the row. The two directions return the
count derivation and the coverage derivation, respectively.

The proof partitions the count into disjoint singleton incidences,
then identifies each singleton's contribution with its source
assignment bit. The located-row theorems apply to any row located
in a simple family. The checked example goes from coverage to a
count of one and back for a triangle whose positions are listed out
of order.
