-- Grounded in secgate-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def secgate_runUnitCostWei : Nat := 100000
def secgate_runMaxCap : Nat := 10000
def secgate_runDecimals : Nat := 18
inductive SecgateRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
