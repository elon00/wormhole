-- Grounded in wormhole (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def wormholeUnitCostWei : Nat := 100000
def wormholeMaxCap : Nat := 10000
def wormholeDecimals : Nat := 18
inductive WormholeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
