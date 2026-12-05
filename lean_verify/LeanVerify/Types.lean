-- Grounded in insurex-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def insurex_runUnitCostWei : Nat := 100000
def insurex_runMaxCap : Nat := 10000
def insurex_runDecimals : Nat := 18
inductive InsurexRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
