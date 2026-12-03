# Verified addresses for the multitape macro graph

[The plan proof](../computability/multitape-marked-plan-proof.elf)
checks that each source table row has an entry in the completed list
of control units. A row's certificate locates every read branch,
the stop or action leaf selected by that branch, and each edit and
rewind in a continuing action. All lookups refer to the same completed
list of units. A separate certificate locates the common halt unit
at index zero.

Twelf checks this for every planning derivation through
`mp-plan-layout`. It takes an `mp-plan` derivation and returns its
`mp-source-layout` and the common halt lookup. Load the plan proof
after `multitape-marked-plan.elf`.
