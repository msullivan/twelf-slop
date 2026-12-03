# Adjacent grouping by key

`templates/list-group-by.gelf` groups a list by an element-to-key
relation with a total key builder. It maps each value to a key, uses
the key type's existing run-length encoder, and uses the resulting
run boundaries to group the original values. Each group stores its
key, a first value, and a list of remaining values. Equal keys that
reappear after a different key belong to separate groups.

`templates/list-group-by-laws.gelf` checks the grouping's output.

- `group-flatten-roundtrip` proves that flattening the groups recovers
  the exact source list in order.
- `group-code-key-runs` certifies that each group's elements map to
  its declared key and that its size equals the corresponding key
  run length. `group-all-key-lookup` returns that key witness at any
  successful lookup within a run.
- `group-code-certified` returns the flattening and same-key
  certificates together with evidence that every adjacent pair of
  group labels differs. The groups are therefore maximal contiguous
  equal-key runs.
- `group-code-keys` recovers the element-wise mapping and the exact
  run-length encoding of the mapped list.

The instance uses items with a bit key and a separate natural
payload. On keys `[0,0,1,0]`, it checks that the first two distinct
payloads go into one zero-key group, the final zero-key item stays
in a separate group, and flattening recovers all four original
items. The generated `build/list-group-by.elf` follows the
run-length signature.
