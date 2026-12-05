import LeanVerify.Correctness
namespace LeanVerify
def ethmumbai_undercollateralized_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ethmumbai_undercollateralized_aiMint ethmumbai_undercollateralized_aiInit 2 (2 * ethmumbai_undercollateralized_aiUnitCostWei)).isSome = true := by decide
example : ethmumbai_undercollateralized_aiMint { ethmumbai_undercollateralized_aiInit with locked := 2 } 1 ethmumbai_undercollateralized_aiUnitCostWei = none := by decide
example : ethmumbai_undercollateralized_aiAcceptOwner ethmumbai_undercollateralized_aiInit 0 = none := by decide
end LeanVerify
