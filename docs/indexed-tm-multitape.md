# Assembling ternary multitape machines

Legacy `mt-table T` is the ternary multitape specialization of
the shared assembly syntax. To resolve its labels, use
`asm-assemble-build` with tape count `T`, alphabet size three,
and `tm-symbol/blank`. The result is an indexed
`it-machine T (nat/s S) 3`, where `S` is the number of
assembly rows. Present labels keep their ordinals and missing
labels map to one explicit stop row.

`asm-configuration-build` constructs the bounded start with
the exact original tape vector. `asm-halts-forward` and
`asm-halts-reflect` both preserve the recorded final tape
vector and count all moves and the stopping tick. Reflection
starts with the raw launch, so it recovers the original raw
halt label even when the bounded run ends at the shared stop.
[Shared assembler and checked example](tm-assembler.md)

For the other direction, [multitape erasure](indexed-tm-legacy-multitape.md)
converts a ternary indexed machine with zero as blank into a
table whose raw labels are the exact ordinals of its finite states.
