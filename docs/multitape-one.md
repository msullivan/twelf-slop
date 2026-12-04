# Embedding one tape in any positive tape arity

[The embedding](../computability/multitape-one.elf) takes an ordinary
native Turing table and any number of additional tapes. The active
tape is first in the vector. The compiled table follows the source
action on the first tape. Each branch for an inactive tape writes its
scanned symbol back and uses the stay motion. Source and target state
numbers agree, and missing rows stop in both machines.

Twelf checks total compilation in `mt-one-compile` and total
configuration embedding in `mt-one-conf-build`. For any given vector
of additional tapes, `mt-one-halts-forward` turns a native one-tape
halting run into a multitape halting run. `mt-one-halts-reflect`
reconstructs a one-tape halting run from any halting run of the
compiled table. The final configuration in both directions embeds
the single-tape result with the exact same inactive tape vector,
including explicit blank cells. The theorem applies to one tape
itself by taking the additional vector to be empty.

Load `multitape-one.elf` after `turing-determinism.elf` and
`multitape-marked-run.elf` with their prerequisites. The checked
query crosses an implicit blank on the first tape in a three-tape
machine with two nonempty inactive tapes.
