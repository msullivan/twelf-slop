# Linking indexed Turing machines

`it-link-build` links two machines with the same tape arity, alphabet,
and blank. Given tables with `L` and `R` states, it constructs a table
with `L + R` states and returns both state embeddings. The left
embedding retains numeric addresses and the right embedding adds
`L`. Relocation applies the same embedding to transition targets.
[State relocation](../computability/indexed-tm-relocate.elf) ·
[Table linking](../computability/indexed-tm-link.elf)

`it-link-side/left` and `it-link-side/right` select either component
of a link. `it-link-config-build` embeds the component state and
retains the whole tape vector as the same object.

| Closed-world total judgment | Inputs | Result |
| --- | --- | --- |
| `it-link-tick-forward` | Link side, embedded configuration, component tick | One corresponding linked tick |
| `it-link-tick-reflect` | Link side, embedded configuration, linked tick | One corresponding component tick |
| `it-link-halts-forward` | Link side, embedded configuration, component halt | Linked halt, embedded endpoint, and a shared exact tick count |
| `it-link-halts-reflect` | Link side, embedded configuration, linked halt | Component halt, embedded endpoint, and a shared exact tick count |

These theorems preserve every tape, including explicit blank cells.
Each move stays within its component's embedded state space. The
halt's exact tick count includes one tick for the final stop. A
one-tape example links two two-state tables, checks that both
components move once and write one explicit blank, and reflects
the two-tick runs from final states one and three.
[Execution correspondence](../computability/indexed-tm-link-correct.elf)

Load `indexed-tm-relocate.elf` and `indexed-tm-link.elf` after
`indexed-tm.elf`. Load `indexed-tm-link-correct.elf` after those
files, `indexed-tm-determinism.elf`, and `indexed-tm-tick-build.elf`.
