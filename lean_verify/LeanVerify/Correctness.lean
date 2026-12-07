import LeanVerify.Security
namespace LeanVerify
theorem betta_splendens_dueling_ai_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : betta_splendens_dueling_aiMint st amt val = some st') :
    st'.totalSupply <= betta_splendens_dueling_aiMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold betta_splendens_dueling_aiMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem betta_splendens_dueling_ai_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : betta_splendens_dueling_aiMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold betta_splendens_dueling_aiMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
