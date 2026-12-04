# Canonical exact-width binary certificates

A literal branch trace includes the choice that selects the final
stop. For a moving bound `m`, an accepting trace uses at most
`m+1` bits. Append a one delimiter and enough zero bits to reach
width `m+2`. The rightmost one determines the delimiter. Checked
uniqueness works in both directions: a fixed trace has one exact
encoding and a fixed encoding has one literal trace.

The checked verifier parses the exact-width word and replays its
entire decoded trace using the original machine's native ticks. It
accepts exactly when replay consumes every choice and stops at the
designated state. The negative theorem refutes any claimed accepting
decoding of a rejected word. The outcomes distinguish a missing
delimiter, an exhausted trace, unused choices at a stop, and a halt
at another state. Three closed queries check a valid stop, rejection
of an extra choice, and rejection of all-zero input.

This is a bijection for literal binary choice traces. It counts
different choice bits separately even when both branches choose the
same action. The finite-menu compiler's administrative branch choices
are a separate multiplicity problem.
[Canonical encoding and verifier](../computability/binary-nondeterministic-canonical-certificate.elf)
