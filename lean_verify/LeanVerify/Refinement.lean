import LeanVerify.Correctness
namespace LeanVerify
def mitochondria_atp_batteryInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (mitochondria_atp_batteryMint mitochondria_atp_batteryInit 2 (2 * mitochondria_atp_batteryUnitCostWei)).isSome = true := by decide
example : mitochondria_atp_batteryMint { mitochondria_atp_batteryInit with locked := 2 } 1 mitochondria_atp_batteryUnitCostWei = none := by decide
example : mitochondria_atp_batteryAcceptOwner mitochondria_atp_batteryInit 0 = none := by decide
end LeanVerify
