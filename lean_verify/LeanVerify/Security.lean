import LeanVerify.Invariants
namespace LeanVerify
theorem betta_splendens_dueling_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : betta_splendens_dueling_aiMint st amt val = none := by
  simp [betta_splendens_dueling_aiMint, hLock]

theorem betta_splendens_dueling_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * betta_splendens_dueling_aiUnitCostWei) : betta_splendens_dueling_aiMint st amt val = none := by
  unfold betta_splendens_dueling_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem betta_splendens_dueling_ai_zero_owner_rejected (st : ContractState) :
    betta_splendens_dueling_aiAcceptOwner st 0 = none := by
  simp [betta_splendens_dueling_aiAcceptOwner]
end LeanVerify
