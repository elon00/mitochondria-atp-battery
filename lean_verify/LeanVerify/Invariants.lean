import LeanVerify.Transitions
namespace LeanVerify
def mitochondria_atp_batterySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mitochondria_atp_batteryMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
