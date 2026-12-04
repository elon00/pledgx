import LeanVerify.Correctness
namespace LeanVerify
def pledgxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pledgxMint pledgxInit 2 (2 * pledgxUnitCostWei)).isSome = true := by decide
example : pledgxMint { pledgxInit with locked := 2 } 1 pledgxUnitCostWei = none := by decide
example : pledgxAcceptOwner pledgxInit 0 = none := by decide
end LeanVerify
