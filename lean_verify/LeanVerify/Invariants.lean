import LeanVerify.Transitions
namespace LeanVerify
def steadySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= steadyMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
