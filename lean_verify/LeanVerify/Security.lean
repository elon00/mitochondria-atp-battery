import LeanVerify.Invariants
namespace LeanVerify
theorem mitochondria_atp_battery_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mitochondria_atp_batteryMint st amt val = none := by
  simp [mitochondria_atp_batteryMint, hLock]

theorem mitochondria_atp_battery_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mitochondria_atp_batteryUnitCostWei) : mitochondria_atp_batteryMint st amt val = none := by
  unfold mitochondria_atp_batteryMint
  simp [Nat.not_le_of_lt hUnder]

theorem mitochondria_atp_battery_zero_owner_rejected (st : ContractState) :
    mitochondria_atp_batteryAcceptOwner st 0 = none := by
  simp [mitochondria_atp_batteryAcceptOwner]
end LeanVerify
