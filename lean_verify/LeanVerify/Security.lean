import LeanVerify.Invariants
namespace LeanVerify
theorem insurex_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : insurex_runMint st amt val = none := by
  simp [insurex_runMint, hLock]

theorem insurex_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * insurex_runUnitCostWei) : insurex_runMint st amt val = none := by
  unfold insurex_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem insurex_run_zero_owner_rejected (st : ContractState) :
    insurex_runAcceptOwner st 0 = none := by
  simp [insurex_runAcceptOwner]
end LeanVerify
