# Indexed binary nondeterministic machines

The two binary single-tape branches share a natural-number state and the
same tape. The literal choice bit selects a transition table for one
tick. Its action either stops or writes, moves, and chooses the next
state. [Indexed branches](../computability/indexed-tm-binary-nondeterministic.elf)

`ibn-embed-build` indexes each branch by its actual table length. An
address can be present in one branch and beyond the end of the other.
If a tick moves to such an address, the next choice bit decides whether
the run continues at the corresponding row or stops at that address.
[Table reindexing](tm-assembler.md)

| Closed-world total judgment | Result |
| --- | --- |
| `ibn-select-forward` | A raw tick lifts to an indexed tick with the same literal choice bit and exact outcome. |
| `ibn-select-reflect` | An indexed tick reflects to a raw tick with the same choice and exact outcome. |
| `ibn-halts-forward` | A raw halt lifts with the same endpoints, branch word, and moving tick count. |
| `ibn-halts-reflect` | An indexed halt reflects with the same endpoints, branch word, and moving tick count. |

The branch word includes the final stopping choice. The checked
example jumps from a one-row zero branch to a row present only in
the two-row one branch. It selects one to write and return, then
selects one again to halt. Both directions retain the numeric state
and exact tape.

Load `indexed-tm-binary-nondeterministic.elf` after
`binary-alphabet-nondeterministic.elf` and `tm-reindex-correct.elf`.
