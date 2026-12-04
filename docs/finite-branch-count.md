# Counting bounded accepting runs

The catalog computes a natural number of accepting runs from a
fixed finite-menu table, configuration, accepting state, and moving
budget. A move spends one unit of budget. A stop at the accepting
address contributes one, including at budget zero. Other stops,
expired moves, and empty menus contribute zero. Each menu occurrence
contributes separately to the sum, including two occurrences with
the same native action.
[Catalog builder](../computability/finite-branch-tm-accept-count.elf)

An index strictly below the computed count recovers an accepting
path. At a menu, its range splits into the first action's count and
the remaining options' count. Following this choice also retains
proof of the index embedding into the original range.
[Unranking](../computability/finite-branch-tm-accept-rank.elf)

Every accepting occurrence path has a rank in the computed catalog.
Two ranks for the same path agree. Two paths at the same rank agree
as proof objects, including their terminal tapes and moving counts.
[Ranks](../computability/finite-branch-tm-accept-rank.elf) ·
[Uniqueness](../computability/finite-branch-tm-accept-rank-unique.elf)

Original finite-menu halts and ranked occurrence paths have checked
conversions in both directions. Each preserves the final tape, exact
moving count, and menu choices. Positive counts construct a real
accepting halt. A zero count refutes any supplied accepting halt at
that budget by ruling out its rank. Three closed queries exercise two
identical stop actions at separate menu positions and recover each
different original choice from its rank.
[Original halts and bounded decision](../computability/finite-branch-tm-accept-enumeration.elf)

A catalog with a certified global menu width `D` and moving
budget `m` contains at most `D^(m+1)` accepting paths. The proof
bounds one candidate action by `D^m`, sums over the current menu,
and uses the checked global width certificate.
[Exponential bound](../computability/finite-branch-tm-accept-count-bound.elf)

The bound is sharp for every positive `D` and every budget `m`.
A constructed finite table has `m` moving rows, each with `D`
copies of its next action, followed by `D` copies of the accepting
stop. It has a certified width bound `D` and an exact catalog
of `D^(m+1)` accepting occurrences on the blank tape.
[Attaining family](../computability/finite-branch-tm-accept-count-sharp.elf)

Raising the moving budget can only increase the count. Independently
given catalogs for the same task and budget have equal counts.
[Monotonicity and uniqueness of the count](../computability/finite-branch-tm-accept-count-monotone.elf)
