import LeanVerify.Invariants
namespace LeanVerify
theorem columba_encrypted_carrier_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : columba_encrypted_carrierMint st amt val = none := by
  simp [columba_encrypted_carrierMint, hLock]

theorem columba_encrypted_carrier_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * columba_encrypted_carrierUnitCostWei) : columba_encrypted_carrierMint st amt val = none := by
  unfold columba_encrypted_carrierMint
  simp [Nat.not_le_of_lt hUnder]

theorem columba_encrypted_carrier_zero_owner_rejected (st : ContractState) :
    columba_encrypted_carrierAcceptOwner st 0 = none := by
  simp [columba_encrypted_carrierAcceptOwner]
end LeanVerify
