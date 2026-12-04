import LeanVerify.Transitions
namespace LeanVerify
def posxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= posxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
