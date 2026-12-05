import LeanVerify.Invariants
namespace LeanVerify
theorem wormhole_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : wormholeMint st amt val = none := by
  simp [wormholeMint, hLock]

theorem wormhole_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * wormholeUnitCostWei) : wormholeMint st amt val = none := by
  unfold wormholeMint
  simp [Nat.not_le_of_lt hUnder]

theorem wormhole_zero_owner_rejected (st : ContractState) :
    wormholeAcceptOwner st 0 = none := by
  simp [wormholeAcceptOwner]
end LeanVerify
