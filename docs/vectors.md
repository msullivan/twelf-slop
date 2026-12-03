# Length-indexed vectors

`templates/vec.gelf` is parameterized by an element type. It defines
empty vectors and cons, with the Peano length in the type. Concatenation
is total and produces a vector whose length is the sum of its inputs.

Lookup and point update take a natural index and a proof that it is
strictly below the vector's length. Lookup returns a unique element.
Update returns a unique vector of the same length. Reading the updated
index returns the replacement, while lookups before and after that index
retain their original values. Writing back the original value is an
identity update, and writing twice at one index gives the same result
as the second write alone.

`instances/collections.elf.in` checks lookup and update at the second
position of a length-two natural vector.
