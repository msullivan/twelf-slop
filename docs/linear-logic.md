# Multiplicative-additive linear logic

The development uses a one-sided sequent calculus for propositional
multiplicative-additive linear logic (MALL). It has polar atoms, tensor
and par with their units, and additive conjunction and disjunction with
their units. It includes exchange and omits mix and exponentials.

- [linear.elf](../logic/linear.elf) defines formulas, linear negation, and
  the cut-free calculus. Contexts are trees whose leaves are individual
  formula occurrences. The structural equality witnesses associativity,
  exchange, and removal of empty contexts. Tensor joins the resources from
  its two premises. Each branch of additive conjunction receives the
  same context, and the positive unit `ll-one` only proves a singleton
  sequent. Additive truth has its usual zero-premise introduction.
- [linear-context.elf](../logic/linear-context.elf) proves that a selected
  occurrence can be followed backward through a structural equality.
  It also proves that putting a deleted occurrence back recovers an
  equivalent context.
- [linear-cut.elf](../logic/linear-cut.elf) proves admissibility of cut.
  Given a dual pair of formulas, cut-free derivations containing them,
  and a deletion witness for each occurrence, `ll-cut` constructs a
  cut-free derivation of the joined remainders. A logical rule with the
  cut formula in its surrounding context is rebuilt after cutting its
  premise or premises. A principal multiplicative cut recurses on both
  subformulas, and a principal additive cut follows the positive
  branch choice. Twelf checks coverage and termination with a
  lexicographic order on the duality derivation and the two input
  derivations.

- [linear-eliminate.elf](../logic/linear-eliminate.elf) gives the calculus
  an explicit cut constructor. The total translation `ll-eliminate`
  recursively removes nested cuts and returns a cut-free proof with
  exactly the original conclusion. The reverse embedding `ll-embed`
  checks the converse implication.
- [linear-identity.elf](../logic/linear-identity.elf) proves identity
  expansion. For every formula and dual, `ll-identity` derives the
  two-formula sequent from atomic identities and the logical rules.
- [linear-examples.elf](../logic/linear-examples.elf) checks a principal
  tensor/par cut with unit subcuts and expands a compound identity.

- [linear-analytic.elf](../logic/linear-analytic.elf) proves the
  subformula property. Every occurrence in any sequent of a cut-free
  derivation is a subformula of an actual conclusion occurrence. Its
  empty-sequent consistency theorem also rules out an empty conclusion
  for the calculus with cut.

- [linear-resource.elf](../logic/linear-resource.elf) characterizes
  derivability of purely atomic sequents, even when the input proof
  uses cut. Every such sequent is structurally equivalent to exactly
  one dual pair. It rules out a singleton atom and an initial pair
  enlarged by any extra atom, including a repeated copy of either
  member. Its size analysis uses the natural-number development.

- [linear-search-bound.elf](../logic/linear-search-bound.elf) gives a
  constructive bound on backward search depth. Its weight counts every
  formula node in the sequent and ignores the shape of the context tree.
  Exchange preserves this weight. Every logical premise has weight at
  least one less than its conclusion. The total theorem `ll-search-bound`
  takes any chain of backward rule-premise selections and returns a
  natural-number proof that the number of logical steps is at most the
  initial weight. `ll-occurrence-path` extracts such a chain from a
  selected occurrence in a cut-free proof. The bound counts transitions
  to premises, so it excludes terminal rules and exchange. The
  [decision procedure](linear-search.md) combines this bound with
  exhaustive enumeration of rule choices modulo exchange.

Load the files in the order above, with [nat.elf](../math/nat.elf)
loaded before the resource analysis and the search bound.

The encoding uses ordinary LF and makes the linear contexts explicit.
For another formulation of one-sided linear sequent rules, see
[the LLF cut-elimination case study](https://www.cs.cmu.edu/~iliano/projects/LLF/cut-elim/cll.html).
