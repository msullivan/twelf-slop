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

## Fixed-length navigation

[register-to-tm-navigation.elf](../computability/register-to-tm-navigation.elf)
generates rows that preserve the cells in a fixed number of unary
registers and advance at each delimiter. The rightward version visits
the rows in ascending order. The leftward version visits them in
descending order. The path theorems `rrtm-nav-right-run` and
`rrtm-nav-left-run` relate these scans to the same tuple and its two tape
orientations, with arbitrary boundary stacks. The verifiers
`rrtm-nav-build` and `rrtm-nav-verify` construct these rows and certify their
lookups when embedded at an arbitrary offset in a finite table.

Load this file after `turing-link.elf`, `register-to-tm-sweeps.elf` and
`register-to-tm-copy-bank.elf`, with their prerequisites.

## Indexed copy

[register-to-tm-indexed-copy.elf](../computability/register-to-tm-indexed-copy.elf)
compiles every arity-indexed register position. For an index that skips
`k` registers, the table has eleven fixed control rows followed by three
`k`-row scans. The forward scan locates the source, a backward scan
returns to the leading copy during each pass, and a second backward
scan returns to the copy after restoring the source. Each pass marks one
more source unit and grows the new register by one unit.

Twelf checks total compilation in `rrtm-indexed-copy-build` and verifies
the number of rows equals the boundary-exit state. In
`rrtm-indexed-copy-correct`, an indexed register lookup and a unary input
bank yield a native `tm-halts` derivation. The result word is the
selected value encoded in front of the exact input word, so all original
registers, the sentinel, the guard, and the right suffix are preserved.

Load this file after `register-to-tm-navigation.elf`.

## Suffix-preserving straight-line programs

[register-to-tm-framed.elf](../computability/register-to-tm-framed.elf)
compiles any sequence of `empty`, `clear`, `drop`, `inc`, and `copy`
instructions. Every index is supported. The compiler uses the
suffix-preserving erase and gives a finite native table whose exit
state is its length. `rrtm-framed-correct` constructs a halting run
from a register evaluation and a bank encoding. Its input and output
tail certificates refer to the same cells beyond the original guard.

Load this file after `register-to-tm-tail.elf` and
`register-to-tm-local.elf`.

## Cloning a register bank

[register-to-tm-clone.elf](../computability/register-to-tm-clone.elf)
builds and verifies a native frame entry operation that prepends a fixed
number of registers in their original order. It copies the last
register first. At each step the newly prepended register compensates
for moving one index to the left in the original bank, allowing every
copy to use the same table. The total theorem `rrtm-clone-correct`
tracks the copied values and preserves the original tape word
including any fixed prefix before the selected bank.

Load this file after `register-to-tm-framed-link.elf` and
`register-to-tm-indexed-copy.elf`. The link file follows
`register-to-tm-sequence.elf`.

## Frame separators and scalar results

[register-to-tm-tag.elf](../computability/register-to-tm-tag.elf)
generates a native table that converts a fixed-index register of value
one to a sentinel and guard. It preserves the registers before the
sentinel and the entire suffix after the new guard.

[register-to-tm-graft.elf](../computability/register-to-tm-graft.elf)
checks that a seven-row machine removes the result bank's sentinel and
guard and attaches its scalar to the exact preserved caller bank. It
rewrites two cells to ones and advances the original head by two cells,
which leaves the length of the result unchanged.

Load the tag file after `register-to-tm-clone.elf`. Load the graft file
after `register-to-tm-indexed-copy.elf`.

## Local subprograms

[register-to-tm-local.elf](../computability/register-to-tm-local.elf)
links the clone and separator routines into an entry table. Its
`rrtm-local-entry-run` returns the same register values in a new bank
whose exact suffix is the caller bank. The corresponding
`rrtm-local-exit-run` consumes a one-register result with that suffix
and grafts it onto the caller's original bank.

The framed compiler accepts `local` as well as the straight-line
instructions. Its proof of `rrtm-framed-correct` uses the preserved
right suffix across the body execution, so the same proof applies to
arbitrary nesting of local evaluations. Load the local entry and exit
file after the tag and graft files, then load the framed compiler.

## Zero-terminated loops

[register-to-tm-until.elf](../computability/register-to-tm-until.elf)
links an `until` loop from a compiled local test and a compiled body.
The branch consumes the test register. On zero it advances to the
boundary exit. On a positive value it scans to the next register and
starts the body. A two-row bounce returns to the test with the body's
output bank. [register-to-tm-segment.elf](../computability/register-to-tm-segment.elf)
verifies relocation of a module path with arbitrary table segments
on both sides.

The framed compiler preserves every terminating `until` evaluation,
including arbitrary nesting, through `rrtm-framed-correct`. The proof
recurs on the smaller compiled subprograms and on the remaining
iterations of the source evaluation. Load the segment and until
files in that order after the local file and before the framed compiler.

