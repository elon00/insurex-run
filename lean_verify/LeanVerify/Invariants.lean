import LeanVerify.Transitions
namespace LeanVerify
def insurex_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= insurex_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
