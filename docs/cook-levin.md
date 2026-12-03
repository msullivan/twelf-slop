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

Connecting native machine instructions to the row predicates, bounding
the compiler's machine runtime, and proving NP-completeness require
further theorems.
