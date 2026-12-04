import LeanVerify.Transitions
namespace LeanVerify
def nakamSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nakamMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
