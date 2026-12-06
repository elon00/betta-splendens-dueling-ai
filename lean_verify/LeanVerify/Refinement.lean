import LeanVerify.Correctness
namespace LeanVerify
def betta_splendens_dueling_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (betta_splendens_dueling_aiMint betta_splendens_dueling_aiInit 2 (2 * betta_splendens_dueling_aiUnitCostWei)).isSome = true := by decide
example : betta_splendens_dueling_aiMint { betta_splendens_dueling_aiInit with locked := 2 } 1 betta_splendens_dueling_aiUnitCostWei = none := by decide
example : betta_splendens_dueling_aiAcceptOwner betta_splendens_dueling_aiInit 0 = none := by decide
end LeanVerify
