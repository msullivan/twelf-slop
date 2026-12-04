# Cook–Levin runtime clause emitter

The stack programs in `computability/cook-levin-emit-*.elf` write the
tableau CNF in the same packed bit grammar used by `tab-code`. They
prepend bits to register zero, so clients emit later clauses first.
At packet boundaries, this register contains a top-first bit word with
one explicit terminal blank. Unary counter registers use a blank after
the unary prefix. The seven-register guarded programs leave their
last register empty.

| Signature | Checked result |
| --- | --- |
| `cook-levin-emit-literal.elf`, `cook-levin-emit-index.elf` | The literal writer computes the sum of its unary index and offset, emits the signed index, and restores its counters. |
| `cook-levin-emit-shift.elf`, `cook-levin-emit-block.elf` | The compiled local CNF emits exactly the clauses at a runtime tableau offset. |
| `cook-levin-emit-weaken.elf`, `cook-levin-emit-offset.elf`, `cook-levin-emit-rows.elf` | A fixed loop for a supplied local CNF uses runtime row count and stride, producing the copies at offsets from zero to the last transition. |
| `cook-levin-emit-packed.elf` | Clause segments compose exactly, and a unary runtime variable count supplies the packed formula header. |
| `cook-levin-emit-copy.elf`, `cook-levin-emit-frame-copy.elf`, `cook-levin-emit-frame-mask.elf` | Runtime indices give exact unit and copy packets. Consecutive copy columns of runtime width give the copy-only mask formula. |
| `cook-levin-emit-guard-reg.elf`, `cook-levin-emit-guard.elf`, `cook-levin-emit-guarded.elf` | The guard program reads the indices in a reverse-packed guard register, adds the guard to the clause body, and restores the register. The guard sign pattern determines the program. |
| `cook-levin-emit-guarded-copy.elf`, `cook-levin-emit-guarded-frame.elf` | Runtime guarded units, equality packets, and consecutive copy slices emit the corresponding guarded formula. A blocked action emits its guard as a single clause. |
| `cook-levin-emit-mask-slice.elf` | Separately compiled slices concatenate to the full update formula. Each in-bounds move has a six-column local mask between two copy-only slices. |
| `cook-levin-emit-local-mask.elf` | A fixed mixed mask compiles once and writes exactly its guarded constant and copy clauses for any runtime row and guard indices. |
| `cook-levin-emit-guard-load.elf` | A runtime unary counter can be copied onto the packed guard bank and later removed without altering the other banks. |
| `cook-levin-emit-copy-slice.elf` | A fixed window writer runs the exact guarded copy-prefix, local update, and copy-suffix programs with runtime widths and indices. |
| `cook-levin-emit-head-loop.elf` | A fixed packet runs at decreasing head markers while both unary loop counters are drained. Packet formulas appear in ascending order. |
| `cook-levin-emit-head-packet.elf` | A head packet loads shared guards, runs the three symbol alternatives, and releases the guards. Exact clause proofs relate these runs to the standard head case and outer state guards. |
| `cook-levin-emit-insert.elf` | Any stack program can preserve an extra bank at any position. The nine-bank lifting keeps the marker, remaining count, and final scratch in their assigned positions. |
| `cook-levin-emit-head-setup.elf` | A scan packet copies its runtime marker into the transient source register, executes the guarded packet, and restores the original loop state. |
| `cook-levin-emit-edge-scan.elf` | Separate fixed left and right boundary packets compose with one interior packet in the correct frame order. |
| `cook-levin-emit-tape-schedule.elf` | A schedule of guarded candidate executions gives the exact standard tape-case formula under the control-state guard and executes as the fixed counted scan. |
| `cook-levin-emit-state-schedule.elf` | A static sequence of control-state packets executes in reverse order and writes exactly the standard transition formula in state order. |
| `cook-levin-emit-runtime-rows.elf` | A fixed thirteen-bank loop executes the stride reduction and transition program for each runtime row. Its output satisfies the exact shifted row sequence. |
| `cook-levin-emit-row-reduce.elf` | The fixed offset reduction copies the runtime stride, subtracts it, restores both scratch banks, and preserves every other bank. |
| `cook-levin-emit-state-banks.elf` | The fixed control-case prelude initializes head count, old row cursor, and guard address from runtime row geometry and a static state ordinal. |
| `cook-levin-emit-wide-scan.elf` | The head loop accepts a fixed packet that can read additional trailing geometry banks, while preserving those banks across the scan. |
| `cook-levin-emit-motion-banks.elf` | The fixed action prelude initializes destination and source endpoints from runtime stride and offset. |
| `cook-levin-emit-motion-widths.elf` | Pack runtime prefix and suffix cell counts as tripled bit widths. Both original counts and the other banks are preserved. |
| `cook-levin-emit-motion-counts.elf` | Compute the packed copy widths from the live candidate countdown and cell count, including the two-cell update and each boundary adjustment. |
| `cook-levin-emit-controller-lift.elf` | Lift each guard or window writer into the fourteen-bank controller while preserving its geometry and readout banks. |
| `cook-levin-emit-motion-run.elf` | The concrete fixed motion packet prepares its widths and endpoints, runs the exact guarded tape-mask emitter, and restores the work banks. |
| `cook-levin-emit-control-run.elf` | A fixed control mask runs at the current row offsets, writes exactly its guarded formula, and restores its transient counters. |
| `cook-levin-emit-stop-run.elf` | The halted verifier action copies the whole tape using its runtime cell width and endpoints. |
| `cook-levin-emit-wide-head.elf` | A fixed full-controller packet loads the live marker triple, writes the three guarded action blocks, and releases the triple. |
| `cook-levin-emit-action-plan.elf` | Compile each verifier state and boundary class to one fixed head packet. Only the verifier table and static symbol and action choices determine this code. |
| `cook-levin-emit-site.elf`, `cook-levin-emit-action-geometry.elf`, `cook-levin-emit-action-run.elf`, `cook-levin-emit-head-run.elf` | The fixed head code executes all supported boundary paths and verifies its exact guarded candidate formula on runtime geometry and dynamic guards. |
| `cook-levin-emit-wide-edge.elf`, `cook-levin-emit-state-run.elf` | Compile one complete fixed state controller with specialized edge packets, and preserve trailing geometry through the scan and cleanup. |
| `cook-levin-emit-controller-rows.elf` | The fourteen-bank row loop keeps the runtime cell count available to its transition packet and uses fixed stride subtraction. |
| `cook-levin-emit-interior-run.elf`, `cook-levin-emit-state-tape.elf`, `cook-levin-emit-transition-run.elf` | Execute every interior and boundary case of a fixed state program, then execute the statically compiled state sequence for one complete row pair. |
| `cook-levin-emit-transition-rows.elf` | Compile the transition loop once from the verifier. At runtime it computes and writes the exact standard shifted row sequence, with the supplied runtime cell count, stride, initial offset and time. |
| `cook-levin-emit-state-meter.elf`, `cook-levin-emit-wide-edge-cost.elf`, `cook-levin-emit-state-priced.elf` | Charge the real state execution for setup, all candidate packets, and cleanup with a fixed polynomial evaluated at the raw input length. |

The fixed row loop starts with an arbitrary packed tail of clauses and
prepends every transition row. It clears the runtime row offset and time
counters, keeps the stride and cell count, and leaves its working banks
ready for the next tableau phase. Initialization, acceptance, and native
output serialization supply the other phases of the reduction.
