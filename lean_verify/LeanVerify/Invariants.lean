import LeanVerify.Transitions
namespace LeanVerify
def wormholeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= wormholeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
