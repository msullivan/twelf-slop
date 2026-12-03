# Boolean matrices and finite relations

`math/boolean-matrix.elf` represents a finite relation by a
rectangular vector of bit-vector rows. Both dimensions are indexed.
The relational image joins the rows of all selected source elements.
Matrix multiplication applies this operation to each row of the first
matrix under the second.

`math/boolean-matrix-correct.elf` checks pointwise correctness.
Membership in a relational image is equivalent to having a selected
related source. A product entry is selected exactly when some bounded
intermediate index gives an enabled entry in each operand. The two
backward theorems return the corresponding witnesses.

Load both signatures in this order after
`math/finite-powerset-image-membership.elf`.

`math/boolean-matrix-extensional.elf` decides pointwise inclusion.
A negative result contains a bounded row and column whose bit is on
in the first matrix and off in the second.
Mutual inclusion gives LF equality of the matrices via
`bm-inclusion-antisym`.

`math/boolean-matrix-assoc.elf` proves `bm-product-associative` for
every compatible triple of rectangular matrices. An enabled entry
in either parenthesization yields intermediate bounded indices
with all three component entries enabled. The same indices build
the result entry under the other parenthesization. Mutual inclusion
then gives equality of the two product matrices.

Load the extensional and associativity signatures in that order
after `math/boolean-matrix-correct.elf`, with
`math/finite-powerset-implication.elf` already loaded.

`math/boolean-matrix-identity.elf` constructs the square diagonal
matrix at each dimension, including zero. Its enabled entries are
exactly the pairs with equal row and column indices.
`bm-product-identity-left` and `bm-product-identity-right` prove
literal equality with the original rectangular matrix when each is
multiplied by the identity of the matching dimension. Load the
identity signature after `math/boolean-matrix-assoc.elf`.

## Successor closure of a row

`math/boolean-matrix-closure.elf` grows a finite vertex set by
union with its relational image under the matrix.
`math/boolean-matrix-closure-bound.elf` uses the finite iteration
cardinality and fuel invariants to find a fixed set within at most
the number of vertices, counting strict additions.
`math/boolean-matrix-closure-path.elf` extracts paths of length
at most the number of strict additions for all selected entries.
Every finite path from the starting set ends in the fixed set.
Load these signatures in the order listed after the Boolean
matrix signatures above.

`math/boolean-matrix-transitive.elf` computes positive transitive
closure by growing each row of the input adjacency matrix.
`bm-transitive-closure-complete` accepts paths of any finite
positive length. `bm-transitive-closure-sound` extracts a positive
path of length at most the dimension. The first edge uses a member
of the seed row, so that row already has positive cardinality. The
remaining path length is bounded by the dimension minus that
cardinality. A diagonal entry is enabled exactly when a nonempty
path returns to its start.

`math/boolean-matrix-closure-examples.elf` checks the exact
closures of the empty graph, a three-vertex chain, and a
three-vertex directed cycle. It extracts a length-three path
from the first diagonal of the cycle's closure. Load the
transitive and example signatures in that order after
`math/boolean-matrix-closure-path.elf`.

`math/boolean-matrix-transitive-laws.elf` proves that the closure
contains the original matrix, contains its own Boolean square, and
is included in every transitive extension. It also proves closure
idempotence by exact matrix equality. `bm-positive-path-shorten`
constructively replaces an arbitrary positive path with a positive
path between the same vertices of length at most the dimension.
Load this signature after `math/boolean-matrix-transitive.elf`.

## Reflexive reachability and cycle decision

`math/boolean-matrix-reflexive.elf` computes reflexive-transitive
closure from diagonal singleton seed rows. Its entries correspond
exactly to finite walks, including length-zero walks. Every enabled
entry yields a walk of length strictly less than the dimension of
the matrix. For dimension zero, there are no entries to read.

`math/boolean-matrix-cycle.elf` enumerates the diagonal of the
positive transitive closure. If a bit is selected, `bm-cycle-decide`
produces a positive closed walk of length at most the number of
vertices. Otherwise the returned `bm-acyclic` certificate refutes
every proposed positive closed walk via `bm-acyclic-refute`.
The cycle witness may repeat vertices.

`math/boolean-matrix-cycle-examples.elf` checks exact reflexive
reachability for the three-node chain and the cycle decision for
the empty graph, chain, and directed three-cycle. Load the reflexive
and cycle signatures after the transitive signatures above. Load
the example signature last.

## Topological orders over bounded indices

The topological sort keeps original `fi-index` labels. It first
counts the positive successors of each vertex. In an acyclic
matrix, every edge points from a strictly larger count to a
strictly smaller one. The target's successor set is contained in
the source's, and the target itself belongs only to the latter.

`bm-topological-order-build` inserts each original index once
in descending rank order. The enumeration certificate records
insertion of the first bounded index and a recursive enumeration
of precisely the suffix. This covers isolated vertices as well
as vertices that occur in edges. The returned order also records
a position for every original vertex and checks that every edge
strictly increases positions. Ties are resolved by the insertion
order.

`bm-topological-order-refute` proves that a checked order
excludes every nonempty closed path. It composes the strict position
increases along the path. `bm-topological-order-acyclic` then
constructs the existing matrix acyclicity certificate.

After the reflexive closure and cycle signatures, load these files
from `math/` in order:

- `boolean-matrix-topology-rank.elf`
- `boolean-matrix-topology-sort.elf`
- `boolean-matrix-topology-enum.elf`
- `boolean-matrix-topology-position.elf`
- `boolean-matrix-topology-location.elf`
- `boolean-matrix-topology-check.elf`
- `boolean-matrix-topology-converse.elf`
- `boolean-matrix-topology-examples.elf`

The final signature checks the exact vertex order of the
three-vertex chain and of the isolated single vertex.
