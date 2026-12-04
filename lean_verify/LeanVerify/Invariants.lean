import LeanVerify.Transitions
namespace LeanVerify
def gleamSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gleamMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
