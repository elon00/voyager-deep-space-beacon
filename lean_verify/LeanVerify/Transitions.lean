import LeanVerify.State
namespace LeanVerify
def voyager_deep_space_beaconMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * voyager_deep_space_beaconUnitCostWei then none
  else if st.totalSupply + amount > voyager_deep_space_beaconMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def voyager_deep_space_beaconAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
