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
- `pl/unification-solver.elf` defines success and failure traces
  and checks totality of the worklist solver. Elimination
  strictly decreases the number of available metavariables.
  Other recursive actions strictly decrease a budget that
  counts the remaining equations and their arrow decompositions.
- `pl/unification-correct.elf` proves soundness and most
  generality. `fu-success-sound` constructs a solution to the
  original equations from a success trace. `fu-success-factor`
  takes any other solution into any finite context and gives a
  substitution from the residual context whose composition with
  the solver's result equals that solution.
- `pl/unification-failure.elf` proves definitive failure.
  `fu-failure-refutes` turns any failure trace and purported
  solution into an inhabitant of the empty contradiction type.
  Constructor clashes cannot occur under a substitution. A
  proper occurrence survives substitution as a proper subterm,
  which would have a strictly smaller constructor count than
  itself. This file uses the addition witness in `math/euclid.elf`.
- `pl/unification-examples.elf` checks a successful arrow
  decomposition and a concrete factorization through its most
  general solution. A second query checks rejection of a cycle
  exposed by elimination rather than appearing in the first
  equation.

The entry point is `fu-solve`, which produces a trace of one
of the two outcomes for every closed finite worklist. These
results concern first-order finite type terms. Generalization
and inference for polymorphic let bindings are separate.
