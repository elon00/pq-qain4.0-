import LeanVerify.Transitions
namespace LeanVerify
def pq_qain4_0SupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pq_qain4_0MaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
