import LeanVerify.Transitions
namespace LeanVerify
def dilith_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dilith_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
