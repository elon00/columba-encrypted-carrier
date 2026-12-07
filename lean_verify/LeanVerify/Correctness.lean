import LeanVerify.Security
namespace LeanVerify
theorem columba_encrypted_carrier_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : columba_encrypted_carrierMint st amt val = some st') :
    st'.totalSupply <= columba_encrypted_carrierMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold columba_encrypted_carrierMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem columba_encrypted_carrier_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : columba_encrypted_carrierMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold columba_encrypted_carrierMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
