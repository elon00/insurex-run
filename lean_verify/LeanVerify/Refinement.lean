import LeanVerify.Correctness
namespace LeanVerify
def insurex_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (insurex_runMint insurex_runInit 2 (2 * insurex_runUnitCostWei)).isSome = true := by decide
example : insurex_runMint { insurex_runInit with locked := 2 } 1 insurex_runUnitCostWei = none := by decide
example : insurex_runAcceptOwner insurex_runInit 0 = none := by decide
end LeanVerify
