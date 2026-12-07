import LeanVerify.Transitions
namespace LeanVerify
def betta_splendens_dueling_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= betta_splendens_dueling_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
