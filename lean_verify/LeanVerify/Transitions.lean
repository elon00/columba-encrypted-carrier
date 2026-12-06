import LeanVerify.State
namespace LeanVerify
def columba_encrypted_carrierMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * columba_encrypted_carrierUnitCostWei then none
  else if st.totalSupply + amount > columba_encrypted_carrierMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def columba_encrypted_carrierAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
