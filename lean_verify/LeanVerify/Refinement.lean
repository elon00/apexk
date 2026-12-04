import LeanVerify.Correctness
namespace LeanVerify
def apexkInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (apexkMint apexkInit 2 (2 * apexkUnitCostWei)).isSome = true := by decide
example : apexkMint { apexkInit with locked := 2 } 1 apexkUnitCostWei = none := by decide
example : apexkAcceptOwner apexkInit 0 = none := by decide
end LeanVerify
