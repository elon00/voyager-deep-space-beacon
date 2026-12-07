import LeanVerify.Correctness
namespace LeanVerify
def voyager_deep_space_beaconInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (voyager_deep_space_beaconMint voyager_deep_space_beaconInit 2 (2 * voyager_deep_space_beaconUnitCostWei)).isSome = true := by decide
example : voyager_deep_space_beaconMint { voyager_deep_space_beaconInit with locked := 2 } 1 voyager_deep_space_beaconUnitCostWei = none := by decide
example : voyager_deep_space_beaconAcceptOwner voyager_deep_space_beaconInit 0 = none := by decide
end LeanVerify
