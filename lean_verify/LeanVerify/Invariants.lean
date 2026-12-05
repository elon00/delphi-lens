import LeanVerify.Transitions
namespace LeanVerify
def delphi_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= delphi_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
