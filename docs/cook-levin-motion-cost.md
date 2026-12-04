# Transition writer motion costs

[The counted row reducer](../computability/cook-levin-emit-row-reduce-cost.elf)
copies the positive or zero unary stride (J) into a working bank
and subtracts that copy from the live offset. It preserves the stride,
restores scratch, and carries an exact structured cost witness.
The copy takes (10J+5) multitape ticks, the subtraction takes
(5J+2), and their sequencing takes one. The outer row loop can use
(R=15J+8) for every offset at least (J).
