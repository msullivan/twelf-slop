# Rewind and re-entry on the native marked tape

The generic marked tape stores a root sentinel with an explicit blank
on its left. The word on the right has one separator after each tape
segment and a final separator. `mf-rewind-frame` describes the marked
cells crossed before the root. `mf-rewind-run` walks them backward
without changing their values, crosses the root to the left blank,
and returns right to the root at the resolved target state. The
result contains the entire marked word, including the final separator.
The same operation applies to the empty tape vector.
[Rewind rows and path](../computability/multitape-finite-control.elf) ·
[Preserved frame](../computability/multitape-finite-frame.elf)

`mf-run-rewind` locates the generated rewind block in the assembled
table and produces the exact counted path. For a traversed prefix of
width `W`, the path takes `W + 3` moving ticks. The three additional
moves handle the root and the transfer through the left blank.
[Counted rewind](../computability/multitape-finite-sweep.elf)

The control and frame signatures load before assembly and the counted
sweeps. [Checked signature order](../sources.cfg)
