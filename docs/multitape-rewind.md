# Rewind and re-entry on the native marked tape

[The rewind proof](../computability/multitape-marked-rewind.elf)
checks a marked word terminated by an extra separator, with a root
sentinel and explicit exterior blank to its left. `mw-segments-build`
builds a segment for each tape in any tape vector with any given
trailing word. The canonical trailing word is the single terminal
separator.

`mc-rewind-past-time` walks a traversed prefix backward at one native
state. It reconstructs the original right stack and preserves the
left context. `mc-rewind-unit-time` uses that proof for an assembled
rewind block, crosses the root sentinel to its exterior blank, and
returns to the sentinel at the resolved destination. For a prefix of
width `W`, the path preserves the complete encoded tape and takes
`2W + 3` ticks. It also applies to an empty tape vector, where the
terminal separator immediately follows the root.
[Counted rewind proof](../computability/multitape-cost-rewind.elf)

Load the rewind rows after `multitape-marked-transfer.elf` and the
counted proof after `multitape-cost-read.elf`.
