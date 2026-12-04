# Native pushdown union

The native finite binary pushdown automata in [pda.elf](../computability/pda.elf)
accept at a designated control with an empty stack. Each machine can enable an
additional entry with an empty stack. The union compiler `pu-union-build`
takes any two such machines and emits one machine in the same model. Its
language is exactly the union of the operand languages.

The compiler embeds the operand control and stack-symbol ranges disjointly. It
adds a shared bottom marker and fresh boot and finish controls. The compiled
machine starts with only the marker. A quiet boot step chooses an operand and
installs its initial symbol above the marker, or leaves just the marker if that
operand allows an empty entry. The ordinary rules preserve the selected
operand's control and stack ranges. At the marker, an operand can exit only
from its own final control. That step pops the marker and moves to the shared
finish.

- `pu-language-left` and `pu-language-right` preserve the exact accepted word
  and produce a compiled accepting run from an operand run.
- `pu-language-reflect` recovers an original accepting run from any compiled
  accepting run. The recovered run identifies the chosen operand, retains
  its original entry, and reads the same word.
- `pu-step-back`, `pu-edit-back`, and `pu-exit-transition-back` recover the
  original ordinary transition, the original stack edit, and the authorization
  of the final marker exit. `pu-run-back` uses these facts to decode the chosen
  branch's run.

Load the native PDA signature and `cfg-concat-local.elf` and its prerequisites
first. The files below are in load order.

1. [pda-union-rename.elf](../computability/pda-union-rename.elf)
2. [pda-union-blocks.elf](../computability/pda-union-blocks.elf)
3. [pda-union-entries.elf](../computability/pda-union-entries.elf)
4. [pda-union-compile.elf](../computability/pda-union-compile.elf)
5. [pda-union-lookup.elf](../computability/pda-union-lookup.elf)
6. [pda-union-stack.elf](../computability/pda-union-stack.elf)
7. [pda-union-bottom.elf](../computability/pda-union-bottom.elf)
8. [pda-union-forward.elf](../computability/pda-union-forward.elf)
9. [pda-union-transitions-back.elf](../computability/pda-union-transitions-back.elf)
10. [pda-union-back.elf](../computability/pda-union-back.elf)
11. [pda-union-examples.elf](../computability/pda-union-examples.elf)

The closed regression compiles the union of `{0}` and `{ε, 1}`, then checks
preservation and reflection of the accepting run for each of those three words.
