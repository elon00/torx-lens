import LeanVerify.Correctness
namespace LeanVerify
def torx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (torx_lensMint torx_lensInit 2 (2 * torx_lensUnitCostWei)).isSome = true := by decide
example : torx_lensMint { torx_lensInit with locked := 2 } 1 torx_lensUnitCostWei = none := by decide
example : torx_lensAcceptOwner torx_lensInit 0 = none := by decide
end LeanVerify
