# Bit-cost RAM implication emission for one 2-SAT clause

`sr-clause-emit` proves that a fixed five-row binary RAM program halts after four actual stores. Its eight initial registers contain four pairwise distinct output addresses followed by the two literal codes and their complements. The relation `sr-clause-input` certifies the binary words against the original bounded 2-SAT clause. The four final records encode the original implication edges in order.

`sr-clause-readback` reads all four output addresses from the resulting sparse memory. It uses the shared RAM memory lemmas in `computability/ram-memory-frame.elf`, which establish readback at a written key and preservation of reads at a different key.

The returned execution records exact instruction count and exact bit cost. With all eight register words fitting within width (W), `sr-clause-bounded` proves a bit charge of at most (4(1+2W)). The executable one-clause example uses exactly fourteen charged bit operations.

This is a constant-size RAM graph-emission kernel. A serialized multi-clause input loop, RAM reachability, and the RAM assignment or refutation stage remain separate proof obligations.
