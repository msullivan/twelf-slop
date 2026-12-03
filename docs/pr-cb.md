# Effective Schröder–Bernstein for size-increasing numeric injections

The input functions are unary primitive-recursive programs.
Each evaluation strictly increases its numeric input, and
injectivity is supplied as a certificate on actual evaluations.

A primitive-recursive predecessor search for an image (y)
tests all candidates below (y). It returns zero if there is
no preimage and (x+1) for an actual preimage (x). Under
injectivity, an actual evaluation at (x) is enough to recover
exactly (x+1) from its image. The bounded minimum proof
identifies the candidate it stores rather than merely showing
that some candidate passed.
[Bounded predecessor search](../computability/pr-cb-predecessor.elf)
