import LeanVerify.Transitions
namespace LeanVerify
def ethmumbai_undercollateralized_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ethmumbai_undercollateralized_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
