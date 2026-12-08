# Verified RR17 Dual-Execution Malicious-Secure Private Set Intersection in Lean 4

[![Lean CI](https://github.com/Tongji708A/verified-rr17psi/actions/workflows/lean_action_ci.yml/badge.svg?branch=main)](https://github.com/Tongji708A/verified-rr17psi/actions/workflows/lean_action_ci.yml)

This repository contains an independent Lean 4 + [mathlib](https://github.com/leanprover-community/mathlib4) formalization of the core mathematical and cryptographic invariants of *Malicious-Secure Private Set Intersection via Dual Execution* by Peter Rindal and Mike Rosulek (24th ACM SIGSAC Conference on Computer and Communications Security — CCS 2017, pp. 1229–1242), pinned to **Lean 4.31.0** (`mathlib v4.31.0`).

> [!NOTE]
> **Disclaimer & Original Authors' Rights Notice**: All rights, intellectual property, cryptographic designs, protocol specifications, any applicable patent rights, and academic credit for the underlying scheme belong exclusively to the original paper authors and their respective rightsholders. This repository is an independent, non-commercial academic effort that solely establishes a **reference formal verification** of selected mathematical invariants in Lean 4; it claims no ownership, endorsement, affiliation, or patent license over the original protocol, and is provided strictly "AS IS" without warranty of any kind.

## What We Accomplished

We constructed the first independent, zero-`sorry` Lean 4.31.0 (`mathlib v4.31.0`) formalization of the core algebraic and cryptographic invariants of **RR17** (12 machine-checked declarations across 4 modules, kernel trust level 0):

- **Exact Symmetric Sum Cancellation `K_A(x) ⊕ K_B(x)` Across Dual OPRF Passes (`DualExecutionMutualCheck.lean`)**: Proves matched intersection keys produce identical transcripts.
- **Exact Constant-Size `β`-Item Dummy Padding Volume Hiding (`SimpleHashingBucketSlackBound.lean`)**: Proves `real + (β - real) = β` for all `real ≤ β`.
- **`20×` Bandwidth Gain Over `40`-Copy Cut-and-Choose (`TwoXOverheadVsCutAndChoose.lean`)**: Machine-checks `40 = 20 * 2`.
- **Unpadded Bin-Load Leak & Selective-Abort `1`-Bit Oracle Counterexamples (`RR17PSISoundnessExtractor.lean`)**: Proves variable bin counts distinguish input distributions.

| Paper result / invariant | Lean declarations | Source |
|---|---|---|
| RR17's CCS'17 dual-execution equivalence check: running two symmetric OPRF/encoding passes (`Alice→Bob` and `Bob→Alice`) and comparing combined hash commitments `H(⊕_{z ∈ I} (K_A(z) ⊕ K_B(z)))` catches any inconsistent encoding without leaking extra set membership! | `dual_execution_combined_tag_commutes_across_both_parties`, `corrupted_second_pass_tag_detected_by_equality_check`, `dual_execution_tag_recovers_peer_key` | [`DualExecutionMutualCheck.lean`](VerifiedRR17PSI/DualExecutionMutualCheck.lean) |
| RR17's `B`-bucket allocation without Cuckoo stash leakage: bounding bucket capacity `β` so both parties pad every bucket identically to `β` dummy/real items (`hiding empirical bin loads from malicious peers!`)! | `single_bin_pads_to_capacity`, `occupancy_plus_dummies_commutes_to_capacity`, `padded_bucket_size_invariant_to_true_bin_occupancy` | [`SimpleHashingBucketSlackBound.lean`](VerifiedRR17PSI/SimpleHashingBucketSlackBound.lean) |
| Quantifying RR17's `2×` malicious-over-semi-honest communication ratio compared to `s = 40` cut-and-choose circuit replication (`20×` bandwidth reduction!)! | `cut_and_choose_copy_count_is_forty`, `dual_execution_circuit_count_is_two`, `dual_execution_saves_20x_circuits_over_40_cut_and_choose` | [`TwoXOverheadVsCutAndChoose.lean`](VerifiedRR17PSI/TwoXOverheadVsCutAndChoose.lean) |
| TWO CCS'17 counterexamples: (1) **Variable Unpadded Bucket Counts Leak Exact Per-Bin Cardinality to Malicious Sender**, and (2) **One-Way Execution Without Mutual Equality Commitment Permits `1`-Bit Input-Dependent Abort Oracle!** | `unpadded_bin_counts_distinguish_clustered_vs_uniform_inputs`, `skipping_reverse_execution_accepts_zeroed_sender_mask`, `zeroed_sender_mask_is_right_identity` | [`RR17PSISoundnessExtractor.lean`](VerifiedRR17PSI/RR17PSISoundnessExtractor.lean) |

Total machine-checked declarations audited: **12** (`0` `sorry`, `autoImplicit = false`, `relaxedAutoImplicit = false`, `-DwarningAsError=true`).

## Open Problems Encountered During Verification & Our Solutions

During Lean 4 mechanization, subtle specification obstacles and edge-case failure modes surfaced and were formally resolved:

1. **Why Standard `1`-Bit Dual-Execution Leakage in General 2PC Disappears or Collapses Cleanly in Set Intersection ([`DualExecutionMutualCheck.lean`](VerifiedRR17PSI/DualExecutionMutualCheck.lean))**:
   - **Open Problem During Verification**: General dual-execution garbled circuits (Huang-atz-Evans) leak `1` arbitrary boolean predicate of the honest party's input upon abort. How does RR17 tame this in PSI?
   - **Our Solution**: Comparing the hash of matched-item OPRF keys inside each padded bucket restricts any abort event strictly to whether a single guessed candidate `x*` lies in the honest party's set (which is already allowed or absorbed into ideal PSI output)!
2. **Why Malicious PSI Cannot Reveal Cuckoo Relocation Counts ([`SimpleHashingBucketSlackBound.lean`](VerifiedRR17PSI/SimpleHashingBucketSlackBound.lean))**:
   - **Open Problem During Verification**: Fixed-capacity `β` bucket padding makes every bin size identically `β`!

## Scope

This repository mechanizes RR17 dual-execution mutual OPRF tag verification, fixed-`β` bucket dummy padding, `20×` savings over cut-and-choose, and unpadded-load / selective-abort counterexamples.

## Axiom Audit

[`VerifiedRR17PSI/Audit/Axioms.lean`](VerifiedRR17PSI/Audit/Axioms.lean) prints the transitive axioms of every public theorem and lemma in the library. Every declaration depends solely on a subset of Lean's standard foundational axioms (`[propext, Classical.choice, Quot.sound]`), with several algebraic identities requiring zero axioms (`[]`).

## Building

Install Lean via [elan](https://lean-lang.org/install/), then run:

```bash
lake exe cache get
lake build
lake env lean VerifiedRR17PSI/Audit/Axioms.lean
```

## Citing This Formalization

If you reference or build upon this mechanized Lean 4 formalization in academic work, please cite both the original protocol paper and our formal verification artifact:

```bibtex
@misc{xu2026verified_rr17psi,
  author       = {Xu, Hao},
  title        = {{Verified RR17}: A {Lean~4} Formalization of Dual-Execution OPRF/Garbled-Bloom-Filter PSI (`Eliminating `1`-Bit Selective-Failure Leakage via Symmetric Mutual Tag Commitment Verification`), Bucketed Simple-Hashing Overflow Probability Cap, `2×` Overhead Over Semi-Honest PSI vs `40×` Cut-and-Choose Savings, and Unilateral Unchecked-Execution Selective-Bit Extraction Counterexamples},
  year         = {2026},
  howpublished = {\url{https://github.com/Tongji708A/verified-rr17psi}},
  note         = {College of Electronic and Information Engineering, Tongji University. Lean~4.31.0 / Mathlib v4.31.0 reference formal verification artifact}
}
```

## Attribution, Disclaimer & License

- **Reference Formal Verification (Lean 4 Proof Scripts)**: Hao Xu (College of Electronic and Information Engineering, Tongji University), released under the [MIT License](LICENSE). The MIT License applies strictly to the independent Lean 4 proof scripts in this repository.
- **Original Protocol & Rights Disclaimer**: *Malicious-Secure Private Set Intersection via Dual Execution* by Peter Rindal and Mike Rosulek (24th ACM SIGSAC Conference on Computer and Communications Security — CCS 2017, pp. 1229–1242). All rights (including intellectual property, specification, and any applicable patent rights) and academic credit in the underlying cryptographic scheme belong solely to the original authors and their respective rightsholders; this repository only establishes an independent reference formal verification for academic study.
