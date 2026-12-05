import LeanVerify.Correctness
namespace LeanVerify
def taxcalcInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (taxcalcMint taxcalcInit 2 (2 * taxcalcUnitCostWei)).isSome = true := by decide
example : taxcalcMint { taxcalcInit with locked := 2 } 1 taxcalcUnitCostWei = none := by decide
example : taxcalcAcceptOwner taxcalcInit 0 = none := by decide
end LeanVerify
