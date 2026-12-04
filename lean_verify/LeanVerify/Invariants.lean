import LeanVerify.Transitions
namespace LeanVerify
def veilSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= veilMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
