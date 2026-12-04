# Indexed ternary multitape machines

`mt-table T` abbreviates `it-table it-stays/allowed T 3 S` with an inferred row count
`S`. The empty table has zero rows and each row constructor increases
the index by one. State labels are naturals, so a jump beyond the end
still stops at its original address.

The register-machine compiler builds these sized tables directly.
The tape-extension and sequential-link constructors also build
sized tables. Their explicit size parameters let Twelf track the
output lengths independently of the source terms.

The [indexed multitape compiler](indexed-tm-legacy-multitape.md)
passes the sized input directly to the marked-word compiler.
