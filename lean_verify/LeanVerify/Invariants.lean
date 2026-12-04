import LeanVerify.Transitions
namespace LeanVerify
def eclipxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= eclipxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
