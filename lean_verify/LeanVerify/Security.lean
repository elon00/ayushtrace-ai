import LeanVerify.Invariants
namespace LeanVerify
theorem ayushtrace_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : ayushtrace_aiExecute st n c sig = none := by
  simp [ayushtrace_aiExecute, hP]

theorem ayushtrace_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    ayushtrace_aiExecute st n c false = none := by
  simp [ayushtrace_aiExecute]

theorem ayushtrace_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : ayushtrace_aiExecute st n c sig = none := by
  unfold ayushtrace_aiExecute
  rw [hSeen]
  simp
end LeanVerify
