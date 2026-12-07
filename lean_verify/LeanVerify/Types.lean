-- Grounded in voyager-deep-space-beacon (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def voyager_deep_space_beaconUnitCostWei : Nat := 100000
def voyager_deep_space_beaconMaxCap : Nat := 10000
def voyager_deep_space_beaconDecimals : Nat := 18
inductive VoyagerDeepSpaceBeaconErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
