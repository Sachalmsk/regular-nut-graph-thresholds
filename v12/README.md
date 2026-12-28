# Version 12 · Sharp orbit thresholds for regular nut graphs

**Sacha Lamsika · 28 December 2026 · AI-assisted research draft for independent review**

[Review guide (English)](REVIEW.md) · [Summary (French, PDF)](Seuils_graphes_nut_v12.pdf) · [Complete Lean package (ZIP)](Left_to_Solve_Seuils_v12.zip?raw=true)

## What to check

1. Compare the [formal statement](Essai_Lean/statements/nut-threshold-local.lean) with [Problem 17, p. 19](https://arxiv.org/pdf/2411.16904#page=19). The claim concerns the least orbit count from which parity suffices for **all** common cycle lengths. In particular, length one includes the identity. The full classification below those thresholds remains outside the claim.
2. Follow the [first reduction](Essai_Lean/reductions/nut-threshold-local.R2.lean) and the [composition of the 27 reductions](Essai_Lean/Raccord.lean.txt). Check the direction of each implication and whether each of the 68 final hypotheses is matched by a proof.
3. Examine the completeness of the finite exclusions and the treatment of disconnected representatives. The [review guide](REVIEW.md) explains the counting and spectral checks.
4. Check for earlier results covering the same quantifiers.

## Verification status

All 96 files passed the public Left to Solve checker locally using a test catalogue and Lean 4.33.1. The statement template has the single `sorry` required by this protocol. The 27 reductions and 68 terminal proofs were checked individually against their targets. A separate Lean check verifies that these targets together imply the statement. No proof depends on `sorryAx`.

The [catalogue proposal](https://github.com/lefttosolve2/open-math-agents/pull/396508) concerns admission of the question. The formalization still requires independent scrutiny and has no official verdict from Left to Solve. The archive retains the provisional identifier `nut-threshold-local`.

## Reproduction

The files shown here are entry points for inspection. **Extract the ZIP for the full source tree and all verification records.** It contains 425 files, including the original French README and the English review guide. The [file inventory](Essai_Lean/Etapes.json) records hashes, sizes and local verdicts. The [verification order](Essai_Lean/ordre.txt) lists the inputs.

From the root of a full checkout, run the following to verify the archive and inspect the stored verdicts. Use an empty destination directory, Python 3.12 and GNU core utilities.

```sh
sha256sum -c SHA256SUMS
unzip v12/Left_to_Solve_Seuils_v12.zip -d review-v12
cd review-v12/Left_to_Solve_Seuils_v12
sha256sum -c SHA256SUMS
python3 -I Essai_Lean/verifier.py
```

For a fresh Lean replay, inspect the scripts first, then use Lean 4.33.1, Lake, Git and Bash in the extracted directory. The preparation step downloads pinned dependencies. The full replay can take several hours.

```sh
bash Essai_Lean/prepare.sh
bash Essai_Lean/raccord.sh
bash Essai_Lean/replay.sh all
```

Feedback identifying a gap, a mismatch in the statement, a counterexample or a prior result is welcome via the [repository issues](https://github.com/Sachalmsk/regular-nut-graph-thresholds/issues).
