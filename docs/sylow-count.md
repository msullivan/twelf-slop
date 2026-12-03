# Counting Sylow subgroups

Suppose the enumerated finite group \(G\) has order \(p^a m\), where
\(p\) is prime and \(p\nmid m\). The counting theorems take a
runtime subgroup \(H\) of order \(p^a\), with group inclusion,
distinctness, identity, multiplication, and inverse evidence.

| Checked theorem | Result |
| --- | --- |
| `sn-normalizer-build-${mul}` | Computes a mask for \(H\) and its normalizer \(N_G(H)\). The result includes a subgroup certificate for the normalizer and an embedding of \(H\) into it. |
| `sn-sylow-count-${mul}` | Computes a duplicate-free list of masks in the conjugation orbit of \(H\). For its size \(n_p\), returns \(n_p [N_G(H):H]=m\), a divisibility witness \(n_p\mid m\), and a positive remainder of \(n_p\) modulo \(p\). |
| `sn-orbit-subgroup-${mul}` | From membership in that orbit, constructs the selected runtime subgroup of order \(p^a\), including its closure tables. |
| `sn-orbit-complete-${mul}` | Given any runtime subgroup of order \(p^a\), returns its canonical mask, exact membership embeddings in both directions, and membership in the conjugation orbit. |
| `sn-sylow-count-congruent-${mul}` | Computes the same distinct conjugation orbit with \(n_p\mid m\) and \(n_p\equiv 1\pmod p\). |

Conjugation of masks uses the same action and orbit–stabilizer
construction as left translation. Under conjugation the stabilizer of
the mask of \(H\) is its normalizer. Counting ambient fibers gives
\(n_p\lvert N_G(H)\rvert=\lvert G\rvert\). The runtime Lagrange
theorem supplies \(\lvert N_G(H)\rvert=[N_G(H):H]\lvert H\rvert\).
Cancelling the positive order of \(H\) gives the cofactor identity.
[Normalizer template](../templates/sylow-normalizer.gelf) ·
[Counting template](../templates/sylow-count.gelf)

The congruence uses the action of \(H\) on this conjugation orbit.
Each restricted orbit has size dividing \(\lvert H\rvert\), so any
nonsingleton size is divisible by \(p\). If \(H\) fixes the mask
of \(Q\), it normalizes \(Q\). The checked normalized-product proof
constructs the subgroup \(HQ\) of prime-power order and proves
that \(H\) and \(Q\) have the same members. The canonical masks
therefore agree. The finite partition tally excludes two occurrences
of that fixed code by the cut's membership and absence witnesses.
The prime-free count rules out a tally with no fixed code, leaving
one plus a multiple of \(p\).
[Congruence template](../templates/sylow-count-congruence.gelf) ·
[Normalized product inclusion](../templates/sylow-product-maximal.gelf)

The generated `C4` instance checks a query that constructs its
Sylow two-subgroup and computes exactly one conjugate.
[Checked instance](../instances/sylow-congruence.elf.in)
