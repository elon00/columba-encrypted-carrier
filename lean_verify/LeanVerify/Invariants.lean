import LeanVerify.Transitions
namespace LeanVerify
def columba_encrypted_carrierSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= columba_encrypted_carrierMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
