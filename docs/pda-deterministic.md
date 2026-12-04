# Deterministic pushdown traces

The finite PDA model is in [pda-cfg.md](pda-cfg.md). A deterministic table certificate checks every pair of commands in a pop-symbol row. Commands from different control states or commands reading opposite bits cannot be enabled together. In every other case the commands must be identical. In particular, a quiet command and a reading command at the same control and top symbol conflict, even if they have the same destination and stack update.

`pd-accept-trace` shows that two runs from the same stack and control, on the same word and ending with empty stack in the designated final control, have equal observable traces. Each command, consumed input, next control, and next stack agrees. Duplicate occurrences of an identical command can produce distinct transition membership proofs with the same observable trace. `pd-language-unique-trace` specializes this result to deterministic machines starting from the fixed singleton stack.

`pd-table-decide` checks the entire finite table. It returns either a determinism certificate or two actual command occurrences at the same stack-symbol row and control state. `pd-clash-witness` supplies a common enabling unread word for the two different commands, and `pd-table-clash-conflict` refutes a determinism certificate for their table.

The check concerns transition-table determinism, including unreachable configurations. Quiet transitions may still cause nontermination. The trace theorem compares pairs of completed accepting runs.

## Files in load order

- `pda-deterministic.elf` after `pda-to-cfg-choices.elf`. It defines the local certificate and proves agreement of coenabled transitions.
- `pda-deterministic-trace.elf` proves uniqueness of accepting traces.
- `pda-deterministic-commands.elf` and `pda-deterministic-check.elf` decide determinism by checking finite rows.
- `pda-deterministic-conflict.elf` proves the semantic meaning of a reported conflict.
- `pda-deterministic-examples.elf` checks agreement for duplicate identical rules and an actual quiet/read conflict.
