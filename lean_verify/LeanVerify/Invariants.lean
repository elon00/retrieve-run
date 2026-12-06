import LeanVerify.Transitions
namespace LeanVerify
def retrieve_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= retrieve_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
