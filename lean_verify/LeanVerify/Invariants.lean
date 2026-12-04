import LeanVerify.Transitions
namespace LeanVerify
def chargeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= chargeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
