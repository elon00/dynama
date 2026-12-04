import LeanVerify.Transitions
namespace LeanVerify
def dynamaSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dynamaMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
