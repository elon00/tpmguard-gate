import LeanVerify.Transitions
namespace LeanVerify
def tpmguard_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tpmguard_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
