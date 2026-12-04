# Enumerating and counting original general CFG derivations

`gq-original-enumerate` takes a finite general grammar, its epsilon seed list, a nonterminal, and a fixed yield. In the bounded case it returns a list of actual original LF derivations. `gq-finite-enumeration-cover` proves literal membership of every original derivation, including its selected production occurrence, epsilon seed position, and exact yield joins. In the unbounded case it returns a productive cycle.

`gq-original-count` counts distinct **rule-occurrence trees** in the finite case. The code records the nonterminal at each node, the original slot of the rule used at that node, and the ordered RHS children. Epsilon nodes record their original seed slot, and terminal leaves record their letter. Yield-join proof terms are omitted from the tree code. Two identical rules in different production slots give different trees, as do two occurrences of the same epsilon seed. The earlier [CNF labeled-tree counter](cfg-parse-tree-count.md) uses its own labeling convention.

The finite result contains a duplicate-free catalog with exactly the returned number of entries. `gq-counted-occurrences-rank` locates the code of any original derivation. `gq-counted-occurrences-unrank` recovers an original derivation that realizes the tree at a chosen rank. `gq-counted-occurrences-unique-rank` proves that two ranks for one code are equal. The unbounded result gives codes of arbitrarily large weight through `gq-unbounded-occurrence-code`. The weight is exactly the number of original production applications and is unique for each code.

The enumerator consumes one unit of fuel at a nonterminal application. It scans original rule rows, traverses every original RHS atom in order, and enumerates all exact joins, including joins with an empty component. A verified production-count cap from the [productive-cycle decision](cfg-productive-cycles.md) supplies sufficient fuel. This implements a finite proof search and catalog construction with Peano bounds. It does not establish a complexity bound or a correspondence between the numbers of source and normalized grammar derivations.

Load after `cfg-derivation-multiplicity.elf`, `cfg-tree-numbering-members.elf`, and the general CFG productive-cycle support.

1. `computability/cfg-original-lists.elf`
2. `computability/cfg-original-seed-enum.elf`
3. `computability/cfg-original-enumeration.elf`
4. `computability/cfg-original-enum-alignment.elf`
5. `computability/cfg-original-enum-cover.elf`
6. `computability/cfg-original-finite-enumeration.elf`
7. `computability/cfg-original-occurrence-code.elf`
8. `computability/cfg-original-occurrence-weight.elf`
9. `computability/cfg-original-occurrence-catalog.elf`
10. `computability/cfg-original-count-examples.elf`

The checked examples distinguish duplicate epsilon and terminal rules, count an absent word as zero, report a unit cycle, and count a three-atom RHS with two epsilon children.

## Ranking exact original derivations

`gq-tree-code-injective` proves that equal occurrence codes from the same grammar and epsilon seed list determine equal LF derivations. The nonterminal and original slots determine the exact rule choices. The child derivations determine their yields, and the two child yields determine the exact join proof. Thus the catalog's code count also counts exact original LF derivations.

`gq-derivation-rank` takes an original derivation directly. `gq-derivation-unrank` recovers the exact derivation at a finite rank. `gq-derivation-rank-unique` and `gq-derivation-unrank-unique` give the two directions of the bijection.

After the sources above, load `computability/cfg-original-occurrence-injective.elf` and `computability/cfg-original-derivation-rank.elf`. Then load `computability/cfg-original-derivation-rank-examples.elf` to check a round trip through the ternary-rule catalog with both original yield joins intact.
