-- Grounded in columba-encrypted-carrier (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def columba_encrypted_carrierUnitCostWei : Nat := 100000
def columba_encrypted_carrierMaxCap : Nat := 10000
def columba_encrypted_carrierDecimals : Nat := 18
inductive ColumbaEncryptedCarrierErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
