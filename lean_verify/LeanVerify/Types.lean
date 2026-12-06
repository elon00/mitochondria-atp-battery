-- Grounded in mitochondria-atp-battery (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def mitochondria_atp_batteryUnitCostWei : Nat := 100000
def mitochondria_atp_batteryMaxCap : Nat := 10000
def mitochondria_atp_batteryDecimals : Nat := 18
inductive MitochondriaAtpBatteryErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
