# Verifying packed CNF with a bit certificate

The input is the standalone packed CNF word from
[the SAT tableau development](cook-levin.md). The certificate supplies
one bit per declared variable in order of the zero-based indices. The
arity header uses a run of 1 bits followed by 0. Formula and clause
lists use 1 for a cons and 0 for the end. Literals use a sign bit and a
unary variable index followed by 0.

`logic/sat-packed-verifier.elf` defines the verifier on these two bit
streams. It checks the certificate length against the arity header,
then scans each literal, clause and formula. Reading a unary index
advances the assignment cursor to the designated bit. The traversal
counts both advancing and returning the cursor. Each other input
bit is visited once. The acceptance rule requires consumption of the
whole packed word.

`logic/sat-packed-verifier-correct.elf` proves that a successful
traversal parses the packed formula and computes the existing CNF
evaluation. `sv-verification-sound` turns a true evaluation into a
model of the standalone word. `sv-verification-complete` turns a model
into an accepting binary certificate.

`logic/sat-packed-verifier-bound.elf` proves that every completed
verification, including one that evaluates to false, has a certificate
of length at most the packed input length and charges at most twice
that length in cursor visits. `sv-packed-np-witness` combines the model
translation with these bounds. The singleton clause v0 accepts
certificate 1 and rejects certificate 0 in nine visits.

`logic/sat-packed-verifier-input.elf` also gives total raw header and
literal decoders. They distinguish malformed input from valid
decodings and are complete on the corresponding scan proofs.

The count here is for the explicit streaming traversal. Compilation
to a native Turing table and a bound for arbitrary malformed words
are separate obligations.
