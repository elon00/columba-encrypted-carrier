import LeanVerify.Correctness
namespace LeanVerify
def columba_encrypted_carrierInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (columba_encrypted_carrierMint columba_encrypted_carrierInit 2 (2 * columba_encrypted_carrierUnitCostWei)).isSome = true := by decide
example : columba_encrypted_carrierMint { columba_encrypted_carrierInit with locked := 2 } 1 columba_encrypted_carrierUnitCostWei = none := by decide
example : columba_encrypted_carrierAcceptOwner columba_encrypted_carrierInit 0 = none := by decide
end LeanVerify
