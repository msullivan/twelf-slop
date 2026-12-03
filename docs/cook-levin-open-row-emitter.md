# Initial row clause emitter

[The packet programs](../computability/cook-levin-emit-open-packets.elf)
write the runtime initial-row unit and XOR clause packets. The
program starts at a live unary countdown, decrements it once
for a unit or twice for an XOR, and writes the packed clauses
immediately before the supplied output suffix.

A pin selects the positive or negative unit for its position.
An XOR emits the positive binary clause and then the negative
binary clause in the final packed order. The four-bank runs
preserve the zero offset and return an empty scratch bank.
The correspondence theorems produce the exact typed packed
clause code and the native word representing it.

Load `cook-levin-emit-open-packets.elf` after
`cook-levin-emit-block.elf`.

[The marker loop](../computability/cook-levin-emit-open-loop.elf)
runs the unit and slot packets from a fifth-bank template stream.
Packets are stored rightmost first, so writing onto the front of
the formula suffix puts clauses in `tab-open-cnf` order. The
four-symbol encodings are `1100` for a true pin, `1010` for a
false pin, and `1001` for a certificate slot. The leading one
enables another iteration. An empty stack, blank, or zero at
the next packet boundary terminates the loop.

[The numbered plan](../computability/cook-levin-emit-open-plan.elf)
turns a typed, shifted `tab-open-cnf` witness into exact
global variable indices for the runtime writer. [The row run
theorem](../computability/cook-levin-emit-open-row.elf) uses it
to verify the complete marker loop against any supplied packed
suffix. Given an interval with offset \(K\) and row width \(J\),
the loop starts the unary countdown at \(K+J\) and leaves it at
\(K\), consuming precisely the reversed packets. It preserves
the zero offset bank and empty scratch. For the initial row
of the tableau, \(K=TJ\) and the upper end is \((T+1)J\).

The entry contract assumes a serialized runtime template stream.
The proof constructs the exact native stack result in the
structured machine semantics. Load `cook-levin-emit-weaken.elf`
before `cook-levin-emit-open-loop.elf`, then load
`cook-levin-emit-open-plan.elf` and
`cook-levin-emit-open-row.elf`.

[The seven-bank embedding](../computability/cook-levin-emit-open-link.elf)
compiles the same loop into the shared writer layout. Its exact
run preserves banks five and six, including an initially empty
last bank. Load it after `cook-levin-emit-open-row.elf`.
