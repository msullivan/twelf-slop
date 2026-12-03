# Binary nondeterministic single-tape machines

A machine has two finite transition tables over the usual ternary
single tape. At each tick, a binary choice selects the corresponding
table's action at the current state and scanned symbol. A missing row
behaves as it does in the deterministic model and stops. Acceptance
requires a halt at the designated accepting state.
[binary-nondeterministic-tm.elf](../computability/binary-nondeterministic-tm.elf)

A literal choice word lists the selected bits in execution order,
including the bit selecting the final stop. The total replay function
distinguishes an exact halt, running out of choices before a stop, and
stopping while choices remain. For a fixed configuration and choice
word, two replay derivations have the same result.

The certificate theorems recover the exact chosen ticks from a
successful replay, and record the exact trace of any nondeterministic
halting run. A run with `k` moves has a trace of `k+1` bits. Under
a moving bound `B(n)`, an accepting run on the canonical binary tape
exists exactly when a literal choice certificate of length at most
`B(n)+1` replays to that accepting state and consumes its entire word.
[binary-nondeterministic-certificates.elf](../computability/binary-nondeterministic-certificates.elf)

The fixed two-tape verifier puts the original machine tape on lane zero
and a literal choice word with an explicit final blank on lane one.
Its launch state is the original address plus two. Each source move
updates the original tape and advances the choice tape by one bit.
The branch bit selecting the designated source stop moves the machine
to state one, where it checks that the next cell on the choice tape
is blank. A successful run with `k` source moves has exactly
`k+1` native moves followed by one stopping tick.
[binary-nondeterministic-native-forward.elf](../computability/binary-nondeterministic-native-forward.elf)

The reflection theorem checks the reverse implication on the actual
native halt. Exhausting the choice tape stops at a simulation row, and
unused choices after a designated source stop go to the rejecting state.
A halt at the native accepting state therefore recovers the entire
literal trace. Its moving count equals the number of consumed choice
bits.
[binary-nondeterministic-native-reflect.elf](../computability/binary-nondeterministic-native-reflect.elf)

The polynomial comparison uses separate canonical binary tapes for
input and certificate. The existential certificate length and the
native moving time are each bounded by `B(n)+1`. The forward theorem
constructs both witnesses from original acceptance within `B(n))
moves. The reverse theorem recovers the original bound from the actual
native moving count. This comparison ends at a two-tape verifier.
[binary-nondeterministic-native-certificates.elf](../computability/binary-nondeterministic-native-certificates.elf)
