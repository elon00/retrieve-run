import LeanVerify.Correctness
namespace LeanVerify
def retrieve_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (retrieve_runMint retrieve_runInit 2 (2 * retrieve_runUnitCostWei)).isSome = true := by decide
example : retrieve_runMint { retrieve_runInit with locked := 2 } 1 retrieve_runUnitCostWei = none := by decide
example : retrieve_runAcceptOwner retrieve_runInit 0 = none := by decide
end LeanVerify
