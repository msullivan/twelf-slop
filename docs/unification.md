# First-order unification of finite types

The language has metavariables, Bool, and binary function
types. A metavariable is indexed by the size of its context,
and a substitution is a finite vector mapping one context to
terms over another. A solution maps both sides of each equation
to the same type.

Load the following files after `math/nat.elf`.

- `pl/unification.elf` declares finite contexts, type terms,
  substitutions, equation lists, and their solution relation.
- `pl/unification-substitution.elf` proves that substitution
  and composition are total and that solutions transport across
  substitution of an equation list.
- `pl/unification-identity.elf` constructs identity substitutions
  and checks their action on variables, terms and compositions.
- `pl/unification-eliminate.elf` checks whether deleting a chosen
  metavariable from a type is possible. It either renumbers the
  surviving type into the smaller context or locates an
  occurrence of the variable.
- `pl/unification-elimination-typing.elf` checks the local
  elimination rule. If a variable has no occurrence in the
  right-hand side, the rule builds a solving substitution
  into the smaller context. Every other solution to that
  equation factors through the substitution by restriction.
