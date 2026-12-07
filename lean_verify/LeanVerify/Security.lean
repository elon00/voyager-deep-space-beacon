import LeanVerify.Invariants
namespace LeanVerify
theorem voyager_deep_space_beacon_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : voyager_deep_space_beaconMint st amt val = none := by
  simp [voyager_deep_space_beaconMint, hLock]

theorem voyager_deep_space_beacon_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * voyager_deep_space_beaconUnitCostWei) : voyager_deep_space_beaconMint st amt val = none := by
  unfold voyager_deep_space_beaconMint
  simp [Nat.not_le_of_lt hUnder]

theorem voyager_deep_space_beacon_zero_owner_rejected (st : ContractState) :
    voyager_deep_space_beaconAcceptOwner st 0 = none := by
  simp [voyager_deep_space_beaconAcceptOwner]
end LeanVerify
