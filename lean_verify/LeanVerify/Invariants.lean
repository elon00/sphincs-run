import LeanVerify.Transitions
namespace LeanVerify
def sphincs_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sphincs_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
