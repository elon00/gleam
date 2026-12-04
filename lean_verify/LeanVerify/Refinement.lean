import LeanVerify.Correctness
namespace LeanVerify
def gleamInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gleamMint gleamInit 2 (2 * gleamUnitCostWei)).isSome = true := by decide
example : gleamMint { gleamInit with locked := 2 } 1 gleamUnitCostWei = none := by decide
example : gleamAcceptOwner gleamInit 0 = none := by decide
end LeanVerify
