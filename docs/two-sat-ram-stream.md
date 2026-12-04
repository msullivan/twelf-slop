# Fixed RAM graph construction for serialized 2-CNF

`srs-emit` executes the fixed binary RAM program in `logic/sat-two-ram-stream-code.elf`. Its initial input and output cursors point to contiguous arrays with disjoint addresses. The binary clause count is supplied in a register. Each input record consists of the two literal codes and both complements as `[X, NX, Y, NY]`. `srs-layout` ties those codes to the original bounded formula, certifies successive addresses, and describes the expected output records.

The loop reads the four input words and writes `[NX, Y, NY, X]`, the two directed implication edges. It decrements the clause count and advances both cursors four positions. The first zero count halts execution. The memory proof preserves every remaining input read across the writes and reads back every emitted edge from the final memory.

For (M) clauses the actual halted run takes exactly (19M+1) RAM instructions. The returned `ram-halts` proof also carries the exact sum of the bit costs of all executed instructions. The executable query uses the one-clause input at addresses 0–3 and output at 4–7. It checks twenty instructions and ninety-eight charged bit operations.

This is the RAM implication graph stage. The input contract uses already encoded literal words and supplies disjointness and output-address distinctness as layout proofs. A uniform bit bound for the whole stream and RAM implementations of reachability and assignment remain separate proof obligations.
