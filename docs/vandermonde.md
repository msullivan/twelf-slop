# Vandermonde's identity

For fixed lengths `M` and `N` and total weight `K`, cutting a binary
word after its first `M` bits gives a prefix of weight `I` and a suffix
of weight `J`, where `I + J = K`. Every such pair can be concatenated.
[The cut relation](../math/vandermonde-split.elf) records the length and
weight additions and the three words. The totality checks for
`bc-cut-split` and `bc-cut-append` give both directions. The uniqueness
checks determine the split weights and words from the whole word and
determine the whole word from the pair.

The checked binomial ranking and unranking operations lift the cut
to finite indices. `bc-cut-ranked-split` takes a rank in the whole
interval and gives a split weight and two ranks, one in each interval
for the corresponding factor. `bc-cut-ranked-append` takes a split
weight and ranks in the two factors and gives the rank in the whole
interval. The shared relation `bc-cut-ranked` combines the same cut and
ranking derivations in both directions. The underlying cut is unique,
and each factor's rank is unique for a fixed counting derivation.

[The numeric proof](../math/vandermonde-sum.elf) proves the identity
`C(M+N,K) = Σ_{I=0}^K C(M,I) C(N,K-I)`. The convolution evaluates its
terms in descending order of `I`. An offset on the second weight
lets `bc-vander-convolution-step` prove the convolution's Pascal
recurrence as the first length increases. Its proof distributes each
product over the two terms of Pascal's rule and rearranges the
additions. `bc-vandermonde-sum` constructs the resulting sum for any
counting derivation at length `M+N`. `bc-vandermonde-equality` compares
that count with any derivation of the convolution. The count rules
supply zero when a weight exceeds a length, which handles empty
summands without additional restrictions.

The example checks the split of four positions into two blocks of
length two at weight two. Its convolution gives the six size-two
subsets.

Load `math/vandermonde-split.elf` after `math/binomial-bijection.elf`
and `math/vandermonde-sum.elf` after those files and `math/crt.elf`.
The numeric proof reuses the natural arithmetic lemmas in the
Euclidean division and CRT developments.