## Reading runs of linked modules

[register-to-tm-reflect-segment.elf](../computability/register-to-tm-reflect-segment.elf)
splits a halting execution at the boundary of a leading table.
It reconstructs the native execution of the leading table and a
remaining execution in the linked table. It also removes the offset
from an execution of a relocated final table. These operations are
checked for arbitrary native tables and finite halting runs.
The path-following lemma returns the remaining halting derivation
after any specified path, using determinism to identify each move.
Twelf verifies that following a single tick strictly decreases the
size of the remaining derivation.

Load this file after `register-to-tm-segment.elf` and
`turing-determinism.elf`.

## Reflection

[register-to-tm-framed-reflection.elf](../computability/register-to-tm-framed-reflection.elf)
proves `rrtm-framed-reflect` for every table produced by the framed
compiler. Given any native halting run from an encoded input bank,
it constructs a terminating register evaluation, the resulting bank
with its preserved suffix, and equality between the actual halt
configuration and the boundary exit with that bank. The proof
reflects compound modules through the checked table linker.
[register-to-tm-reflect-until.elf](../computability/register-to-tm-reflect-until.elf)
extracts the local test, chooses the branch from its reflected value,
and extracts the body if the value is positive. Twelf checks that the
remaining halting derivation is strictly smaller after a positive
branch.

Load the loop reflection helpers after the segment reflection helpers
and the native loop linker. Load framed reflection after those helpers,
the framed compiler, and `pr-to-tm-completeness.elf`.

## Compacting a saved region

[register-to-tm-compact.elf](../computability/register-to-tm-compact.elf)
verifies an eight-row machine that removes an arbitrary region of ones
and blanks after a live prefix delimited by zero. Each pass shifts the
prefix right by carrying its previous cell in the state. On reaching
the next zero it preserves that zero and the cells after it, and
returns to the live prefix. The checked `rrtm-compact-run` relates the
input and result to exactly the same sequence of live cells. Its
register-bank adapters turn that statement into preservation of all
values in a live register prefix.

Load this file after `register-to-tm-clone.elf`.

## Saving the first register

[register-to-tm-dip.elf](../computability/register-to-tm-dip.elf)
verifies the entry and exit of `dip`. Entry clones only the input
of the body while retaining the complete caller bank. Exit retags
the frame delimiter as a unary register, copies the saved first
register to the front of the body result, and restores the delimiter.
The compactor then places the restored result at the caller's original
sentinel, with the original suffix. The framed compiler and its
preservation and reflection theorems cover arbitrary nested `dip`
instructions.

Load the dip file after compaction and local frame entry, then load
the framed compiler and reflection.

## Counted loops

[register-to-tm-repeat.elf](../computability/register-to-tm-repeat.elf)
checks the equivalence between the register evaluator's counted loops
and a forward schedule of zero-based iteration indices. A compiled
loop initializes a second register to zero and uses native instructions
to maintain the remaining count and current index. A positive test
consumes one unary unit from the count. The body runs on a copy of the
index with the two counter registers retained, increments the index,
and resumes the loop. The zero branch leaves the last bank after
discarding both counters.

The framed compiler admits every counted loop. Its preservation
and reflection theorems cover nested counted loops and their
interaction with saved frames, local evaluation, and unbounded loops.
Load the repeat file after the dip and loop linker files, then load
the framed compiler and reflection.

## Complete partial-recursive compiler

[pr-to-tm-general.elf](../computability/pr-to-tm-general.elf) checks total
compilation of every arity-indexed register program and every
partial-recursive function. `rrtm-pr-native-build` takes the source
function and returns a finite native single-tape transition table with
state zero as entry and a boundary-exit state equal to its row count.

The canonical input from `rrtm-pr-input-build` starts at state zero on
the first cell of the bank, with an empty left stack. Each argument is
a run of ones followed by a blank. A zero sentinel and an explicit
blank guard follow the last argument, with an empty right suffix.
For arity zero, the head starts on that sentinel. The output is the
one-register bank under the final head. Its unary run gives the same
`prtm-output` observation used by the earlier Turing developments.

- `rrtm-pr-native-preserve` converts a source evaluation into a native
  `tm-halts` derivation and a unary observation of the same result.
- `rrtm-pr-native-reflect` converts any native `tm-halts` derivation
  from the canonical input into a source evaluation and a unary
  observation of its result.
- `rrtm-pr-native-complete` recovers the source evaluation at any
  value observed at the native halt.
- `rrtm-pr-preserve` and `rrtm-pr-reflect` allow arbitrary left
  scratch and a specified right suffix. They certify that the final
  guard has the same right suffix as the input guard.

Load this file after framed reflection and the source register
preservation and reflection files. A query checks the complete
calling convention and both evaluation directions on successor.
