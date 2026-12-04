import LeanVerify.Correctness
namespace LeanVerify
def nakamInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nakamMint nakamInit 2 (2 * nakamUnitCostWei)).isSome = true := by decide
example : nakamMint { nakamInit with locked := 2 } 1 nakamUnitCostWei = none := by decide
example : nakamAcceptOwner nakamInit 0 = none := by decide
end LeanVerify
