import LeanVerify.Transitions
namespace LeanVerify
def quantumcoinproject999SupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= quantumcoinproject999MaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
