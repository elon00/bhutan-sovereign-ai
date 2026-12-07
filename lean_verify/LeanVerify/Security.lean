import LeanVerify.Invariants
namespace LeanVerify
theorem bhutan_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : bhutan_sovereign_aiExecute st n c sig = none := by
  simp [bhutan_sovereign_aiExecute, hP]

theorem bhutan_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    bhutan_sovereign_aiExecute st n c false = none := by
  simp [bhutan_sovereign_aiExecute]

theorem bhutan_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : bhutan_sovereign_aiExecute st n c sig = none := by
  unfold bhutan_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
