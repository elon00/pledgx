import LeanVerify.Transitions
namespace LeanVerify
def pledgxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pledgxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
