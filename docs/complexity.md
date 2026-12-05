# Multitape simulation costs

The footprint counts explicitly represented cells of a source
configuration. Each tape contributes its left stack, right stack, and
scanned cell. A move can materialize one implicit blank on each tape.
`mc-move-size` bounds the growth of one tape, `mc-tick-size` bounds the
growth of an `N`-tape configuration by `N` cells during a moving tick,
and `mc-halts-size` bounds the final footprint after `T` moving ticks by
the initial footprint plus `N*T`. These results apply to indexed
machines with nonempty alphabets and either motion policy.
[Footprint proofs](../computability/multitape-cost-footprint.elf)

## Counted execution

`mc-ga-path-time` counts every transition of a finite-alphabet moving
path. `mc-gat-halt-time` also counts the final stop. Concatenating
paths adds their counts. The compiler's simulation proof constructs
these witnesses from the actual emitted rows.
[Path time](../computability/multitape-marked-path-time.elf)

With source footprint `S` and `N` tapes, the marked word before the
final separator has width `S + N`. Each segment has its own separator.
`mc-segments-width` gives the corresponding exact formula for a word
with any supplied suffix. [Word width](../computability/multitape-cost-word.elf)

- `gm-read-run` counts one move per traversed cell through the segment
  separator. `mf-read-sweep` combines these paths across the source
  decision tree. The complete read phase takes `S + N` moves.
  [Segment reader](../computability/multitape-marked-reader.elf) ·
  [Sweeps](../computability/multitape-finite-sweep.elf)
- `gm-insert-run` counts `2*K + 3` moves when the suffix before the
  final separator has width `K`. The macro carries the final separator
  into the exterior blank and restores the inserted cell.
  [Insertion](../computability/multitape-marked-insert.elf)
- `gm-edit-run` counts the width of the edited segment plus the extra
  moves recorded by `gm-edit-addon`. An edit which grows a segment
  pays for shifting its remaining suffix. `mf-edit-sweep` adds the
  costs of successive edits. [Editor](../computability/multitape-marked-generic-edit.elf) ·
  [Sweeps](../computability/multitape-finite-sweep.elf)
- `mf-run-rewind` preserves the encoded word and counts `K + 3` moves
  for a traversed prefix of width `K`. The last moves cross the root
  sentinel to the left blank and return at the resolved destination.
  [Counted rewind](multitape-rewind.md)

`mf-tick-forward` counts the native execution fragment for a source
move or stop. `mf-halts-timed` composes the fragments to produce the
exact native count for a source halt from an encoded launch. The
simulation also gives the matching final tape. `mf-halts-lower`
proves that the native count is at least the source move count plus
one for the stop. The old local formulas that counted transfers in
the specialized emitter retired with its tables.
[Counted tick and halt](../computability/multitape-finite-tick.elf)

## Polynomial upper bound

`mc-tick-cap` defines a common cap `B` for a source tick with `N` tapes
and a footprint ceiling `P`.

```text
B(N, P) = 3*P + 8*N + 8 + N*(3*P + 3*N + 12).
```

`mf-halts-upper` proves the same cap for the generic flattener. Its
proof uses the shrinking suffix during the edit sweep and the bound
on represented-cell growth. If the source starts with footprint `S`
and makes `T` moving ticks, the expanded-alphabet execution takes at
most `(T + 1) * B(N, S + N*T)` ticks, including the stop. For fixed
arity this is `O((T + 1) * (S + T + 1))`.
[Upper bound](../computability/multitape-cost-bound.elf)

For a ternary source, the marked alphabet has 13 symbols with index
bound 12. Lowering that tape to ternary multiplies the cap by
`10 * (12 + 3) = 150`. The upper-bound proof constructs a counted
ternary halt. Determinism transfers the bound to any observed halt
from the same encoding. `mc-ternary-time-lower` carries the source
tick lower bound through the same alphabet compilation.
[Ternary composition](../computability/multitape-cost-ternary.elf) ·
[Alphabet compilation cost](alphabet-cost.md)

`sources.cfg` loads the source footprint and marked-word widths before
the physical macros and sweeps, and loads the run bounds after the
counted tick simulation. [Checked signature order](../sources.cfg)
