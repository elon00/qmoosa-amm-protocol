import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_amm_protocolSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_amm_protocolMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
