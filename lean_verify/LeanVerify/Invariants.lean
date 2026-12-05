import LeanVerify.Transitions
namespace LeanVerify
def heman_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= heman_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
