import LeanVerify.Transitions
namespace LeanVerify
def taxcalcSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= taxcalcMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
