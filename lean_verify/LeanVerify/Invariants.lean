import LeanVerify.Transitions
namespace LeanVerify
def torx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= torx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
