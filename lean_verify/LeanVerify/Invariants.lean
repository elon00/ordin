import LeanVerify.Transitions
namespace LeanVerify
def ordinSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ordinMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
