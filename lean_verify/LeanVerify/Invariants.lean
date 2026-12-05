import LeanVerify.Transitions
namespace LeanVerify
def mempoolx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mempoolx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
