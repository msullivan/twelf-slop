# Bounded transition tableaux and SAT

The tableau compiler takes a row width, an exact step bound, and three
CNF predicates. The initial and accepting predicates each constrain
one row. The transition predicate constrains two adjacent rows, with
the new row first. The initial predicate can leave certificate bits
free, and the transition predicate can admit multiple successors.

The compiler stacks the rows in reverse chronological order. It imposes
the initial and accepting predicates at the ends and one copy of the
transition predicate on each adjacent pair. A zero-step execution has
a single row subject to both endpoint predicates. To express acceptance
within a bound using this interface, the source transition relation
must allow an accepting configuration to keep stepping in place.

- `tab-reduce` constructs a CNF and a certificate of compilation.
- `tab-to-model` turns an accepting source execution into a satisfying
  assignment for the compiled CNF.
- `tab-from-model` splits any satisfying assignment into rows and
  reconstructs an accepting source execution.

These theorems quantify over all widths, time bounds, and choice of
predicates, including width zero. They are checked with empty LF worlds.

Load these signatures after `logic/sat-circuit-clauses.elf` and its
prerequisites, in this order.

1. [Row shapes and assignment splitting](../logic/sat-tableau-rows.elf)
2. [Constraint renaming and truth preservation](../logic/sat-tableau-rename.elf)
3. [Compilation and correctness](../logic/sat-tableau.elf)

## Formula size and bit serialization

If the row width is `K` and the step bound is `T`, the formula has
declared arity `M = (T + 1) * K`. Each clause and each literal
occurrence contributes one item. The exact item count is
`W = AcceptWeight + T * StepWeight + InitWeight`. These formulas
also apply to empty rows, empty formulas, and zero steps.

The bit encoding uses a one-bit list tag for each clause and literal
list. Each literal has a sign bit and a unary zero-based variable index
terminated by a zero. The decoder's variable arity is supplied by the
surrounding interface. `tab-serialized` constructs the CNF, its
serialization, and proof of its exact bit length and the bound
`1 + W * (M + 2)`. The bound measures bits emitted. The LF checker
does not measure runtime on a tape machine.

Load these additional signatures after the preceding three, alongside
the arithmetic prerequisites in `math/euclid.elf` and
`math/graph-finite.elf`.

4. [Exact arity and formula item count](../logic/sat-tableau-size.elf)
5. [Bit serialization](../logic/sat-tableau-bits.elf)
6. [Exact output lengths and polynomial bound](../logic/sat-tableau-bit-bound.elf)
7. [End-to-end size theorem and one-bit examples](../logic/sat-tableau-bounded.elf)
8. [Self-delimiting serialization and SAT equivalence](../logic/sat-tableau-decode.elf)

The examples check that the one-bit flip system admits an accepting
one-step run and that its zero-step formula rejects both assignments.

For a standalone bitstring, the header writes the declared arity in
unary with a zero terminator. `tab-pack-bounded` checks the total bound
`M + 2 + W * (M + 2)` including the header. The body grammar determines
both the CNF and the unconsumed suffix uniquely for a fixed arity.
`tab-to-packed-sat` and `tab-from-packed-sat` translate witnesses in both
directions between a bounded accepting run and membership of the emitted
bitstring in the language of packed satisfiable CNFs.

## Compiler traversal work

The work model counts visits to syntax nodes in a persistent representation.
Each lift adds a fresh successor above a shared variable index. Widening
walks the original index, and concatenation walks the left formula's clause
list. For a formula of weight `W`, a lift visits exactly `1 + 2*W` nodes
and shifting past a row of width `K` costs exactly `1 + K*(2 + 2*W)`
visits, including the shift's own recursion. This accounting tracks compiler
traversal work separately from the size of the generated bitstring.

With pair width `J = 2*K`, endpoint weights `I` and `A`, step weight
`B`, and history ceiling `H = I + T*B`, `tab-compiler-work` gives
the following polynomial upper bound for the complete tableau compiler.

```text
Init  = 1 + (K + 1) + (1 + I*(K + 2))
Step  = 1 + 2*(K + 1) + (1 + B*(J + 2)) + (1 + B) + (1 + K*(2 + 2*H))
Final = 1 + (1 + A*(K + 2)) + (1 + A)
Bound = Init + T*Step + Final
```

Load these signatures after the previous eight.

9. [Exact and bounded primitive traversals](../logic/sat-tableau-traversal.elf)
10. [Compiler work and the accumulated stage bound](../logic/sat-tableau-compiler-cost.elf)

The remaining Cook–Levin work includes compiling native machine
instructions to row predicates, bounding the compiler's machine
runtime, and connecting the reduction to a definition of NP.
