import LeanVerify.Correctness
namespace LeanVerify
def flatzInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (flatzMint flatzInit 2 (2 * flatzUnitCostWei)).isSome = true := by decide
example : flatzMint { flatzInit with locked := 2 } 1 flatzUnitCostWei = none := by decide
example : flatzAcceptOwner flatzInit 0 = none := by decide
end LeanVerify
