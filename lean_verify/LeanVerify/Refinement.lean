import LeanVerify.Correctness
namespace LeanVerify
def secgate_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (secgate_runMint secgate_runInit 2 (2 * secgate_runUnitCostWei)).isSome = true := by decide
example : secgate_runMint { secgate_runInit with locked := 2 } 1 secgate_runUnitCostWei = none := by decide
example : secgate_runAcceptOwner secgate_runInit 0 = none := by decide
end LeanVerify
