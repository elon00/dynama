import LeanVerify.Correctness
namespace LeanVerify
def dynamaInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dynamaMint dynamaInit 2 (2 * dynamaUnitCostWei)).isSome = true := by decide
example : dynamaMint { dynamaInit with locked := 2 } 1 dynamaUnitCostWei = none := by decide
example : dynamaAcceptOwner dynamaInit 0 = none := by decide
end LeanVerify
