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
