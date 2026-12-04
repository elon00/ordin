import LeanVerify.Correctness
namespace LeanVerify
def ordinInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ordinMint ordinInit 2 (2 * ordinUnitCostWei)).isSome = true := by decide
example : ordinMint { ordinInit with locked := 2 } 1 ordinUnitCostWei = none := by decide
example : ordinAcceptOwner ordinInit 0 = none := by decide
end LeanVerify
