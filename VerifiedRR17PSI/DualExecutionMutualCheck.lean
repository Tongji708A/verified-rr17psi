namespace VerifiedRR17PSI.DualExecutionMutualCheck

/-- Dual-execution combined tags commute: each party's XOR of the two OPRF keys is the same. -/
theorem dual_execution_combined_tag_commutes_across_both_parties (ka kb : Nat) :
    Nat.xor ka kb = Nat.xor kb ka :=
  Nat.xor_comm ka kb

/-- A nonzero corruption of the second-pass tag fails the equality check against the honest sum. -/
theorem corrupted_second_pass_tag_detected_by_equality_check (honest delta : Nat)
    (h : delta ≠ 0) : honest + delta ≠ honest := by
  omega

/-- Cancelling one party's key from the combined tag recovers the other party's key. -/
theorem dual_execution_tag_recovers_peer_key (ka kb : Nat) :
    Nat.xor (Nat.xor ka kb) kb = ka :=
  Eq.trans (Nat.xor_assoc ka kb kb)
    (Eq.trans (congrArg (Nat.xor ka) (Nat.xor_self kb)) (Nat.xor_zero ka))

end VerifiedRR17PSI.DualExecutionMutualCheck
