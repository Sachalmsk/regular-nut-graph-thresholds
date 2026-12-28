# Review guide · Sharp orbit thresholds for regular nut graphs

**Sacha Lamsika · 28 December 2026 · AI-assisted research draft**

This guide accompanies the Lean sources and the local verification records. The test ID is provisional. No independent endorsement, priority or official platform decision is claimed.

## Statement for review

Write $Ad(d,n,m)$ for the existence of a simple undirected $d$-regular nut graph admitting an automorphism consisting of $n$ cycles of common length $m$. Let $d\ge 3$ and $L\ge 1$ be integers. Then

$$
\left(\forall n\ge L\ \forall m\ge 1,\quad Ad(d,n,m)\ \longleftrightarrow\ 2\mid dnm\right)
\quad\longleftrightarrow\quad L\ge T(d).
$$

For $d=3,4,6,8,9,10,14$, the respective values are $17,14,12,14,15,15,19$. At all other degrees covered by the theorem, $T(d)=d+4$.

This addresses the eventual threshold in [Problem 17, p. 19, Bašić and Damnjanović](https://arxiv.org/pdf/2411.16904#page=19). The complete classification below the threshold is outside the claim.

### Translation checks

- The paper's orbit count is $\ell$, our $n$. The factor multiplying $\ell$ in the order is our $m$. The graph has $nm$ vertices. A generator of a cyclic automorphism group acts by one cycle per orbit. Labelling each cycle consecutively gives the coordinates used by `Vertex` and `turn`. Conversely, preservation under this simultaneous shift gives the required cyclic group. The convention includes the trivial group when $m=1$.
- The model uses lists of neighbours. `degree`, `distinct`, `loopless` and `symm` enforce the intended interpretation. Neighbour order is irrelevant to all sums. The field `cyclic` checks adjacency in both directions under the shift.
- `FullNullLine` asserts a full-support null vector and proportionality of every null vector to it. Integer adjacency matrices have the same rank over the rationals and reals, as witnessed by minors. A rational basis of the nullspace is also a real basis after extending scalars. In nullity one, changing the nonzero generator preserves its zero coordinates. This explains the choice of rationals in the formal statement.
- Neither the proof nor the statement classifies the possible orbit lengths at every smaller orbit count. The integer $L$ is a lower bound on the number of cycles. The order is $nm$.

## Proof map

Start with `Essai_Lean/statements/nut-threshold-local.lean`, then `Essai_Lean/reductions/nut-threshold-local.R2.lean`. The latter's four hypotheses have these roles.

1. **R2.H1.** The uniform argument handles parity and construction. The general obstruction is the absence of ordinary regular nut graphs of order $d+3$. Four smaller exclusions sharpen the base of the construction. The residual test is an ordinary graph at order $T(d)-1$.
2. **R2.H2.** Exclude degree 3 at order 16.
3. **R2.H3.** Exclude degrees 4 and 8 at order 13, using a common quartic catalogue.
4. **R2.H4.** Exclude degree 9 at order 14 and degree 14 at order 18. The relevant complements are respectively quartic and cubic. Both use a diagonal shift. Each branch has an upper counting bound and a matching lower bound with a spectral condition.

### Why disconnected representatives can be set aside

Write $A$ for the adjacency matrix of the enumerated graph, of degree $k$ on $N$ vertices. In a direct test, use $B=A$. In a complement test, use $B=I+A$. Indeed, the complement has adjacency $C=J-I-A$ and degree $N-1-k>0$, where $J$ is the all-ones matrix. Summing the entries of $Cx=0$ gives $(N-1-k)\sum_i x_i=0$. Summing those of $Bx=0$ gives $(k+1)\sum_i x_i=0$. Each kernel therefore lies in the zero-sum subspace, where $C=-B$. The two kernels coincide.

A nonempty proper subset closed under neighbours splits $B$ into two diagonal blocks. If a null vector had full support, restricting it to either block and extending by zero would yield two linearly independent null vectors. This contradicts nullity one. The argument applies even when the complement itself is connected.

### Witnesses on connected representatives

If $Bv$ is nonzero only at one coordinate, symmetry forces every null vector to vanish there. If $Bv=0$ and $v$ is nonzero with a zero coordinate, any one-dimensional kernel containing $v$ fails the full-support condition.

### Finite coverage

Use an upper bound on the number of distinct labelled graphs obtained by a degree recurrence. Bound the number of labellings producing any one labelled copy from above by successive colour refinements. This gives a lower bound for each orbit. A strictly increasing isomorphism invariant on the supplied list guarantees disjointness. The lower bounds sum to the upper bound. An additional labelled graph missing from those orbits would violate that bound.

For an example, open the first proof under `R2.H4.R1.H2.R1.H2.R1`. Its critical declarations include `Mass.cost_bound`, `Mass.orbit_step`, `Sig11.sig_iso`, `Mass.sector_one`, `Mass.sector_cat`, `Mass.spectral_ok` and `Mass.cert`. Each batch is justified by `decide +kernel`. Concatenation uses disjoint half-open intervals. An arbitrary choice of data, pivots or interval boundaries cannot supply an unverified hypothesis to the result.

## Witness-independent check

The following counts come from exact row elimination using the supplied adjacency lists, without using the rejection vectors. For the last two rows the program constructs the graphs of the requested high degree directly, then compares their nullities with those of the corresponding diagonal shifts. The degree-8 row is measured on the diagonal shift.

| Degree | Order | Nullity 0 | 1 | 2 | 3 | 4 | 5 |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 3 | 16 | 2,552 | 1,010 | 397 | 75 | 26 | 0 |
| 4 | 13 | 8,023 | 2,214 | 471 | 58 | 12 | 0 |
| 8 | 13 | 7,959 | 2,301 | 449 | 63 | 6 | 0 |
| 9 | 14 | 67,036 | 17,085 | 3,578 | 380 | 86 | 3 |
| 14 | 18 | 26,262 | 11,099 | 3,233 | 587 | 120 | 0 |

All 33,709 nullity-one cases have a generator with at least one zero. The 155,085 cases count the shared quartic catalogue of order 13 twice, once for each test. The numerical work is auxiliary. The formal certificates cover the proof obligations independently.

## Verification boundary

The package follows the [Left to Solve reduction protocol](https://github.com/lefttosolve2/open-math-agents). Each proof uses the name `OMA.solution` in isolation. For this reason, concatenating the sources is not a replay procedure. The one `sorry` in the statement template is intentional. The original controller checks each reduction or solution against the exact target and verifies the absence of `sorryAx` and non-standard axioms. The local composition check verifies that the 68 leaf types imply the original statement type. `verifier.py` matches all 68 solution targets to the leaves of that implication. There are no missing leaves.

For a fresh replay with Lean 4.33.1, Lake, Git, Bash and Python 3.12, use these commands from the archive root.

```sh
sha256sum -c SHA256SUMS
python3 -I Essai_Lean/verifier.py
bash Essai_Lean/prepare.sh
bash Essai_Lean/raccord.sh
bash Essai_Lean/replay.sh all
```

The first two commands only inspect stored material. The preparation step fetches dependencies. The last two commands run Lean. Individual subsets are documented in the French README. Two separate checks on malformed inputs are available through `bash Generation/controls.sh` and `python3 -I Intervalles/negative.py Essai_Lean Suite Intervalles/manifest.json`. These commands do not send a solution to a server.
