import LeanVerify.Security
namespace LeanVerify
theorem mitochondria_atp_battery_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : mitochondria_atp_batteryMint st amt val = some st') :
    st'.totalSupply <= mitochondria_atp_batteryMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold mitochondria_atp_batteryMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem mitochondria_atp_battery_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : mitochondria_atp_batteryMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold mitochondria_atp_batteryMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
