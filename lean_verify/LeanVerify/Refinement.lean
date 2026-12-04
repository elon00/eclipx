import LeanVerify.Correctness
namespace LeanVerify
def eclipxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (eclipxMint eclipxInit 2 (2 * eclipxUnitCostWei)).isSome = true := by decide
example : eclipxMint { eclipxInit with locked := 2 } 1 eclipxUnitCostWei = none := by decide
example : eclipxAcceptOwner eclipxInit 0 = none := by decide
end LeanVerify
