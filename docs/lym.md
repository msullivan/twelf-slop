# Lubell–Yamamoto–Meshalkin counting

`lym-chains.elf` represents a permutation of the coordinates by
successively choosing a position in the remaining carrier. Its
prefixes form a maximal chain in the Boolean lattice.
`lym-prefix-build` constructs a prefix at each valid rank and
`lym-members-comparable` compares any two prefixes. Given a
certified finite antichain, `lym-member-conflict` rules out two
distinct family positions with subsets on the same chain.

Load after `sperner.elf`. [Maximal chains](../math/lym-chains.elf)

`lym-visits.elf` decides whether a closed subset lies on a given
permutation chain. A successful result gives the prefix derivation.
A missed visit certifies the first chosen coordinate that falls
outside the subset before its weight is exhausted.
[Visit decisions](../math/lym-visits.elf)

`lym-orders.elf` enumerates permutation chains by taking every
first coordinate, in coordinate order, and recursively enumerating
the remaining choices. `lym-enumerate` certifies that the resulting
list has length N factorial. In `lym-flags.elf`, a subset of rank K
certifies exactly K present first choices.
[Factorial enumeration](../math/lym-orders.elf) ·
[First-choice masks](../math/lym-flags.elf)

`lym-tallies.elf` counts visits to a fixed subset over a list of
orders. An absent first coordinate contributes zero for a nonempty
subset. A present first coordinate contributes the smaller visit
count after deletion. These counts add over adjacent blocks.
`lym-canonical-tally` proves the resulting count is K! (N-K)!.
An empty subset appears on every chain, and a nonempty subset has
K blocks with the same smaller weight.
[Visit tallies](../math/lym-tallies.elf) ·
[Exact weights](../math/lym-weights.elf)

`lym-cover.elf` combines visit tallies across members of an
antichain. Each marked chain carries a visit witness, and the
antichain certificate makes the sets of marked chains disjoint.
The merged tally is therefore bounded by the number of chains.
[Antichain coverage](../math/lym-cover.elf)

`lym-denominators.elf` verifies that each visit count is
K! (N-K)! and that multiplying it by the corresponding binomial
coefficient gives the positive common denominator N!.

`lym-inequality` takes any closed certified antichain in the
N-dimensional Boolean lattice and constructs a numerator, a
positive factorial denominator, and evidence that the numerator
is at most the denominator. The sum certificate records the
binomial coefficient for every subset and shows that its weight
divided by the common denominator equals the reciprocal of that
coefficient. The example with two incomparable subsets of ranks
one and two has numerator four over six. The empty carrier's
one-member antichain gives equality.
[Denominator arithmetic](../math/lym-denominators.elf) ·
[LYM inequality](../math/lym.elf)
