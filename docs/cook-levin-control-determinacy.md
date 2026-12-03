# Exact transition compiler determinacy

Load `computability/cook-levin-emit-control-determinacy.elf` after
`cook-levin-step-control.elf` and
`cook-levin-emit-accept-row.elf`.

`cl-step-control-determinate` proves equality of the ordered CNF
outputs for any two witnesses of `cl-step-control` with the same
machine, state, tape width, register views, and control selector.
Its component theorems cover tape sites, scanned symbols, guard
prefixes, masks, and native actions. The proof excludes a ready mask
and a boundary blockage for the same action at the same site.

The equality is `ce-accept-form-eq`, which preserves exact literal
signs, variable indices, and clause and literal order.
`ce-accept-block-cast` transports the corresponding packed encoding
and its exact bit count across this equality.
