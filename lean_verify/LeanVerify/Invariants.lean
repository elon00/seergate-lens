import LeanVerify.Transitions
namespace LeanVerify
def seergate_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= seergate_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
