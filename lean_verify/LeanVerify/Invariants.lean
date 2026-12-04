import LeanVerify.Transitions
namespace LeanVerify
def coronetSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= coronetMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
