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

## Structured execution cost

[The meter](../computability/cook-levin-emit-open-meter.elf) records
both exact structured counts and a bound on multitape ticks.
Appending an unused bank preserves both exact counts.
[Literal accounting](../computability/cook-levin-emit-open-meter-literal.elf)
counts the unary drain and restore iterations. With index
at most \(N\), the zero-offset literal program takes at most
\(25(N+1)\) ticks. [Packet accounting](../computability/cook-levin-emit-open-meter-packets.elf)
constructs runs with the same exact encodings as the packet
proofs, using at most \(41(N+1)\) ticks for a unit or
\(159(N+1)\) ticks for a complete XOR slot.

Load the meter, literal-meter, and packet-meter signatures in
that order after `register-structured-cost.elf` and
`cook-levin-emit-open-link.elf`.

[Loop accounting](../computability/cook-levin-emit-open-meter-loop.elf)
counts the marker branch, control-stack updates, and exit test.
[The packet body](../computability/cook-levin-emit-open-meter-body.elf)
uses at most (193(N+1)) ticks for any enabled packet.
[The full row theorem](../computability/cook-levin-emit-open-meter-row.elf)
constructs the exact packed output and a structured run of the complete
loop. It proves the run uses at most ((195J+2)(N+1)) multitape
ticks, where (J) is row width and (N) is the upper countdown
index. For a tableau of time bound (T), (N=(T+1)J).
The bound counts at most one packet per position, two guard ticks
per packet, and two final guard ticks. An XOR slot occupies two
positions and contributes one packet.
[The seven-bank time theorem](../computability/cook-levin-emit-open-meter-link.elf)
preserves the exact structured and multitape counts and both
additional banks. Load loop, body, row, and link accounting in
that order after packet accounting.

## Packed header and auxiliary banks

[The header writer](../computability/cook-levin-emit-header.elf)
prepends the canonical \(1^M0\) arity prefix using a dedicated
unary copy of \(M\) in bank five. It leaves the blank delimiter
in that bank and takes exactly \(5M+6\) multitape ticks.
[The combined writer](../computability/cook-levin-emit-open-header.elf)
runs the initial-row loop before the header and uses at most
\((195J+9)(M+1)\) multitape ticks when the row's upper countdown
index equals total formula arity \(M\). It yields the canonical
header on the exact packed clause body and preserves arbitrary
trailing banks with [the counted padding theorem](../computability/cook-levin-emit-pad-many.elf).
The supplied entry store must already contain the reversed packet
stream, the live row countdown, a second unary copy of \(M\),
and the packed suffix formula. If the latter comes with a
complete tab-code witness, ce-open-packed-append produces
the complete tab-code witness after prefixing the row block.
