# A Turing-machine macro for copying the first register

[register-to-tm-sweeps.elf](../computability/register-to-tm-sweeps.elf)
defines finite paths of native Turing ticks. It verifies composition of
paths and verifies left and right sweeps along a run of equal symbols.
A sweep can rewrite each symbol as it moves. A path ending at a stop
tick supplies a halting derivation.

[register-to-tm-copy.elf](../computability/register-to-tm-copy.elf)
constructs an 11-row Turing table. Its input starts at a unary register,
a run of ones followed by a blank. The macro uses scratch tape left of
the input to make room for the duplicate register. Each pass marks
one more original unit with a zero and extends the copy by one unit.
The last pass restores the original ones, then places the head at
the start of the new first register.

Twelf checks that this algorithm halts with two copies of the register
in front of the unchanged suffix. The result holds for every register
value, including zero, with an arbitrary suffix and arbitrary initial
left stack. The proof proceeds by the number of unmarked units. It
tracks both the processed source units and the copy as blocks of
equal length.

[register-to-tm-copy-bank.elf](../computability/register-to-tm-copy-bank.elf)
lifts this result to the register-bank encoding. For every encoded bank
with a first register, `rrtm-copy-first-correct` constructs a native
`tm-halts` derivation and an encoding of the bank with its first
register duplicated. This implements the first-index case of register
copy.

Load the sweep and copy files after `math/nat.elf` and `turing.elf`.
Load the register-bank adapter after these files and
`register-to-tm.elf`.
