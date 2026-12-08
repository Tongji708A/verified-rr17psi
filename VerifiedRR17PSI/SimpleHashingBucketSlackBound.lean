namespace VerifiedRR17PSI.SimpleHashingBucketSlackBound

/-- A single bin whose occupancy is at most β pads with dummies to exactly β. -/
theorem single_bin_pads_to_capacity (beta r : Nat) :
    r ≤ beta → r + (beta - r) = beta := by
  intro
  omega

/-- Dummy count plus true occupancy is the constant capacity, independent of order. -/
theorem occupancy_plus_dummies_commutes_to_capacity (beta r : Nat) :
    r ≤ beta → (beta - r) + r = beta := by
  intro
  omega

/-- Constant-capacity β padding: every bin whose true occupancy is at most β
is filled with dummies up to exactly β, so the sent volume hides the occupancy. -/
theorem padded_bucket_size_invariant_to_true_bin_occupancy :
    ∀ beta r1 r2 : Nat, r1 ≤ beta → r2 ≤ beta →
      r1 + (beta - r1) = beta ∧ r2 + (beta - r2) = beta := by
  intros
  omega

end VerifiedRR17PSI.SimpleHashingBucketSlackBound
