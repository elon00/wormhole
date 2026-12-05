import LeanVerify.Correctness
namespace LeanVerify
def wormholeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (wormholeMint wormholeInit 2 (2 * wormholeUnitCostWei)).isSome = true := by decide
example : wormholeMint { wormholeInit with locked := 2 } 1 wormholeUnitCostWei = none := by decide
example : wormholeAcceptOwner wormholeInit 0 = none := by decide
end LeanVerify
