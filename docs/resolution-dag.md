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

## Proof-free numeric certificates

The numeric checker takes a finite script of rule tags, natural-number
references, and ordered clauses over the bounded variables of the input
formula. An axiom carries its position in the original CNF. A structural
node carries one backward premise reference and its claimed conclusion.
A resolution node carries two backward premise references, two
zero-based literal positions, and its claimed conclusion. The left
occurrence must be positive and the right occurrence negative, with
equal variables. The checker deletes those exact occurrences and
compares the concatenated residuals to the claim. The caller designates
the output by its backward reference at the end of the script.

`sat-num-refutation-check` either certifies the script and empty output,
or locates the first invalid node or output. Node rejections distinguish
an invalid premise or axiom position, a missing structural literal, an
invalid pivot position, incompatible pivot polarities or variables, and
an incorrect ordered residual clause. Output rejections distinguish
a missing position and a nonempty clause. The rejection witnesses are
incompatible with certification of the same input.

`sat-num-refutation-elaborate` reconstructs the proof-bearing shared DAG
certificate. `sat-num-refutation-sound` proves that any accepted script
refutes its input CNF. `sat-num-pack-check` reuses the proof packer on an
ordinary factored resolution tree, strips the local proof terms, executes
the numeric checker, and proves it accepts the result.

After the shared DAG signatures, load these signatures from `logic/`
in order:

1. `sat-resolution-numeric-local.elf`
2. `sat-resolution-numeric-pivot.elf`
3. `sat-resolution-numeric-node.elf`
4. `sat-resolution-numeric-check.elf`
5. `sat-resolution-numeric-roundtrip.elf`
6. `sat-resolution-numeric-examples.elf`

The example signature checks the exact six-node numeric encoding of
the shared proof above, several distinct rejection cases, and the
ordered residues obtained by choosing different occurrences of a
repeated literal.

## Bit string format

The input CNF and variable arity are supplied separately. A packet is
one finite `tab-bits` word. It starts with the node count and the
output reference, both encoded as unary numbers `1^n0`. The body
contains exactly that many nodes in newest-first order. The checker
reconstructs the numeric script before checking any premise references,
which retain their original meaning as distances into the earlier
construction prefix.

| Tag | Payload |
| --- | --- |
| `0` | Axiom position |
| `10` | Premise reference, claimed clause |
| `11` | Left and right premise references, left and right literal positions, claimed clause |

Numbers in the payload use the same unary format. Clauses use the
existing tableau clause format. A list uses `0` for empty and `1`
before each literal. A literal starts with its sign, `0` for positive
or `1` for negative, followed by its unary variable number. The packed
CNF clause reader checks the declared arity. The signed literal must
refer to a variable in that arity.

`sat-wire-frame-read` decides exact framing and checks for a
malformed header, truncated node, malformed clause, or trailing bits.
The decoder has unique output, and `sat-wire-frame-roundtrip` checks
that decoding any encoded numeric script recovers exactly that script
and its chosen output. `sat-wire-check` then runs the numeric
certificate checker. It distinguishes malformed packets from correctly
framed but invalid refutations. Acceptance reconstructs an ordinary
resolution tree and excludes every model of the input CNF.
`sat-wire-pack-check` packs a resolution tree, emits its wire packet,
runs the complete checker, and retains the result.

Load the following from `logic/` after the numeric signatures and
the packed CNF verifier signatures through
`sat-packed-verifier-evidence.elf`. The example file also uses the
earlier shared resolution examples.

1. `sat-resolution-bit-fields.elf`
2. `sat-resolution-bit-clause.elf`
3. `sat-resolution-bit-node.elf`
4. `sat-resolution-bit-script.elf`
5. `sat-resolution-bit-frame.elf`
6. `sat-resolution-bit-check.elf`
7. `sat-resolution-bit-examples.elf`

The concrete packet `111001110000001000` certifies the formula
consisting of the two clauses `p` and `¬p`. The examples also check
the packed three-clause shared proof, the rejection of malformed
strings, and a well-formed packet with an invalid axiom reference.

## Symbolic workload bounds

Let `F` be the number of bits in the existing tableau encoding of
the input CNF body, `P` the number of bits in the certificate packet,
and `B = F + P`. The checked allowance for the complete packed
checker is

[
P(P+2)^2 + P + 2 + B + P(B^2 + 7B).
]

The first three terms bound framing, including malformed packets.
The remaining terms bound checking a decoded numeric certificate,
including malformed inferences and an invalid output reference.
The checker charges only the framing phase when no script decodes.

- Unary fields count exactly their consumed bits, plus the final EOF
  test on truncation. Clause framing charges the suffix-length pass
  and the streaming parser's tag, sign, and unary-index inspections.
  The declared node count is bounded by its unary encoding. Both
  successful and failed framing obey the resulting bound.
- Numeric axiom and backward-premise lookups count the visited list
  cells or the final missing-cell inspection. Pivot deletion counts
  its visits in the same way. Both are bounded by one plus the
  corresponding unary position.
- Each structural node with a valid premise scans the whole claimed
  clause for every premise literal. For clauses with (m) and (n)
  literal occurrences, its exact membership-scan count is (m(n+1)).
  Seven linear slots per node cover lookups, deletions, a pivot test,
  and reserved scans for append and ordered residual comparison.
  An append's reservation uses the original premise size, and
  comparison's reservation uses the claimed clause size.

These are symbolic counters of framing inspections, list visits, and
literal or pivot comparisons. A literal comparison is one operation
in this model. The bound excludes the costs of constructing the
dummy assignment, evaluating unary arithmetic, retaining LF evidence,
and running a particular machine implementation.

Load these signatures from `logic/` after the bit checker:

1. `sat-resolution-cost-local.elf`
2. `sat-resolution-cost-size.elf`
3. `sat-resolution-cost-arith.elf`
4. `sat-resolution-cost-node.elf`
5. `sat-resolution-cost-script.elf`
6. `sat-resolution-cost-bound.elf`
7. `sat-resolution-cost-frame-clause.elf`
8. `sat-resolution-cost-frame-fields.elf`
9. `sat-resolution-cost-frame-node.elf`
10. `sat-resolution-cost-frame.elf`
11. `sat-resolution-cost-packed.elf`
12. `sat-resolution-cost-examples.elf`

`sat-res-packed-check-cost` executes both checker phases and proves
the allowance for its returned result. The examples check exact
field and backward-lookup counts and the single EOF inspection on
an empty malformed packet.
