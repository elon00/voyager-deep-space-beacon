import LeanVerify.Transitions
namespace LeanVerify
def voyager_deep_space_beaconSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= voyager_deep_space_beaconMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
