# Shared resolution certificates

A certificate lists resolution nodes in construction order. An axiom lists
the zero-based position of a clause in the input CNF. A derived node
references an earlier node by its distance from the current end of the
prefix. Zero refers to the newest earlier node. A structural node cites one
premise and a resolution node cites two, so several consumers can refer to
the same producer.

A derived node carries local LF evidence for its structural clause rule or
pivot step. Twelf typechecks that evidence. The executable checker verifies
the numerical references, including their range and the exact ordered
clauses they select. A caller specifies which stored node should conclude
the refutation. That node must contain the empty clause.

## Checked results

Each totality declaration uses the empty LF world.

| Declaration | Inputs | Checked output |
| --- | --- | --- |
| `sat-dag-check` | A finite script for a bounded CNF | A trace or evidence of an invalid node |
| `sat-dag-check-conflict` | A valid trace and a rejection for the same script | A contradiction |
| `sat-dag-trace-sound` | A valid trace and a model of the original CNF | Truth of all stored clauses in that model |
| `sat-dag-refutation-check` | A script and an output position | A verified empty-clause certificate or evidence of script or output failure |
| `sat-dag-refutation-sound` | A verified certificate and a model of the original CNF | A contradiction |
| `sat-dag-pack-refutation` | Any factored resolution refutation | A verified trace, its empty-clause reference, and evidence that the trace has no duplicate clauses |
| `sat-dag-read` | A verified trace and a node reference | An ordinary factored resolution tree for that node |
| `sat-dag-count` | A script | Its number of nodes, number of axiom nodes, and number of backward premise edges |
| `sat-dag-count-trace` | A valid trace and its counts | Evidence that its clause list has the stated number of nodes |

The packer visits an ordinary proof tree with a cache of earlier clauses. If a
conclusion already has an identical stored clause, the packer returns that
node's reference. Otherwise it appends the new inference, then shifts old
references as needed when forming later nodes. Sharing uses exact clause
equality, including literal order and multiplicity. The raw checker also
accepts valid scripts with repeated clauses.

For the CNF with clauses `p`, `¬p ∨ q` and `¬p ∨ ¬q`, the ordinary
refutation uses the premise `p` twice. The executable example checks a
packed certificate with six nodes, three axioms, and six premise edges.
Both derived units cite the same stored `p` node. Other examples reject
a reference outside the prefix, a reference to the wrong clause, and an
output position that names a nonempty clause.

## Load order

Load these signatures after
[`sat-resolution-structural.elf`](../logic/sat-resolution-structural.elf).

1. [`sat-resolution-dag-index.elf`](../logic/sat-resolution-dag-index.elf)
2. [`sat-resolution-dag-compare.elf`](../logic/sat-resolution-dag-compare.elf)
3. [`sat-resolution-dag-node.elf`](../logic/sat-resolution-dag-node.elf)
4. [`sat-resolution-dag.elf`](../logic/sat-resolution-dag.elf)
5. [`sat-resolution-dag-sound.elf`](../logic/sat-resolution-dag-sound.elf)
6. [`sat-resolution-dag-cache.elf`](../logic/sat-resolution-dag-cache.elf)
7. [`sat-resolution-dag-pack.elf`](../logic/sat-resolution-dag-pack.elf)
8. [`sat-resolution-dag-count.elf`](../logic/sat-resolution-dag-count.elf)
9. [`sat-resolution-dag-examples.elf`](../logic/sat-resolution-dag-examples.elf)
