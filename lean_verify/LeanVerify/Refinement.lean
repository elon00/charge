import LeanVerify.Correctness
namespace LeanVerify
def chargeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (chargeMint chargeInit 2 (2 * chargeUnitCostWei)).isSome = true := by decide
example : chargeMint { chargeInit with locked := 2 } 1 chargeUnitCostWei = none := by decide
example : chargeAcceptOwner chargeInit 0 = none := by decide
end LeanVerify
