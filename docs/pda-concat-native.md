# Native pushdown concatenation

`pnc-concat-build` compiles two finite binary pushdown automata in the native
[pda.elf](../computability/pda.elf) model into a single automaton whose
language is their concatenation. It supports nondeterminism, quiet moves,
and each operand's optional empty-stack entry.

The compiler uses the disjoint control and stack-symbol ranges of
[native PDA union](pda-union.md). Its shared bottom row starts the left
operand. When the left operand exposes the marker at its original final
control, a quiet handoff starts the right operand. When the right operand
exposes the marker at its own final control, a quiet exit pops the marker
and moves to the compiled final control. The ordinary rows retain the
operands' control changes and stack edits under renaming.

- `pnc-language-forward` takes a left accepting run, a right accepting run,
  and an exact `re-append` witness. It produces a compiled accepting run
  for the combined word.
- `pnc-language-reflect` takes any compiled accepting run. It returns both
  original accepting runs and a `re-append` witness for their words. The
  returned boundary comes from that run's quiet handoff, so an ambiguous
  decomposition is resolved by the given run.
- `pnc-drain-back` recovers the operand run up to its first exposed marker
  and records its exact split from the unconsumed native suffix.

Load these files in order after the native PDA union development.

1. [pda-concat-native.elf](../computability/pda-concat-native.elf)
2. [pda-concat-native-simulation.elf](../computability/pda-concat-native-simulation.elf)
3. [pda-concat-native-gates.elf](../computability/pda-concat-native-gates.elf)
4. [pda-concat-native-forward.elf](../computability/pda-concat-native-forward.elf)
5. [pda-concat-native-origins.elf](../computability/pda-concat-native-origins.elf)
6. [pda-concat-native-back.elf](../computability/pda-concat-native-back.elf)
7. [pda-concat-native-examples.elf](../computability/pda-concat-native-examples.elf)

The closed examples round-trip the factor boundaries when both factors
consume a letter, when either factor is empty, and when both are empty.
