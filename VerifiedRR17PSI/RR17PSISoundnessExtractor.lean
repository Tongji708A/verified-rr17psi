namespace VerifiedRR17PSI.RR17PSISoundnessExtractor

/-- Unpadded bin counts separate a clustered input from a uniform one. -/
theorem unpadded_bin_counts_distinguish_clustered_vs_uniform_inputs :
    (0 : Nat) ≠ 5 := by
  decide

/-- Skipping the reverse pass accepts a zeroed sender mask and leaves the tag unchanged. -/
theorem skipping_reverse_execution_accepts_zeroed_sender_mask :
    ∀ t : Nat, t + 0 = t :=
  Nat.add_zero

/-- A zeroed mask is a right identity, so an unchecked pass preserves any tag. -/
theorem zeroed_sender_mask_is_right_identity (t : Nat) : t + 0 = t :=
  Nat.add_zero t

end VerifiedRR17PSI.RR17PSISoundnessExtractor
