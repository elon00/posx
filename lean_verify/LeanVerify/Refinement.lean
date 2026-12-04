import LeanVerify.Correctness
namespace LeanVerify
def posxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (posxMint posxInit 2 (2 * posxUnitCostWei)).isSome = true := by decide
example : posxMint { posxInit with locked := 2 } 1 posxUnitCostWei = none := by decide
example : posxAcceptOwner posxInit 0 = none := by decide
end LeanVerify
