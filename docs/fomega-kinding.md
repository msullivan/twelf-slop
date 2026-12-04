# System Fω kinding metatheory

The [kinding development](../pl/fomega-kinding.elf) proves three properties
of kinding in System Fω. Load it after `fomega.elf`, `fomega-par.elf`, and
`fomega-conversion.elf`.

- **Type subject reduction.** `fo-par-kinding` preserves a type's kind under
  one parallel reduction. Its type-level beta case contracts the argument and
  the body separately and applies LF substitution to the resulting kinding
  derivations. `fo-red-kinding` extends preservation to any finite sequence.
- **Kind uniqueness.** `fo-kinding-unique` produces equality of the kinds
  in any two kinding derivations for the same type. The abstraction case
  recurses under a fresh well-kinded variable. A proof-indexed equality
  carries the result out of that context by instantiating the variable with
  a closed inhabitant of its kind. `fo-conv-kinding-unique` applies subject
  reduction along the two paths to the common reduct and then uses uniqueness.
- **Typing regularity.** `fo-of-kinding` shows that a term typing derivation
  yields a type of kind `star`. When entering a term abstraction, the
  proof extends the context with a typing assumption and its regularity
  witness. LF substitution supplies the instantiated kinding derivation
  in the type-application case.

Twelf checks totality in contexts of well-kinded type variables. Regularity
also admits term-variable assumptions with a regularity witness. Closed
terms and types are covered by the empty case of these worlds.
