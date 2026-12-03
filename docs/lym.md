# Lubell–Yamamoto–Meshalkin counting

`lym-chains.elf` represents a permutation of the coordinates by
successively choosing a position in the remaining carrier. Its
prefixes form a maximal chain in the Boolean lattice.
`lym-prefix-build` constructs a prefix at each valid rank and
`lym-members-comparable` compares any two prefixes. Given a
certified finite antichain, `lym-member-conflict` rules out two
distinct family positions with subsets on the same chain.

Load after `sperner.elf`. [Maximal chains](../math/lym-chains.elf)
