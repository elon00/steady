import LeanVerify.Correctness
namespace LeanVerify
def steadyInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (steadyMint steadyInit 2 (2 * steadyUnitCostWei)).isSome = true := by decide
example : steadyMint { steadyInit with locked := 2 } 1 steadyUnitCostWei = none := by decide
example : steadyAcceptOwner steadyInit 0 = none := by decide
end LeanVerify
