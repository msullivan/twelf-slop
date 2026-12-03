# Restriction and proof-producing CNF search

[Variable restriction](../logic/sat-dpll-restrict.elf) can fix any
variable in an arity-indexed CNF. Variables before the selected one
keep their positions. Variables after it move one position earlier.
The accompanying assignment relation records how to remove and
reinsert the chosen bit. Checked lemmas preserve the lookup of every
other variable.

[The clause algorithm](../logic/sat-dpll-clauses.elf) drops false
literals and classifies a clause with any true literal as satisfied.
[The formula algorithm](../logic/sat-dpll-formula.elf) drops satisfied
clauses and retains every residual clause, including empty clauses.
`dpll-restrict-formula` returns both the smaller-arity CNF and a
certificate of the restriction. `dpll-formula-forward` and
`dpll-formula-back` transport exact Boolean evaluation in both
directions. Their model corollaries also preserve and reconstruct
declarative satisfaction witnesses.

Load `sat-dpll-restrict.elf`, `sat-dpll-clauses.elf`, and
`sat-dpll-formula.elf` in that order after `sat-verifier.elf`.
The totality checks use the empty world.
