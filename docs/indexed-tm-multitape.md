# Embedding ternary multitape machines into indexed machines

`lmi-machine` takes the tape arity and an existing `mt-table T` and
returns its row count `L` and an `it-machine T (nat/s L) 3`.
Alphabet indices zero, one, and two represent blank, zero, and one
respectively. Each original row occupies the same ordinal in the new
table. Transition targets beyond the old table map to one appended
all-stop row, so a legacy jump to a missing row still takes one move
followed by a stopping tick. The same mapping handles an initial state
beyond the table. In particular, an empty source table becomes a
one-state machine that stops immediately.

`lmi-config` translates a configuration at a given legacy row count.
It transfers every tape's scanned symbol and both nearest-first stacks.
Explicit blank cells remain explicit. The configuration retains the
state ordinal when it names a present row. Missing old ordinals all map
to the appended state, so reflection recovers the original ordinal from
the legacy execution and its given initial configuration.
[Machine and configuration embedding](../computability/indexed-tm-multitape.elf)

| Closed-world total judgment | Inputs | Result |
| --- | --- | --- |
| `lmi-tick-forward` | Machine embedding, configuration embedding, legacy tick | One indexed tick and the corresponding outcome |
| `lmi-tick-reflect` | Machine embedding, configuration embedding, indexed tick | One legacy tick and the corresponding outcome |
| `lmi-halts-forward` | Machine embedding, initial configuration embedding, legacy halt derivation | Related indexed final configuration and halt derivation, with a common tick count |
| `lmi-halts-reflect` | Machine embedding, initial configuration embedding, indexed halt derivation | Related legacy final configuration and halt derivation, with a common tick count |

The common count has one successor per movement and counts the final
stop as one tick. The one-tape query moves right into the implicit blank,
leaves a written one and the original explicit blank to its left, and
jumps to an absent legacy state. The checker exercises both directions
of the halting correspondence with a shared count of two.
[Tick and halting correspondence](../computability/indexed-tm-multitape-correct.elf)

Load `indexed-tm-multitape.elf` after `multitape.elf` and
`indexed-tm.elf`. Load `indexed-tm-multitape-correct.elf` after that
embedding, `indexed-tm-determinism.elf`, and
`multitape-marked-correct.elf`, which supplies the legacy tick proof
builder used for reflection.
