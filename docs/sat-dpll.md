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

## DPLL decision and refutation

[`sat-dpll`](../logic/sat-dpll-search.elf) is total on every
bounded-variable CNF. An empty formula returns a model, and a formula
with zero free variables is evaluated directly. Otherwise the scanner
looks for an empty or unit clause. An empty clause produces a local
conflict certificate. A unit clause forces its variable's value, so
search restricts at that variable and continues on just one residual.
When a decision is needed, search splits on the first variable and
tries the true branch only after the false branch fails. Each recursive
search removes one variable.

A positive result carries an assignment with a `sat-true` witness
for the original CNF. Restriction's backward theorem reconstructs
that witness from the selected residual. A negative result carries a
[refutation tree](../logic/sat-dpll-refute.elf) with ground or
empty-clause conflicts, justified unit propagation, and failed
decisions at both values. `dpll-refute-model` takes such a tree and
any purported model and returns an inhabitant of the empty
`sat-contradiction` family. The unit case checks that the purported
model fixes the forced value, and the split case follows its first bit.

The queries check unit propagation on the second variable and a
formula whose two decision branches each reduce to a unit conflict.
Load `sat-dpll-refute.elf` and `sat-dpll-search.elf` after
`sat-resolution.elf` and the three restriction files.
