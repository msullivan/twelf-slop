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
