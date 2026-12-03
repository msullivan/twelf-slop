# Generic LF templates

Gelf specializes LF source at build time. The tool uses Standard ML and emits
a plain Twelf signature on standard output.

A template has extension `.gelf` and begins with a title, authorship, and
parameter declarations. Each parameter denotes one existing LF constant.

```twelf
%% Lists over a specified element type
%% misc-slop contributors
%% param el : type

list-${el} : type.

list-${el}/nil  : list-${el}.
list-${el}/cons : ${el} -> list-${el} -> list-${el}.
```

Dependent signatures can name earlier parameters in header types. For
example, `%% param element-map : src -> dst -> type` declares a relation
parameter, and `%% requires element-map : %mode +X -Y; %worlds (); %total on X`
records the contract used by proofs in the template.

A host file can interleave ordinary LF declarations with template
invocations. The path is relative to that host file.

```text
%gelf ../templates/list.gelf el=nat .
```

The final dot is a separate token. Put a standalone backslash at the end
of each line that continues onto the next. Paths contain no whitespace,
and arguments are named. Values are lowercase LF identifiers with digits,
hyphens, slashes, and primes supported after the first character. Placeholders work inside
identifiers, in LF terms, and in comments. Host invocations inside delimited
comments are kept as text. Expansion is one level deep. Include any template
used by a build target among its Make prerequisites.

Gelf checks binding names, identifier syntax, and placeholder references.
Header types and requirements describe the contract for readers. Twelf
checks the emitted LF declarations, mode ordering, and totality in each
concrete signature. Type-checking substitutions against the header itself
and checking templates independently of their instances are open work.

## Checked examples

- [List template](../templates/list.gelf) defines nil, cons, and concatenation.
  For any two closed lists it constructs an append derivation with a result.
  It also proves that appending the empty list on the right preserves the
  original list.
- [Map template](../templates/list-map.gelf) takes two list types, their
  constructors, and a total element relation. Its checked totality statement
  yields an output list and a derivation of the lifted relation for each
  closed input list. The map preserves the list shape by its constructor
  rules.
- [Example signature](../instances/lists.elf.in) creates lists over bits and
  flags, then lifts a total bit-to-flag relation over those two list types.

`make smlnj` checks the SML source quickly during development. From an
interactive SML/NJ session in this directory, run
`CM.make "gelf/sources.cm";` and then
`Gelf.render "instances/lists.elf.in";`. The production executable from
`make` is `build/gelf`, compiled with MLton.
