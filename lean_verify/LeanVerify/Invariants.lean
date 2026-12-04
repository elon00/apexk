import LeanVerify.Transitions
namespace LeanVerify
def apexkSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= apexkMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
