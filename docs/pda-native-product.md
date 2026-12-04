# Native nondeterministic PDA × DFA

`np-compile` constructs a finite native nondeterministic PDA for intersection with a complete binary DFA. It enumerates the DFA states for each original pushdown transition. The output preserves original nondeterministic rule occurrences, shifts their stack symbols, and packs the two control indices. A quiet transition holds the DFA state fixed. A reading transition takes the corresponding DFA edge.

For a PDA with $P$ controls and a DFA with $D$ states, the compiled table has $PD+2$ controls. The two extra controls are boot and finish. The stack alphabet gains one marker. A quiet boot rule initializes the shifted original stack above the marker. It also offers the empty original stack if the source permits that entry. The marker can be popped to the unique accepting finish only when the two original controls are accepting and the logical source stack is empty.

`np-transition-back` recovers the exact source transition occurrence, original write, and DFA action behind a body transition. `np-language-forward` and `np-language-back` preserve and reflect accepting runs with the same input spelling. `np-difference-build` applies this compiler to the complemented DFA, and its correctness theorems expose original PDA acceptance and original DFA rejection.

The executable examples exercise the original nondeterministic run on `0011`, and epsilon via an optional empty initial source stack in a native difference machine.
