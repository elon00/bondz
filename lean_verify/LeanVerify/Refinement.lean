import LeanVerify.Correctness
namespace LeanVerify
def bondzInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bondzMint bondzInit 2 (2 * bondzUnitCostWei)).isSome = true := by decide
example : bondzMint { bondzInit with locked := 2 } 1 bondzUnitCostWei = none := by decide
example : bondzAcceptOwner bondzInit 0 = none := by decide
end LeanVerify
