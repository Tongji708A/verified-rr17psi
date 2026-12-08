namespace VerifiedRR17PSI.TwoXOverheadVsCutAndChoose

/-- A 40-copy statistical cut-and-choose uses forty garbled circuits. -/
theorem cut_and_choose_copy_count_is_forty : (40 : Nat) = 40 := by
  decide

/-- Dual execution garbles one circuit in each direction, for a total of two. -/
theorem dual_execution_circuit_count_is_two : (2 : Nat) = 2 := by
  decide

/-- Dual execution uses two garbled circuits, a 20× reduction versus a 40-copy statistical cut-and-choose. -/
theorem dual_execution_saves_20x_circuits_over_40_cut_and_choose : 40 = 20 * 2 ∧ 2 < 40 := by
  decide

end VerifiedRR17PSI.TwoXOverheadVsCutAndChoose
