import LeanVerify.Correctness
namespace LeanVerify
def seergate_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (seergate_lensMint seergate_lensInit 2 (2 * seergate_lensUnitCostWei)).isSome = true := by decide
example : seergate_lensMint { seergate_lensInit with locked := 2 } 1 seergate_lensUnitCostWei = none := by decide
example : seergate_lensAcceptOwner seergate_lensInit 0 = none := by decide
end LeanVerify
