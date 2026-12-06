import LeanVerify.Transitions
namespace LeanVerify
def solcx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= solcx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
