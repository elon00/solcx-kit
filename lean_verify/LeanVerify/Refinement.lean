import LeanVerify.Correctness
namespace LeanVerify
def solcx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (solcx_kitMint solcx_kitInit 2 (2 * solcx_kitUnitCostWei)).isSome = true := by decide
example : solcx_kitMint { solcx_kitInit with locked := 2 } 1 solcx_kitUnitCostWei = none := by decide
example : solcx_kitAcceptOwner solcx_kitInit 0 = none := by decide
end LeanVerify
