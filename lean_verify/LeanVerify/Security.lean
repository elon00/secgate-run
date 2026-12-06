import LeanVerify.Invariants
namespace LeanVerify
theorem secgate_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : secgate_runMint st amt val = none := by
  simp [secgate_runMint, hLock]

theorem secgate_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * secgate_runUnitCostWei) : secgate_runMint st amt val = none := by
  unfold secgate_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem secgate_run_zero_owner_rejected (st : ContractState) :
    secgate_runAcceptOwner st 0 = none := by
  simp [secgate_runAcceptOwner]
end LeanVerify
