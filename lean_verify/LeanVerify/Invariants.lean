import LeanVerify.Transitions
namespace LeanVerify
def bondzSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bondzMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
