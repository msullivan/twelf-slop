# Pushdown acceptance by final control and by empty stack

`pea-machine` defines acceptance by an empty stack at any control. It
uses the finite native pushdown command table and admits the optional
empty-stack entry of [the existing native model](pda-cfg.md).
The final-control model, `pm-machine`, accepts by a marked control
and allows a nonempty stack at the end.

**Empty stack to final control.** `pea-empty-final-build` starts on a fresh
bottom marker, boots the chosen original entry, and simulates each source
command above the marker. The compiled machine can enter its sole marked
control only by popping the exposed marker. The marker row has one such
quiet exit per original control. `pea-empty-final-forward` translates an
accepting source run. `pea-empty-final-reflect` recovers the original
run to empty stack, with its original endpoint and exact consumed word.

**Final control to empty stack.** `pea-final-empty-build` reuses the
[final-state normalization](pda-normalization.md), then drops the
designated endpoint from its acceptance condition. The original simulation
preserves a protected marker; only the drain phase can erase it. A quiet
entry into drain is available only at a marked source control.
`pea-final-empty-forward` translates a final-state accepting run.
`pea-final-empty-reflect` proves that an arbitrary compiled empty-stack
acceptance ended in drain, then recovers the original final-state
acceptance with the same word.

Place the files below in order after the existing final-state
normalization and native PDA concatenation developments.

1. [pda-unrestricted-empty.elf](../computability/pda-unrestricted-empty.elf)
2. [pda-empty-to-final.elf](../computability/pda-empty-to-final.elf)
3. [pda-final-to-empty.elf](../computability/pda-final-to-empty.elf)
4. [pda-empty-to-final-origins.elf](../computability/pda-empty-to-final-origins.elf)
5. [pda-empty-to-final-reflect.elf](../computability/pda-empty-to-final-reflect.elf)
6. [pda-unrestricted-empty-examples.elf](../computability/pda-unrestricted-empty-examples.elf)

The examples check a source whose accepted runs end with empty stacks
at two different original controls. They also check a source final-state
acceptance that leaves an ordinary stack symbol for the compiled drain to
remove.
