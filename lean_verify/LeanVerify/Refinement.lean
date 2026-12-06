import LeanVerify.Correctness
namespace LeanVerify
def sphincs_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sphincs_runMint sphincs_runInit 2 (2 * sphincs_runUnitCostWei)).isSome = true := by decide
example : sphincs_runMint { sphincs_runInit with locked := 2 } 1 sphincs_runUnitCostWei = none := by decide
example : sphincs_runAcceptOwner sphincs_runInit 0 = none := by decide
end LeanVerify
