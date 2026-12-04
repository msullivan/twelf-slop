# Counted 2-SAT decision

`sat2-decide-counted` is a proof-producing decision for the existing bounded 2-CNF syntax. It computes a valuation or a refutation, measures selected operations in that execution, and returns an input-only polynomial bound on those charges. The bound uses the explicit atom count (K) and clause count (M).

Let (B=2M) be the number of emitted implication edges and (V=2B+2K) the number of vertices in the solver's occurrence list. The list retains repeated edge endpoints and includes both polarities of every atom.

- `graph-frontier-counted.elf` charges one endpoint comparison per inspected frontier entry. For (B) edges and depth (d), initialization costs (1+B) and each continuing round uses at most (B+B^2) endpoint comparisons. The edge-count search cap is (Q=1+B+B(B+B^2)).
- `graph-scc-counted.elf` computes the first mutually reachable representative for every occurrence. Each candidate comparison uses at most two reachability searches. The total cap is (2V^2Q).
- `topological-counted.elf` computes the condensation's cycle check and topological order. The check uses one reachability search per edge and insertion sorting uses at most (V^2) searches. Monotonicity of the cubic cap and the checked condensation edge bound give ((B+V^2)Q).
- The implication graph emits (B) edges and the assignment stage compares (K) rank pairs. A refutation is reissued with two bounded paths at cost at most (2Q). The output consists of (K) model bits or one atom label and the two paths, at most (2B+1) records.

The checked overall cap is ((3V^2+B+2)Q+3B+2K+1) for these charges. Graph endpoint and rank comparisons each count as one operation. This bound does not count rank-table and condensation lookups, proof-term reconstruction or allocation, arithmetic bit costs, or RAM or Turing machine instructions. The theorem is an operational cost result for the listed events, rather than a machine running-time theorem.

The executable examples check the complete counted decision on an isolated atom and graph emission for conflicting unit clauses. The interpreter was too resource-intensive for the nontrivial end-to-end charged run, so the focused examples exercise those pieces separately. Load the counted frontier, SCC and topological signatures in that order, then `logic/sat-two-costed.elf` and `logic/sat-two-costed-examples.elf` after the original 2-SAT development.
