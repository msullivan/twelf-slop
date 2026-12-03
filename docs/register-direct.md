# Register banks with a preserved tape suffix

[register-to-tm-tail.elf](../computability/register-to-tm-tail.elf) exposes
the cells to the right of the guard in an existing unary register-bank
encoding. Twelf checks that every bank encoding has this certificate
(`rrtm-bank-tail-find`).

The native instruction `rrtm-tail-empty-table` scans right to the
existing sentinel, visits its guard, and returns to the sentinel at its
boundary exit. The checked `rrtm-tail-empty-run` takes an input bank
encoding, a suffix certificate and a head decomposition. It constructs a
halting run from state zero to the first missing row. The result is an
empty bank with the same sentinel, guard and right-hand suffix. The
initial left scratch is arbitrary.

Load `register-to-tm-tail.elf` after `register-to-tm.elf`,
`register-to-tm-sweeps.elf` and `register-to-tm-copy.elf`, with their
prerequisites.
