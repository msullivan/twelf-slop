# Single-tape machines over arbitrary finite alphabets

[generic-alphabet-tm.elf](../computability/generic-alphabet-tm.elf)
defines a two-way infinite single tape with an alphabet of size
`K + 1` indexed by `pr-index (nat/s K)`. The first symbol is blank.
Each explicit state has a vector of `K + 1` transitions. A missing
state halts. The two tape stacks list cells nearest to the head first
and a missing tape cell reads as blank.

Load this file after `turing.elf` and `partial-recursive.elf`.
