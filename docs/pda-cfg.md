# Pushdown automata and context-free grammars

The pushdown model has finite control, a finite stack alphabet, and a finite command row for each possible top symbol. A command can read a binary input symbol or take an epsilon step. It pops one symbol and pushes zero, one, or two symbols. An accepting run consumes exactly the input word and ends with an empty stack in the designated final state. The initial stack is normally a singleton. The optional empty initial stack amounts to a finite choice of initial configuration.

`pa-run-drain` decomposes a finite small-step run to the empty stack into one-symbol clears. Each clear records its initial and final controls and the exact word consumed. `pa-drain-run` gives the converse, and `pa-clear-run` runs a one-symbol clear above any stack tail.

## CFG to PDA

`pc-compile` translates a binary CNF grammar into a single-control pushdown machine whose stack symbols are the grammar nonterminals. A terminal production reads the terminal and pops the nonterminal. A binary production replaces the top by the two children without reading input. The grammar's epsilon flag determines the initial empty-stack option. The proof translates exact original rule occurrences in both directions. `pc-full-compile`, `pc-full-preserve`, and `pc-full-reflect` combine this construction with checked normalization for arbitrary general binary CFGs.

## PDA to CFG

`pg-compile` builds a finite general grammar whose main nonterminals are triples of a stack symbol, an initial control, and a final control. Each triple describes a complete clear of one symbol. For a two-symbol push, the compiler enumerates every intermediate control between clearing those symbols. A reading transition prefixes its terminal, and a reserved nullable symbol implements an epsilon pop. A fresh start targets the initial triple. It has its own epsilon seed exactly when the empty entry is enabled and the initial state is already final.

`pg-language-preserve` converts any accepting run into compiled CFG membership. `pg-language-reflect` converts any compiled CFG member into an accepting run of the original pushdown machine. The table certificates show which real machine transition and intermediate-state choice gave each production.

## Files in load order

- `pda.elf` defines the finite machine, small steps, and clears. `pda-run-clear.elf` relates the two execution presentations and uses the append lemmas available after `cfg-regular-substitution-factors.elf`.
- `cfg-to-pda.elf`, `cfg-to-pda-rules.elf`, `cfg-to-pda-parse.elf`, `cfg-to-pda-language.elf`, and `cfg-general-to-pda.elf` contain the CFG-to-PDA direction.
- `pda-to-cfg-rules.elf`, `pda-to-cfg-choices.elf`, `pda-to-cfg-rows.elf`, `pda-to-cfg-occurrence.elf`, `pda-to-cfg-table.elf`, `pda-to-cfg-lookup.elf`, and `pda-to-cfg-seeds.elf` construct the finite triple grammar. They use the packed labels from `cfg-dfa-labels.elf` and the row and yield operations from the general CFG library.
- `pda-to-cfg-yields.elf`, `pda-to-cfg-forward.elf`, `pda-to-cfg-back.elf`, and `pda-to-cfg-language.elf` prove the two language implications.
- `pda-cfg-examples.elf` checks both compilers on closed cases. It uses the three-leaf CNF example from `cfg-pumping-examples.elf` and a two-control PDA with runs reading `0011` and the empty word.
