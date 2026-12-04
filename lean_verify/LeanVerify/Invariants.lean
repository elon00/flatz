import LeanVerify.Transitions
namespace LeanVerify
def flatzSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= flatzMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
