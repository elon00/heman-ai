import LeanVerify.Correctness
namespace LeanVerify
def heman_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (heman_aiMint heman_aiInit 2 (2 * heman_aiUnitCostWei)).isSome = true := by decide
example : heman_aiMint { heman_aiInit with locked := 2 } 1 heman_aiUnitCostWei = none := by decide
example : heman_aiAcceptOwner heman_aiInit 0 = none := by decide
end LeanVerify
