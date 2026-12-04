-- Grounded in flatz (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def flatzUnitCostWei : Nat := 1
def flatzMaxCap : Nat := 10000
def flatzDecimals : Nat := 9
inductive FlatzErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
